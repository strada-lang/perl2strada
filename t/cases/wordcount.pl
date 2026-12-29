#!/usr/bin/perl
# Counts words in the text below.
use strict;
use warnings;

my %count;
my ($lines, $words) = (0, 0);

while (my $line = <DATA>) {
    chomp $line;
    next if $line =~ /^\s*#/;    # comments
    last if $line eq 'END';
    $lines++;
    foreach my $w (split /\W+/, lc $line) {
        next unless length $w;
        $count{$w}++;
        $words++;
    }
}

print "$lines lines, $words words\n";
for my $w (sort { $count{$b} <=> $count{$a} || $a cmp $b } keys %count) {
    printf "%-8s %3d %s\n", $w, $count{$w}, '*' x $count{$w};
}
my @long = grep { length > 4 } sort keys %count;
print "Long: @long[0..1], last: $long[-1], count: ${\ scalar @long}\n";
print "Total distinct: " . keys(%count) . "\n";

__DATA__
# a comment
The quick brown fox jumps over the lazy dog.
The dog sleeps; the fox runs.
A fox is a fox is a fox
END
not read
