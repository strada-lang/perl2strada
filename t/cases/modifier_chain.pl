use strict; use warnings;
package Mod;
sub import { no strict 'refs'; my $p = caller; *{"${p}::before"} = sub { inst(scalar(caller), @_) }; }
sub inst { my ($into, $name, $code) = @_; my $was = $into->can($name) or die "no $name in $into"; no strict 'refs'; no warnings 'redefine'; *{"${into}::$name"} = sub { $code->(@_); $was->(@_) }; }
package main;
my @l;
BEGIN { package Pa; sub new { bless {}, shift } sub go { my $s = shift; push @l, "Pa::go(@_)"; scalar @_ } sub two { "two" } }
BEGIN { package Ki; our @ISA = 'Pa'; }
BEGIN { package Gr; our @ISA = 'Ki'; sub go { my $s = shift; push @l, "Gr::go"; $s->SUPER::go(@_, "g") } }
{ package Pa; BEGIN { Mod->import }
  before(go => sub { push @l, "bP" }); }
{ package Ki; BEGIN { Mod->import }
  before(go => sub { push @l, "bK" }); }
print Pa->new->go(1), " @l\n"; @l = ();
print Ki->new->go(1, 2), " @l\n"; @l = ();
print Gr->new->go(7), " @l\n"; @l = ();
print Ki->two, "\n";
