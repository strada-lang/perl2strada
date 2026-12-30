package List::AllUtils;
# a stand-in, as List::SomeUtils here
use strict; use warnings; use Exporter 'import';
use List::Util qw(first sum); use List::SomeUtils qw(natatime);
our @EXPORT_OK = qw(first sum natatime);
1;
