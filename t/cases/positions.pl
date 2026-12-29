# pos(), \G and //gc
my $s = "aa1bb22cc";
while ($s =~ /(\d+)/g) { print "$1 ends at ", pos($s), "\n"; }
print defined pos($s) ? "set" : "unset", "\n";
sub lex { my $t = shift; my @o;
    for ($t) {
        while (1) {
            if (/\G\s+/gc) { next; }
            if (/\G(\d+)/gc) { push @o, "n$1"; next; }
            if (/\G([a-z]\w*)/gci) { push @o, "w$1"; next; }
            if (/\G([-+*\/()])/gc) { push @o, "o$1"; next; }
            last;
        }
        push @o, "rest:" . substr($_, pos($_) || 0) if (pos() || 0) < length;
    }
    return join " ", @o;
}
print lex("12 + ab*(3-X9)"), "\n", lex("1 ? 2"), "\n";
pos($s) = 3; $s =~ /b/g; print pos($s), "\n"; pos($s) = undef; $s =~ /\w/g; print pos $s, "\n";
my %h = (t => "x,y,,z"); my @f;
while ($h{t} =~ /\G([^,]*)(,|$)/g) { push @f, "<$1>"; last if $2 eq ""; } print "@f\n";
my $w = "ab cd  ef"; my $n = 0; while ($w =~ /\b(\w)/g) { $n++; print $1, pos($w); } print " $n\n";
my $e = "abc"; my $k = 0; while ($e =~ /x*/g) { $k++; print pos($e); } print " $k\n";
if ("zz" !~ /y/g) { print "no y\n"; } my ($a, $b) = $w =~ /(\w)(\w)/g; print "$a$b\n";
