use strict; use warnings;
use FindBin; use lib "$FindBin::Bin/lib";
use ClassImport as => 'tell', prefix => ':';
print tell(1, 2), "\n";
