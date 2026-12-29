use bytes ();
my @b=(1,2); my @n = ( ("..") x ( 0+ @b ), "z" ); print "@n\n";
package K; my $e = 5; sub diag; sub new { my %a=(auto=>1); $a{auto} and diag (); $a{auto} and diag; bless {}, shift } sub diag { my $self = shift; print defined $self ? "s" : "u", "\n"; $self && ref $self and print "obj\n"; }
package main; K->new->diag;
my ($n) = ("k"); my $x = qr/ ( \w+ ) # $1 => word @x $n
  \s [#$n] # $z
 /x;
print "a kk" =~ $x ? "[$1]\n" : "no\n"; print "a #" =~ /(a)\ [#]  # $1 b
/x ? "y\n" : "n\n";
my $f = "/tmp/p2s_e$$"; open(my $o, ">", $f); close $o; open($o, "<", $f); { local $/; my $a = <$o>; my $b = <$o>; print defined $a ? "d" : "u", defined $b ? "d" : "u", "\n"; } unlink $f;
package K::L; sub ONE () { 1 } sub TWO () { 0 }
package main;
my @k = (5, [6, 7]); print $k[K::L::ONE][K::L::TWO], " ", $k[K::L::TWO], " ", bytes::length("abc"), "\n";
use vars qw($line @stack);
sub walk { local (*line, *stack); *stack = $_[0]; my $o = ""; my $type;
    for (my $x = 0; $x <= $#stack; $x++) { *line = \$stack[$x]; $type = ref($line); if ($type eq 'SCALAR') { $o .= "s$$line"; } elsif ($line) { $o .= $line; $line = "seen"; } }
    return $o;
}
my @st = (\"a", 5, 0, 7); print walk(\@st), " $st[1] $st[2] $st[3]\n";
sub jump { my $x = shift; my $o = "";
    for my $i (1, 2) {
      AGAIN:
        if ($x == 1) { $o .= "one"; if ($i) { goto OTHER; } $o .= "never"; }
        elsif ($x == 2) {
          OTHER:
            $o .= "two$i"; if ($x == 1) { $x = 3; goto AGAIN; } }
        else { $o .= "else"; }
    }
    return $o;
}
print jump(1), " ", jump(2), " ", jump(4), "\n";
{ -e "/nonexistent"; local $!; print $! ? "set" : "clear", "\n"; }
BEGIN { unshift @INC, "lib", "../lib" }
{ use Time::Local; $ENV{TZ} = "PST8PDT"; my @a = localtime(785307957); $ENV{TZ} = "JST-9"; my @b = localtime(785307957); print "$a[2] $b[2]\n"; }
package G; sub mod { return "mod(@_)" } *back = *mod; package main; print G::back(1), " ", G->back, "\n";
{ use integer; my $q = 7; print 17 / 5 * 2, " ", ($q + 4) / 3, " "; $q /= 2; print $q, " "; { no integer; print 7 / 2, " "; } print -7 / 2, "\n"; }
print 7 / 2, "\n";
package Pa; sub hi { "hi from Pa" } package Ch; sub new { bless {}, shift } package main;
{ my $m = "Pa"; push @Ch::ISA, $m; print Ch->new->hi, "\n"; }
for $, ("-", "+") { print "a", "b"; print "\n"; } print "a", "b", "\n";
use Carp; { local $SIG{__WARN__} = sub { print "got: ", substr($_[0], 0, 11), "\n" }; sub wa { carp("careful") } wa(); }
{ local ($,, $\) = (":", "!\n"); print 1, 2; print STDOUT "x", "y"; } print "z", "\n";
{ my $q = 3; END { print "end\n" } }
{ no strict 'refs'; my $b = "Pa"; sub three { "three(@_)" } print &{"$b\::hi"}(1), " ", &{"main::three"}(3), "\n"; }
use Config; print "$Config{ivsize} ", (exists $Config{useperlio} ? 1 : 0), "\n";
sub cnt { return scalar(@_) . ref($_[0]) } print cnt(\my ($r1, $r2)), "\n"; our (@la, $lb) = (1); { local (@la, $/) = ("a", "b"); print "@la ", defined $/ ? 1 : 0, "\n"; } print "@la\n";
{ open(my $fh, "<", $0); my $s = "x"; my $rr = [1]; print join(",", ref $fh, ref $s, ref \$s, ref($rr), ref \$rr, ref(\*STDOUT), (ref $fh eq "GLOB" ? 1 : 0)), "\n"; }
