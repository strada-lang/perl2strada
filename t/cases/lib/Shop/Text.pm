package Shop::Text;
use strict; use warnings;
use Exporter 'import';
our @EXPORT_OK = qw(as_text short plus);
sub as_text {
    my $self = shift;
    return "[" . join(",", @{ $self->{l} }) . "/" . scalar(@_) . "]";
}
sub short { my ($self) = @_; return -scalar(@{ $self->{l} }); }
sub plus { my ($x, $y, $swap) = @_; return scalar(@{ $x->{l} }) . ($swap ? "<" : ">") . $y; }
1;
