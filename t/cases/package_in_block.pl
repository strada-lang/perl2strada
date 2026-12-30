#!/usr/bin/perl
use strict;
use warnings;
# a package statement inside a block lasts until the block ends
{
    {
        package Fake;
        our $count = 0;
        sub new { my $c = shift; $count++; return bless { line => "x@_" }, $c }
        sub get { my $s = shift; return $s->{line} . helper(); }
        sub helper { return "!" }
        sub count { return $count }
    }
    my $f = Fake->new(5);
    print $f->get, " ", ref($f), " ", Fake::count(), "\n";
}
if (1) {
    package Other { sub hi { return "hi" } }
    print Other::hi(), "\n";
}
sub helper { return "main helper" }
print helper(), "\n";
# map and grep blocks that end in an if
my @r = map { if ($_ > 1) { $_ * 10 } else { "s" } } 1, 2;
print "@r\n";
for ({ a => 1 }) { local %_; $_{z} = 2; print "$_->{a}$_{z}\n"; }
