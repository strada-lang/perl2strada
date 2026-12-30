# forms that kept whole CPAN modules from compiling
use Try::Tiny;
{ package Foo::Bar; our $VERSION = "1.2"; sub new { bless {}, shift } sub nm { "nm$_[1]" } }
print Foo::Bar::->nm(3), " ", ref(Foo::Bar::->new), "\n";
sub f { local $_ = shift
        or return 'none';
   s/a/b/; return $_; }
print f("aa"), f(), "\n";
{ local ($\, $,) = ("!\n", "-"); print 1, 2; sub g { local($\, $,) = (undef, '') if $\ || $,; print "x", "y", "\n"; } g(); }
my $v = "ab"; $v .= "/" unless $v =~ m,/\z,,; print "$v\n";
sub u { my $s = { E => 2, A => "err\n", C => 5, T => 1 }; ($!, $@, $?) = @$s{"E", "A", "C"} and return "early" if $s->{T}; "not here" }
print u(), " $@"; print "child $?.\n"; $? = 0;
sub is { UNIVERSAL::isa(@_) } print is([], "ARRAY") ? 1 : 0, is(bless({}, "X"), "X") ? 1 : 0, is("a", "ARRAY") ? 1 : 0, "\n";
use constant T => 0;
sub q1 { my $value = $_[0]; no warnings 'numeric'; BEGIN { warnings->unimport(qw(experimental::builtin)) if T; } ! defined $value ? 'undef()' : "v$value" }
print q1(3), q1(), "\n";
print "a" =~ /^\p{IsWord}\p{IsDigit}?$/ ? 1 : 0, " " =~ /\p{IsSpace}/ ? 1 : 0, "A" =~ /^[\p{IsUpper}_]$/ ? 1 : 0, "a\x{1}" =~ /\P{IsPrint}/ ? 1 : 0, "\n";
my $q = qr{ (\w+) # it is [a / b
  \s* [#\]] # see ] here
  x }x; print "ab #x" =~ $q ? "$1\n" : "no\n";
open(my $FH, "<", $0); read($FH, my($b2), 4); print length($b2), "\n";
sub a1 { my $x = shift; return try { die "bad\n" if $x; "fine" } catch { chomp; "caught $_" }; }
print a1(0), " ", a1(1), "\n";
sub b1 { my $r = "none"; try { return if $_[0]; $r = "set"; 1 } catch { $r = "c" }; return "$r after"; } print b1(), "\n";
my @l = try { (1, 2, 3) } finally { print "fin(@_)\n" }; print "@l\n";
my $ok = try { die { code => 5 } } catch { $_->{code} + $_[0]{code} }; print "$ok\n";
for my $i (1..3) { try { no warnings; next if $i == 2; print "i$i\n" }; }
sub t2 { my $s = shift; $s->{ok} or $s->{n}++, return "x$s->{n}" } print t2({ n => 0 }), t2({ ok => 7 }), "\n";
sub t3 { my ($s, $b) = @_; $s or $b ? die("bad\n") : return ( "r" ); } print t3(3), t3(0, 0), "\n"; eval { t3(0, 1) }; print $@;
sub t4 { my $ct = shift; return $ct =~ m,^text/,; } print t4("text/x") ? 1 : 0, t4("a") ? 1 : 0, "\n";
my $into = "Zed"; my $attrs = ""; my $code = sub { join "-", @_ }; my $mm = "meth"; my $w = eval "package $into; +sub $attrs { \$code->(\$mm, \@_); };"; print $w->(1, 2), "\n";
BEGIN { ${^WARNING_BITS} = ""; } print "end\n";
