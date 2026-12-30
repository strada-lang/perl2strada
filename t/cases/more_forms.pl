package Md; our $lim = 3; my $z = 1; sub new { bless {}, shift } sub add_foo { my $s = shift; "foo(@_)" } sub nn { "add_foo" }
package Oth; sub show { return "lim $lim" }
package main;
sub is_f { my $self = shift; my $file = shift || return; return "f" } sub g2 { my ($s, $file) = @_; $file ||= return "none"; return "z" }
print is_f(1, 2), scalar(g2(1, 2)), scalar(g2(1)), "\n";
my $o = Md->new; my $t = "foo"; print $o->${\"add_$t"}(1, 2), $o->${\($o->nn)}(3), $o->${\ "nn"}, "\n";
print Oth::show(), "\n"; $: = "x"; print "a$:b\n";
sub inner { no warnings; last OUT; } my $r = eval { OUT: for (1, 2) { print "in\n"; last OUT } 1 }; print $r, "\n";
$^H{foo} = 5; { local %^H = %^H; } print $^H{foo} // "u", "\n";
sub _gg { no strict 'refs'; \*{$_[0]} } *{_gg("main::made")} = sub { "made" }; @{*{_gg("Kid::ISA")}} = ("Md"); print made(), Kid->new->nn, "\n";
