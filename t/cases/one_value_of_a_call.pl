#!/usr/bin/perl
use strict;
use warnings;
use Test::More tests => 9;
# one value of a call that gives an array reference is the reference
sub ar { return [1, 2, 3] }
sub li { return wantarray ? (1, 2) : "one" }
{ package O; sub new { return bless [4, 5], shift } sub me { return $_[0] } sub l { return [@{$_[0]}] } }
my $o = O->new;
is_deeply(ar(), [1, 2, 3], "function");
is_deeply($o->l, [4, 5], "method");
is(ref($o->me), "O", "object");
is(li(), "one", "context");
my $x = scalar(ar());
is(ref($x), "ARRAY", "scalar");
is(scalar(@{ar()}), 3, "count");
ok($o->l, "true");
my $f = "/tmp/p2s_one_$$";
{ open my $o, ">", $f or die; print $o "a\nb\n"; close $o; }
is(do { local $/; open my $i, "<", $f or die; <$i> }, "a\nb\n", "a file in one piece");
is(do { local (@ARGV, $/) = ($f); <> }, "a\nb\n", "the same by <>");
unlink $f;
