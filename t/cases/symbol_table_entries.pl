use strict; use warnings;
*__walk = eval { die "no\n" } ? \&nothing : sub { no strict 'refs'; my $n = shift; my @l = ($n); foreach my $p (@{"$n\::ISA"}) { push @l, @{ __walk( $p ) }; } return \@l; };
{ package A1; our @ISA = (); package B1; our @ISA = ('A1'); }
my @l = @{ __walk("B1") }; print "@l\n";
sub two { my $p = shift; return __walk( $p ); }
print scalar(@{ two('B1') }), "\n";
print "yes\n" unless exists $main::{nothing_here};
print A1::->can('x') ? 1 : 0, "\n";
{ package V1; our $VERSION = '0.5'; our $N; sub f { 1 } unless (exists $V1::{VERSION} && ${ $V1::{VERSION} }) { $V1::{VERSION} = \42; } unless (exists $V1::{OTHER} && ${$V1::{OTHER}}) { $V1::{OTHER} = \43; } }
print "$V1::VERSION ${V1::OTHER} ", (exists $V1::{f} ? "f" : "-"), "\n";
