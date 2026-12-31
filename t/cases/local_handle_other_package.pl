# local *FH in a package that is not the first one of the file
use strict; use warnings;
sub show { my ($n, $v) = @_; print "$n: $v\n"; }

package Out;
sub TIESCALAR { return bless \$_[1], $_[0]; }
sub FETCH { return undef; }
sub STORE { my $self = shift; local *FH = $$self; print FH @_; }

package Two;
sub put { my ($h, @t) = @_; local *FH; *FH = $h; print FH @t, "\n"; return 1; }

package main;
my $buf = "";
open(my $h, ">", \$buf) or die;
tie my $t, "Out", $h;
$t = "one\n";
$t = "two\n";
Two::put($h, "three", 4);
close($h);
$buf =~ s/\n/,/g;
show("buf", $buf);
