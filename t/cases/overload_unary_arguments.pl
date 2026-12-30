package Num;
use overload '""' => \&text, 'neg' => \&minus, 'bool' => sub { 1 }, '+' => \&plus;
sub new { my ($c, $v) = @_; return bless { v => $v }, $c; }
sub text { return "Num(" . $_[0]{v} . "/" . scalar(@_) . ")"; }
sub minus { my @a = @_; return Num->new(-$a[0]{v} * scalar(@a)); }
sub plus { my ($x, $y, $swap) = @_; return Num->new($x->{v} + (ref $y ? $y->{v} : $y)); }
package main;
my $n = Num->new(4);
print "$n ", -$n, " ", $n + 3, " ", $n->text, "\n";
