use strict; use warnings; use utf8;
binmode(STDOUT, ":utf8");
my $f = "/tmp/p2s_u8_$$";
open(my $o, ">:encoding(UTF-8)", $f) or die; print $o "déjà vu\nplain\n"; close $o;
open(my $i, "<:encoding(UTF-8)", $f) or die "no: $!"; while (my $l = <$i>) { chomp $l; print length($l), " $l\n"; } close $i;
open($i, "<", $f) or die; my $b = <$i>; print length($b), "\n"; binmode($i, ":utf8"); close $i;
open($i, "<:utf8", $f) or die; my @a = <$i>; print length($a[0]), " ", scalar(@a), "\n"; close $i;
my $all = do { local $/; open(my $h, "<:utf8", $f) or die; <$h> }; print length($all), "\n";
while (<DATA>) { chomp; print length($_), " ", uc($_), "\n"; }
unlink $f;
__DATA__
façade
x
