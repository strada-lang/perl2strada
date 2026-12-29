#!/usr/bin/env python3
"""Converts each Perl program, runs it and compares output and exit status
with what perl prints for the original.

t/run.py [--vm | --compiled] [FILE.pl ...]     default: t/cases/*.pl, both ways

Set STRADA and STRADA_INTERP to test with a Strada that is not installed."""
import glob, os, re, shlex, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

T = os.path.dirname(os.path.abspath(__file__))
P2S = os.path.join(os.path.dirname(T), 'perl2strada')
STRADA = shlex.split(os.environ.get('STRADA') or 'strada')
INTERP = shlex.split(os.environ.get('STRADA_INTERP') or 'strada-interp')


def run(cmd, cwd=None):
    try:
        p = subprocess.run(cmd, cwd=cwd, stdin=subprocess.DEVNULL, capture_output=True, timeout=120)
        return p.returncode, p.stdout.decode('utf8', 'replace'), p.stderr.decode('utf8', 'replace')
    except subprocess.TimeoutExpired:
        return -1, '', 'no result after 120 seconds'


def norm(text):
    text = re.sub(r'\(0x[0-9a-f]+\)', '(0x)', text)
    return re.sub(r'at \S+ line \d+', 'at FILE line N', text)


def check(job):
    pl, mode = job
    name = '%s (%s)' % (os.path.basename(pl), mode)
    with tempfile.TemporaryDirectory(prefix='p2s-') as d:
        src = os.path.dirname(os.path.abspath(pl))
        if os.path.isdir(os.path.join(src, 'lib')):
            shutil.copytree(os.path.join(src, 'lib'), os.path.join(d, 'perl', 'lib'))
        os.makedirs(os.path.join(d, 'perl'), exist_ok=True)
        shutil.copy(pl, os.path.join(d, 'perl', 'prog.pl'))
        want = run(['perl', '-Ilib', 'prog.pl'], os.path.join(d, 'perl'))
        rc, _, err = run([P2S, '-r', '-d', os.path.join(d, 'out'), 'prog.pl'], os.path.join(d, 'perl'))
        if rc not in (0, 1):
            return name, 'not converted: ' + err
        out = os.path.join(d, 'out')
        if mode == 'compiled':
            rc, o, err = run(STRADA + ['-O0', '-o', 'prog', 'prog.strada'], out)
            if rc:
                return name, 'does not compile:\n' + o + err
            got = run(['./prog'], out)
        else:
            got = run(INTERP + ['prog.strada'], out)
        if norm(want[1]) != norm(got[1]) or want[0] != got[0]:
            a, b = norm(want[1]).split('\n'), norm(got[1]).split('\n')
            i = next((k for k in range(max(len(a), len(b))) if a[k:k + 1] != b[k:k + 1]), 0)
            return name, 'line %d\n   perl   %r (exit %d)\n   strada %r (exit %d)\n%s' % (
                i + 1, a[i:i + 1], want[0], b[i:i + 1], got[0], got[2][:600])
    return name, ''


args = sys.argv[1:]
modes = ['vm', 'compiled']
if '--vm' in args: modes = ['vm']; args.remove('--vm')
if '--compiled' in args: modes = ['compiled']; args.remove('--compiled')
files = args or sorted(glob.glob(os.path.join(T, 'cases', '*.pl')))
bad = 0
with ThreadPoolExecutor(os.cpu_count() or 2) as ex:
    for name, why in ex.map(check, [(f, m) for f in files for m in modes]):
        print(('FAIL ' if why else 'PASS ') + name + (': ' + why if why else ''))
        bad += 1 if why else 0
print('%d of %d passed' % (len(files) * len(modes) - bad, len(files) * len(modes)))
sys.exit(1 if bad else 0)
