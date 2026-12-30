package Hand::Real;
use strict;
use vars qw(@ISA @EXPORT @EXPORT_OK);
require Exporter;
@ISA       = qw(Exporter);
@EXPORT    = qw(twice);
@EXPORT_OK = qw(thrice pair);
sub twice  { return 2 * $_[0]; }
sub thrice { return 3 * $_[0]; }
sub pair   { return wantarray ? (1, 2) : "one"; }
1;
