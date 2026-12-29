package Shop::Util;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT_OK = qw(money tax_rate each_item $Currency);
our %EXPORT_TAGS = (all => \@EXPORT_OK);
our $Currency = 'EUR';
use constant RATE => 0.2;
my %cache;

sub money {
    my ($n, $cur) = @_;
    $cur ||= $Currency;
    my $s = sprintf '%.2f', $n;
    1 while $s =~ s/^(\d+)(\d{3})/$1,$2/;
    return "$s $cur";
}
sub tax_rate { return RATE }
sub each_item(&@) { my $code = shift; my @r; push @r, $code->($_) foreach @_; return @r }
sub cached { my $k = shift; return $cache{$k} //= do { my $v = length $k; $v * 2 }; }
1;
__END__

=head1 AUTHOR

nobody
