# functions that a module takes from another one and hands on
use strict;
use warnings;
use FindBin;
use lib "$FindBin::Bin/lib";
use Hand::On qw(:all twice);
print twice(4), " ", thrice(4), " ", Hand::On::own(), "\n";
print Hand::On::twice(5), " ", Hand::On::thrice(5), "\n";
my @p = pair();
my $p = Hand::On::pair();
print "@p $p\n";
our %h = (a => 1, b => [1, 2]);
sub show # and here
{
    return join(",", $h{a}, $h{b}[1] // "undef");
}
{
    local ($h{a}) = 5;
    local ($h{b}[1]) = undef;
    print show(), "\n";
}
print show(), "\n";
