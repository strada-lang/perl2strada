use File::Temp;
my %a = (SUFFIX => ".x");
my $t = File::Temp->new(TMPDIR => 1, %a); print "$t" =~ /\.x$/ ? "ok\n" : "no\n"; close $t;
my @m; my $d = File::Temp->newdir(@m, TMPDIR => 1); print -d "$d" ? "dir\n" : "no\n";
@m = ("fooXXXXXX"); $d = File::Temp->newdir(@m, TMPDIR => 1); print "$d" =~ /foo/ ? "dir\n" : "no\n";
my $n = "$t"; { my $u = File::Temp->new; print $u "line1\nline2\n"; print {$u} "x\n"; $u->print("m\n"); close $u; open my $r, "<", $u or die; my @l = <$r>; print scalar(@l), -s "$u", "\n"; $n = "$u"; print -e $n ? 1 : 0; } print -e $n ? 1 : 0, "\n";
