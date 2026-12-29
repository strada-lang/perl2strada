#!/usr/bin/perl
use strict;
use warnings;
use FindBin;
use lib "$FindBin::Bin/lib";
use Shop::Item;
use Shop::Util qw(money tax_rate each_item);

my @cart = (
    Shop::Item->new(name => 'pen', price => 1.5, qty => 10),
    Shop::Item->new(name => 'desk', price => 1200),
);
print "$_ ", money($_->total), "\n" for @cart;
print "sum ", money($cart[0] + $cart[1]), " tax ", tax_rate(), "\n";
print join(", ", each_item { uc $_[0]->name } @cart), "\n";
$cart[1]->qty(2);
print $cart[1]->qty, " ", $cart[1]->total, " count ", Shop::Item->count, " ", Shop::Item::count(), "\n";
print Shop::Util::cached("abc"), Shop::Util::cached("abc"), "\n";
print "Version $Shop::Item::VERSION $Shop::Util::Currency\n";
eval { Shop::Item->new(price => 1) };
print "Error: $1\n" if $@ =~ /^(.*?) at /;
print "same\n" if $cart[0] == Shop::Item->new(name => 'x', price => 1.5);
