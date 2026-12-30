#!/usr/bin/perl
use strict;
use warnings;
# $SIG{__DIE__} is told about croak and about a thrown reference
package M; use Carp;
sub f { croak("no ", shift) }
sub g { croak({ code => 7 }) }
package main;
my $got = "";
local $SIG{__DIE__} = sub { $got = ref($_[0]) ? "code $_[0]{code}" : $_[0] };
eval { M::f("luck") }; my $e = $@;
print $got eq $e ? "same" : "other", " ", $e =~ /^no luck at \S+ line \d+\.$/ ? "line" : $e, "\n";
eval { M::g() };
print $got, " ", $@->{code}, "\n";
