use strict; use warnings;
package Mk;
sub make {
    my ($into, $name, $before, $after, $f) = @_;
    my $t = "package $into;\n";
    $t .= "sub $name {";
    # what runs first
    if (@$before) {
        $t .= '
            for my $m (@$before) { $m->(@_); }
        ';
    }
    if (@$after) {
        $t .= 'my @r = $f->(@_);' . ($name eq 'loud' ? 'print "LOUD\n";' : '') . '
            for my $m (@$after) { $m->(@_); }
            wantarray ? @r : $r[0];';
    }
    elsif ($name eq 'none') { $t .= 'return "nothing";'; }
    else { $t .= '$f->(@_);'; }
    $t .= '}';
    no strict 'refs';
    eval $t;
    die $@ if $@;
}
package main;
use Sub::Util qw(subname); use B;
Mk::make('Ob', 'a', [sub { print "before @_\n" }], [], sub { "a:" . join ",", @_ });
Mk::make('Ob', 'loud', [], [sub { print "after @_\n" }], sub { (4, 5, 6) });
Mk::make('Ob', 'none', [], [], sub { 1 });
print Ob->can('a')->(1, 2), "\n"; my @l = &{Ob->can('loud')}(7); print "@l\n"; my $s = &{Ob->can('loud')}(8); print "$s\n"; print Ob->none, "\n";
sub named { 1 } print subname(\&named), " ", B::svref_2object(\&named)->GV->STASH->NAME, " ", B::svref_2object(\&named)->GV->NAME, "\n";
print B::perlstring("a\"b\$c\@d\n\t\x01e\\"), "\n";
