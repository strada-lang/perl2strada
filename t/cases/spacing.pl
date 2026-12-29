package Pt;
sub new { my ($c, %a) = @_; return bless {%a}, $c; }
sub x { return $_[0]{x} }
sub copy { my $s = shift; my $n = new Pt(x => $s->{x} + 1); return $n; }
package main;
my $p = new Pt(x => 4);
print $p->copy->x, "\n";
my %t = (a => {q => 1, b => 2});
for my $k (sort keys % {$t{a}}) { print "$k=$t{a}{$k};" }
print scalar(keys %{ $t{a} }), " ", 7 % 4, " ", $p->x % 3, "\n";
