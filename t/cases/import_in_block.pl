use strict; use warnings;
package Q; sub new { return bless {}, shift } my $priv = sub { my ($s, $x) = @_; return "priv$x"; }; sub pub { my $s = shift; return $s->$priv(5); }
package G; 
BEGIN { *_wrapit = sub { my $c = shift; return sub { return "[" . $c->(@_) . "]" } }; *inner = _wrapit(\&plain); }
sub plain { return "p@_"; }
package main;
use Test::More tests => 3;
my $m; BEGIN { use_ok( $m = 'List::Util' ); List::Util->import(qw(first sum)); }
is(sum(1, 2), 3, "sum $m");
is(Q->new->pub . G::inner(4), "priv5[p4]");
