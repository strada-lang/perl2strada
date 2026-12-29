use strict; use warnings;
my $s = "Hello, World";
print length($s), " ", uc $s, " ", lc($s), " ", index($s, "World"), " ", rindex($s, "o"), "\n";
print substr($s, 0, 5), "|", substr($s, -5), "|", substr($s, 7, 3), "\n";
substr($s, 0, 5) = "HELLO"; print "$s\n"; substr($s, 0, 5, "Howdy"); print "$s\n";
print "=" x 20, "\n"; print "-" x 3 . ">" . "\n"; my @a = (0) x 5; print "@a\n";
print join(",", reverse 1..5), " ", scalar reverse("abc"), "\n"; print "abc" . 1 + 2, "\n" if 0;
print "sum: " . (1 + 2) . "\n"; print "a" . "b" x 2 . "c\n"; my $h = <<"END" . "after\n";
Dear $s,
  total: @{[ 1 + 1 ]} \$5
END
print $h; print <<'RAW'; print <<~IND;
raw $s \n
RAW
    indented
      more
    IND
print ord("A"), chr(66), " ", sprintf("%03d|%-6s|%6s|%.3f|%5.1f%%", 7, "ab", "cd", 3.14159, 45.678), "\n";
print "yes\n" if "abc" lt "abd" and "10" == 10.0; print "1_000: ", 1_000 + 1, " ", 0x1f, " ", 0b101, " ", 0755, "\n";
my ($x, $y) = ("5 apples", "3"); { no warnings; print $x + $y, "\n"; } print "10" + "20", " ", "3" . "4", " ", "2" * "3", "\n";
my $str = "a,b;c"; my @p = split /[,;]/, $str; print scalar(@p), "\n"; print "last: $p[-1] $p[$#p]\n"; print "email\@x.com cost \$5 50%\n";
my %h = (k => 'v', 'a b' => 2); print "h: $h{k} $h{'a b'}\n"; my @arr = (1,2,3); print "arr: @arr[0,1] $#arr ${\($arr[0]+5)}\n"; my $r = \@arr; print "ref: $$r[0] ${$r}[1] $r->[2] @$r @{$r}[0,1]\n";
print "tab\there\n", 'single $x\n', "\n"; print "chained ", 1 < 2, " [", 1 > 2, "]\n"; my $z = "aa9"; $z++; print "$z\n"; my $e = ''; print "empty\n" unless $e; print "undef\n" if !defined(undef);
print ucfirst(join(" ", map { ucfirst } qw(the quick fox))), "\n"; print "repeat: ", "ab" x 2.7, "\n"; print lcfirst("ABC"), "\n"; my $long = sprintf "%s", join '', 'a'..'e'; print "$long\n";
print "pos: ", join(",", map { sprintf "%.2f", $_ } (0.125, 2.675, 1e3)), "\n"; print 1/3, " ", 1e21, " ", 0.1+0.2, " ", 1_000_000*1_000_000, " ", -7/2, " ", 10%3, " ", -7%3, "\n"; print "a\\b\n"; print "ok\n";
