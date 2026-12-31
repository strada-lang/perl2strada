# How the converter is tested

The question every test asks is the same: **does the converted program do what
the Perl program does?** Real `perl` gives the answer. Expected output is never
written by hand, so a wrong idea of Perl cannot end up in a test.

There are three levels, from quick to slow.

## 1. Small programs: `t/cases/` (every change)

```
make test                                  # all programs, both ways
t/run.py --vm t/cases/regex.pl             # one program, one way
STRADA=... STRADA_INTERP=... t/run.py      # with a Strada that is not installed
```

For each `t/cases/*.pl`, `t/run.py`

1. runs it with `perl`,
2. converts it,
3. runs the result in the VM (`strada-interp`) and compiled at `-O0`,
4. compares standard output and exit status with Perl's.

Addresses (`HASH(0x...)`) and `at FILE line N` are normalized before comparing.
Standard error is not compared.

**Rule: a fix in the converter comes with a program here** that shows the
problem. It is cut down to the form that failed, not copied from CPAN. Forms
that belong together share a file, to keep the run short.

All of them must pass before a push.

## 2. CPAN modules with their own tests: `cpan2strada`

Small programs only cover what somebody thought of. CPAN test suites were
written by other people for other reasons, which is why they find the rest.

`cpan2strada MODULE -d DIR` converts a distribution, the modules it needs and
its `t/*.t`, and then:

- runs each original test with Perl first. **Only tests that pass in Perl here
  count**; one that needs a missing module or a network says nothing about the
  converter.
- runs the converted test, compiled and in the VM (`--vm`: only the VM).
- writes `CONVERSION.md` with each file that does not compile, each construct
  that is not supported, and the first error of each failing test.

These are other people's programs and they run on your computer. Use
`--no-tests` for code you do not trust.

### Working on failures

- **By cause, not by module.** Sort the first error of every failing test and
  take the cause that stops the most tests or modules.
- A fixed cause often uncovers the next one in the same test. Set a module
  aside when it keeps doing that and the causes are its own.
- For every failure, decide where the fault is:

| The fault is in | What to do |
|---|---|
| the converter | fix it here, add a program to `t/cases/` |
| Strada: valid Strada code gives a wrong result, or compiled code and the VM differ | fix it in strada-lang for both, with a regression test there |
| Strada's library, `P5` included | fix the module in strada-lang, extend its test |
| Perl's behaviour that Strada leaves out on purpose | report it as unsupported; no workaround that is right only sometimes |

- To tell a converter fault from a Strada fault, write the few lines of Strada
  by hand and run them compiled and in the VM.
- What cannot be converted must **say so**: a warning when converting and an
  error when that code is reached. A silent wrong result is the worst outcome.

## 3. The full count (after a batch of changes)

A fixed list of 209 CPAN modules is converted and tested in the VM, and the
result of each module is compared with the previous count.

- **The comparison matters more than the total.** The total can rise while a
  module breaks. Every module that got worse is explained, and fixed or known
  to be harmless, before the push.
- The count uses a **frozen copy** of Strada and of the converter, so that work
  can go on without changing what is being measured.
- Modules run side by side with a time limit each. One that hits the limit is
  counted as a timeout, not as a failure of its tests.

| Count | Test files that pass |
|---|---|
| two counts earlier | 612 of 1859 |
| the one before | 667 of 1861 |
| December 31, 2026 | 756 of 1868 |

In the last row 751 were measured in one run. The other 5 come from running two
modules again after the one regression that run had found was fixed.

The total of files moves a little because it counts what passes in Perl on this
computer.

### Compiled against VM

The count uses the VM because it is faster. The modules that have passing tests
are therefore also run compiled. A test that passes one way and not the other
points at Strada rather than at the converter. The first such run, on
December 31, 2026, found ten modules with tests that passed only in the VM.
Nine had a real mistake behind them (eight in Strada, one in the converter),
all fixed since. In Path::Tiny a test expects `$0` to be the script's own file,
which it is not for a compiled program.

## Changes to Strada

Bugs found in Strada are fixed in strada-lang and go through its full gate
before they are pushed: the test suite, the VM's tests with and without the JIT,
leak tests, examples in both backends, the compiler building itself, and a
benchmark check that fails when a benchmark needs more than 1% more
instructions. Strada is pushed first, because converted programs need its `P5`
module.

## Before a push

1. `make test` passes.
2. For a larger batch: a full count, with no module worse without a reason.
3. Changes the converter needs in Strada are on strada-lang's `main`.

## What this does not cover

- **A pass is only as good as the module's tests.** Test your own converted
  program against the Perl original.
- **Not a fair sample.** The modules were picked because they are well known.
  "756 of 1868" is a measure of progress, not a promise about other code. Most
  test files still fail.
- **Modules that generate code with `eval STRING`** (Moo, Type::Tiny, Specio)
  mostly fail, and are not being worked on.
- **XS code** is not converted, so nothing here tests it.
- **Speed and memory** of converted programs are not measured.
- **One computer**: Linux on 64-bit ARM, Perl 5.38.
- **The scripts for the full count are not in this repository.** They are
  working files on the development computer: the module list, the runner, and
  the ones that group failures and compare two counts. Levels 1 and 2 can be
  repeated by anybody; level 3 cannot until those are added.
