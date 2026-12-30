use strict; use warnings;
package Gen; BEGIN { $INC{"Gen.pm"} = __FILE__ }
sub new { my ($c, %a) = @_; return bless {%a}, $c; }
for my $f (qw(name size)) { eval "sub $f { my \$s = shift; \$s->{'$f'} = shift if \@_; return \$s->{'$f'}; } 1" or die $@; }
for my $f (qw(red blue)) {
    eval <<"END"; die $@ if $@;
sub is_$f {
    # a comment with $f
    my \$self = shift;
    return \$self->{color} eq "$f" ? "yes $f" : 'no $f';
}
END
}
package main;
my $g = Gen->new(name => "n", color => "red");
$g->size(4); print $g->name, " ", $g->size, " ", $g->is_red, " ", $g->is_blue, "\n";
# a sub without a name; the pieces are read when the eval runs
my @subs; for my $k (1 .. 3) { push @subs, eval "sub { \$_[0] + $k }"; } print join(",", map { $_->(10) } @subs), "\n";
my $idx = 7; my $c = eval "sub { $idx }"; $idx = 8; print $c->(), "\n";
# operators
my ($got, $exp) = (3, 4);
for my $op (qw(< > == != <= eq ne lt)) { my $r = eval "\$got $op \$exp"; print "$op:", ($r ? 1 : 0), " "; } print "\n";
{ my $ok; my $op = "=="; eval "\$ok = (\$got $op 3); 1;" or die; print $ok ? "is 3\n" : "is not\n"; }
# classes and methods by name
my $class = "Gen"; my $m = "name"; print eval("$class->new(name => 'x')->$m()"), "\n";
{ no strict 'refs'; our $VERSION = "1.5"; my $p = "main"; print eval("\$${p}::VERSION"), "\n"; }
# a here-document of plain code
my $sum = eval <<'EOT';
my $t = 0;
$t += $_ for 1 .. 4;
$t;
EOT
print "$sum\n";
eval <<'EOT' or die $@;
sub late { return "late(@_)" }
1;
EOT
print late(1, 2), "\n";
# pieces joined with a dot
my $n = "joined"; eval 'sub ' . $n . ' { return "j" . $_[0] } 1' or die; { no strict 'refs'; print &{"main::joined"}(5), "\n"; }
# modules by name
# (a module that is loaded by name must be part of the program)
for my $mod ("Gen", "No::Such::Module") { my $r = eval "require $mod; $mod->can('new') ? 1 : 0"; print "$mod: ", defined $r ? $r : "none", " ", ($@ =~ /^Can't locate/ ? "missing" : "ok"), "\n"; }
# errors reach $@
my $r = eval "die { code => 5 }; 1"; print $r ? "?" : $@->{code}, "\n";
eval "die qq{oops $n\\n}"; print $@;
# formats, composed names
sub twice { return 2 * $_[0] }
my $fn = "twice"; my $sub = eval sprintf(<<'EOF', $fn, 3);
sub {
    my $v = shift;
    return "100%%" if !defined $v;
    return %s($v) + %d;
}
EOF
print $sub->(4), " ", $sub->(), "\n";
my %o = (mod => "Gen"); print eval("require $o{mod}; 1") ? "there" : "missing", " ", eval("require $o{mod}::Sub; 1") ? "there" : "missing", "\n";
my $test = ">= 5"; my $cmp = eval "sub { \$_[0] $test }"; print join(",", map { $cmp->($_) ? 1 : 0 } 4, 5, 6), "\n";
