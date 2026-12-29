#!/usr/bin/perl -w
use strict;
use File::Basename;
use File::Temp qw(tempdir);

my $dir = tempdir(CLEANUP => 1);
my $file = "$dir/test.txt";
open(my $out, '>', $file) or die "Cannot write $file: $!";
print $out "line $_\n" for 1 .. 5;
printf $out "%s=%d\n", 'x', 42;
print {$out} "tail";
close $out;

open(IN, "<$file") || die "no: $!";
my $n = 0;
while (<IN>) {
    chomp;
    $n++;
    next unless /(\d+)/;
    print "$.: [$_] $1\n" if $1 > 3;
}
close(IN);
print "read $n lines, size ", -s $file, "\n";

open my $in, '<', $file or die;
my @all = <$in>;
close $in;
print "all: ", scalar(@all), " last: $all[-1]\n";
print "first: $all[0]";

my $text = do { local $/; open my $fh, '<', $file or die; <$fh> };
print length($text), "\n";

open(my $app, '>>', $file) or die;
print $app "\nmore\n";
close($app);
open($in, '<', $file) or die;
my $first = <$in>;
print "got: $first";
while (defined(my $l = <$in>)) { print "eof next\n" if eof($in); }
close $in;

my ($base, $path, $suffix) = fileparse($file, qr/\.[^.]*/);
print "$base $suffix ", ($path eq "$dir/" ? "ok" : "bad"), "\n";
print basename($file), "\n";
print "exists\n" if -e $file && !-d $file;
mkdir "$dir/sub" or die;
open(my $t, '>', "$dir/sub/b.txt"); print $t "x"; close $t;
opendir(my $dh, $dir) or die;
my @names = sort grep { !/^\./ } readdir $dh;
closedir $dh;
print "dir: @names\n";
my @g = map { basename $_ } glob("$dir/*.txt");
print "glob: @g\n";
rename $file, "$dir/new.txt" or die;
print "renamed\n" if !-e $file and -e "$dir/new.txt";
print "removed ", unlink("$dir/new.txt", "$dir/sub/b.txt"), "\n";
rmdir "$dir/sub";
my $r = open(my $bad, '<', "$dir/nothing");
print "failed: $!\n" unless $r;
my @out = `echo one; echo two`;
print "cmd: ", scalar(@out), " $out[1]";
my $st = system("sh -c 'exit 3'");
print "status ", $st >> 8, " ", $? >> 8, "\n";
print STDOUT "done\n";
