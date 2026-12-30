# the handlers of an overload come from another module
package Basket;
use strict; use warnings;
use FindBin;
use lib "$FindBin::Bin/lib";
use Shop::Text qw(as_text short plus);
use overload '""' => \&as_text, 'neg' => \&short, '+' => \&plus;
sub new { my $c = shift; return bless { l => [@_] }, $c; }
package main;
my $b = Basket->new(1, 2, 3);
print "$b ", Shop::Text::as_text($b, 7), " ", -$b, " ", $b + 4, " ", 4 + $b, "\n";
