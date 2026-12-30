#!/usr/bin/perl
use strict;
use warnings;
# "\xHH" codes above 0x7f are bytes
my $png = "\x89PNG\r\n\x1a\n";
my $bom = "\xfe\xff";
my $m = "a\351b\\xff\x{e9}$bom";
print length($png), " ", length($bom), " ", length($m), "\n";
my $f = "/tmp/p2s_bytes_$$";
open(my $o, ">", $f) or die; binmode $o; print $o $png, $bom, $m; close $o;
print -s $f, "\n";
open(my $i, "<", $f) or die; binmode $i; local $/; my $t = <$i>; close $i; unlink $f;
print substr($t, 0, 8) eq $png ? "same" : "other", " ", index($t, $bom), " ", $t =~ /\xfe\xff/ ? "found" : "none", "\n";
printf "%vd\n", $bom;
print "\xc3\xa9" eq "é" ? "utf8 bytes" : "characters", "\n";
