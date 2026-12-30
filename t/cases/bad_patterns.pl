# a pattern made while the program runs that is not valid: Perl dies
my %h = (k => "[z"); my $s = "xa(b"; my $good = qr/a.b/; my $safe = quotemeta("a(b");
for my $p ("a(b", "a.b") {
    my $t = $p eq "a.b" ? "good" : "bad";
    my @try = (
        sub { $s =~ /$p/ ? 1 : 0 }, sub { $s =~ $p ? 1 : 0 }, sub { my @m = $s =~ /(x)$p/; "@m" }, sub { my @m = $s =~ /x$p/g; scalar @m },
        sub { (my $c = $s) =~ s/$p/q/; $c }, sub { my $c = $s; $c =~ s{$p}{uc("q")}ge; $c }, sub { join ",", split /$p/, $s }, sub { join ",", split $p, $s },
        sub { my $r = qr/$p/; 1 }, sub { join ",", grep { /$p/ } $s, "none" }, sub { join ",", grep /$p/i, $s },
        sub { my $n = 0; while ($s =~ /$p/g) { $n++ } $n }, sub { $s !~ /$p/ ? 1 : 0 }, sub { local $_ = $s; s/$p/-/; $_ }, sub { my $c = $s; my $n = ($c =~ s/$p//); "$n$c" },
        sub { $s =~ /\Q$p\E/ ? 1 : 0 }, sub { $s =~ /$good/ ? 1 : 0 }, sub { $s =~ $good ? 1 : 0 }, sub { $s =~ m|^x$safe$| ? 1 : 0 },
    );
    my $i = 0;
    for my $f (@try) { my $r = eval { $f->() }; print "$t ", $i++, " ", defined $r ? "r=$r" : "died", "\n"; }
}
my $r = eval { my @m = $s =~ /x$h{k}/g; 1 }; print defined $r ? "r" : "died", "\n";
$h{k} = "a"; my @m = $s =~ /(x)$h{k}/g; print "@m\n";
print "ok\n" if "abc" =~ $h{k};
