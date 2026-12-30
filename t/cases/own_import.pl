use strict; use warnings;
use FindBin; use lib "$FindBin::Bin/lib";
use Maker qw(get_one get_two :Two);
print get_one(1, 2), " ", get_two(), "\n";
my $f = \&get_two; print $f->("!"), "\n";
print join(",", map { "$_:$RE{$_}" } sort keys %RE), "\n";
