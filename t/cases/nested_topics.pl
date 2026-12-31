use strict; use warnings;
sub words { for (shift) { my $n = 0; while (/(\w)/g) { $n++ } return $n } }
sub walk { my @o; for (shift) { pos() = 0; while (/\G(\w+)\W*/gc) { my $w = $1; push @o, "$w=" . words($w) . "@" . pos(); } } return "@o"; }
print walk("one three fifteen"), "\n";
BEGIN { package Par; sub new { bless {}, shift } sub hi { "hi " . ref(shift) } }
BEGIN { package Kid; our @ISA = 'Par'; print Kid->can('hi') ? "can\n" : "cannot\n"; }
print Kid->new->hi, "\n";
{ package Kid2; our @ISA; push @ISA, 'Par'; } print Kid2->new->hi, "\n";
