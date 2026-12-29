use strict;
use warnings;
use List::Util qw(sum max first reduce);
use Scalar::Util qw(looks_like_number blessed);
use POSIX qw(floor strftime);
use Data::Dumper;
$Data::Dumper::Sortkeys = 1;
$Data::Dumper::Indent = 1;

my @emp = map {
    my ($n, $d, $s) = split /:/;
    { name => $n, dept => $d, salary => $s }
} ("ann:dev:5000", "bob:ops:4000", "cat:dev:7000", "dan:ops:4500");

my %by;
push @{ $by{ $_->{dept} } }, $_ for @emp;
foreach my $dept (sort keys %by) {
    my @l = @{ $by{$dept} };
    my $total = sum map { $_->{salary} } @l;
    my $top = (sort { $b->{salary} <=> $a->{salary} } @l)[0];
    printf "%s: %d people, total %d, average %.2f, top %s\n",
        $dept, scalar @l, $total, $total / @l, $top->{name};
}
my $first = first { $_->{salary} > 4200 } @emp;
print "first: $first->{name}\n";
my $max = max(map $_->{salary}, @emp);
print "max: $max\n";
my $long = reduce { length($a) > length($b) ? $a : $b } qw(a bbb cc);
print "long: $long\n";
print "number\n" if looks_like_number("1e5");
print "not number\n" unless looks_like_number("abc");
print floor(-3.5), " ", int(-3.5), "\n";
print Dumper({ a => [1, 2], b => { c => undef } });
my %h = (one => 1, two => 2, three => 3);
my %r = reverse %h;
print join(",", map { "$_=$r{$_}" } sort keys %r), "\n";
my ($min) = sort { $a <=> $b } values %h;
print "min $min\n";
while (my ($k, $v) = each %h) { $h{$k} = $v * 10; }
print "$h{one} $h{two} $h{three}\n";
my @sorted = sort { $a->[1] <=> $b->[1] or $a->[0] cmp $b->[0] } map { [$_, length] } qw(pear fig apple kiwi);
print join(" ", map { $_->[0] } @sorted), "\n";
delete @h{qw(one two)};
print exists $h{one} ? "yes" : "no", " ", scalar(keys %h), "\n";
my @copy = @emp[1, 2];
print "$copy[0]{name} $copy[1]->{name} $emp[-1]{name} $#emp\n";
print "slice: @{[ map { $_ * 2 } 1 .. 3 ]}\n";
my ($x, $y) = (10, 3);
($x, $y) = ($y, $x);
print "$x $y ", $y % $x, " ", 2 ** 10, " ", 7 / 2, "\n";
