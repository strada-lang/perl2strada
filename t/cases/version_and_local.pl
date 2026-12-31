package Cv; our $VERSION = '1.5'; our $opt; sub new { bless {}, shift } sub o { local $opt ||= "d"; return i() } sub i { return $opt }
package main; my $k = "Cv"; print $k->VERSION, " ", eval { $k->VERSION(2); 1 } ? "ok" : $@; print Cv::o(), $Cv::opt // "u", "\n"; $Cv::opt = "z"; print Cv::o(), "\n";
print "v$]" >= 5 ? "" : "", "$]" > 5.008 ? "new\n" : "old\n";
my ($p, $q); sub sv { return ($p, $q) = @_ } my @r = sv(3, 4); print "@r $p$q\n";
my $o = { a => [1, 2, 3] };
sub og {
  local *OFF = $o->{a};
  return $OFF[1] . $#OFF . "@OFF";
}
print og(), "\n"; print Cv->Cv::new ? "obj\n" : "";
