use strict; use warnings;
package Cnt;
use overload '+' => \&plus, '+=' => \&pluseq, '-=' => sub { my ($s, $o) = @_; $s->{n} -= $o; push @{$s->{log}}, "m"; return $s; }, '=' => \&copy, '""' => sub { $_[0]{n} . "[" . join("", @{$_[0]{log}}) . "]" };
sub new { my ($c, $n) = @_; return bless { n => $n, log => [] }, $c; }
sub copy { my $s = shift; my $n = Cnt->new($s->{n}); $n->{log} = [@{$s->{log}}, "c"]; return $n; }
sub plus { my ($s, $o, $r) = @_; my $n = Cnt->new($s->{n} + (ref $o ? $o->{n} : $o)); $n->{log} = [@{$s->{log}}, $r ? "r" : "p"]; return $n; }
sub pluseq { my ($s, $o) = @_; $s->{n} += ref $o ? $o->{n} : $o; push @{$s->{log}}, "e"; return $s; }
package main;
my $a = Cnt->new(5); my $b = $a;
$b += 2; print "$a ", $b->{n}, "\n";
my $c = $a + 1; print "$c\n"; $c = 1 + $a; print "$c\n";
my $d = $a; $d -= 3; print $d->{n}, " $a\n";
my %h = (k => Cnt->new(1)); $h{k} += $a; print $h{k}{n}, "\n";
