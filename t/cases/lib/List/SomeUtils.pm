package List::SomeUtils;
# a stand-in for the CPAN module: only perl reads it, the converted program
# uses Strada's List::MoreUtils
use strict; use warnings; use Exporter 'import';
our $VERSION = '0.59'; our @EXPORT_OK = qw(first_index natatime);
sub first_index (&@) { my $c = shift; for my $i (0 .. $#_) { local $_ = $_[$i]; return $i if $c->(); } return -1; }
sub natatime ($@) { my $n = shift; my @l = @_; return sub { return splice @l, 0, $n; }; }
1;
