#!/usr/bin/perl
use strict;
use warnings;
# a variable that gets a new value has no position, even with the same text
sub first { my $s = shift; my $n = 0; while ($s =~ /\G(\w)/gc) { $n++; last if $n == 2; } return pos($s); }
print first("abcd"), " " for 1 .. 4;
print "\n";
sub two { my ($x, $s, @r) = @_; my $n = 0; while ($s =~ /(\w),?/g) { $n++; return "$n" . pos($s) if $1 eq "b"; } return "none"; }
print two(1, "a,b,c"), " " for 1 .. 4;
print "\n";
sub three { my %h; $h{t} = shift; my $o = ""; while ($h{t} =~ /(\d)/g) { $o .= $1; last if length($o) == 2; } return $o . pos($h{t}); }
print three("1x2x3"), " " for 1 .. 4;
print "\n";
my $s = "aXbX";
if ($s =~ /X/g) { print pos($s); }
$s = "aXbX";
print defined pos($s) ? "kept" : "none", "\n";
for my $w ("aa", "aa", "aa") { my $k = $w =~ /a/g ? pos($w) : "no"; print $k; }
print "\n";
$s = "k=v"; $s =~ /=/g; my $t = $s; print pos($s), defined pos($t) ? "t" : "-", "\n";
