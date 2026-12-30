package Maker;
use strict; use warnings;
our %RE;
my %cache; my %made;
sub register { my ($n, $v) = @_; $cache{$n} = $v; $made{"get_$n"} = sub { return "$n=$v" . join("", @_); }; }
sub import {
    my $class = shift;
    no strict 'refs';
    *{caller() . "::RE"} = \%RE;
    foreach my $w (@_) {
        if ($w =~ /^:(\w+)$/) { eval "require Maker::$1"; die $@ if $@; next; }
        die "no $w" unless $made{$w};
        *{caller() . "::$w"} = $made{$w};
    }
    $RE{$_} = $cache{$_} foreach keys %cache;
}
foreach my $m (qw(One Two)) { eval "require Maker::$m"; die $@ if $@; }
1;
