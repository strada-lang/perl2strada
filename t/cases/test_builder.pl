use strict; use warnings;
use Test::More tests => 5;
use Test::Builder;
my $tb = Test::More->builder;
$tb->ok(1, 'through the builder');
Test::Builder->new->is_eq('a', 'a', 'is_eq');
sub near { my ($g, $e, $n) = @_; local $Test::Builder::Level = $Test::Builder::Level + 1; my $t = Test::Builder->new; return $t->ok(abs($g - $e) < 0.1, $n); }
near(1.01, 1, 'near');
is($tb->current_test, 3, 'three so far');
ok($tb->is_passing, 'passing');
