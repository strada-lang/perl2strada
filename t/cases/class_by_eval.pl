use strict; use warnings;
package Base;
sub new { my ($c, %a) = @_; my $s = bless { $c->_defaults, %a }, $c; return $s; }
sub Fields { return () }
sub _defaults { return () }
sub text { my $s = shift; return ref($s) . ": " . $s->description . " " . join(",", map { "$_=" . ($s->$_ // "undef") } $s->Fields); }
sub description { 'base' }
package Mk;
sub make {
    my ($sub, $isa, $desc, $defs, @fields) = @_;
    my $code = <<"EOP";
package $sub;

use base qw($isa);

our \$VERSION ||= '1.1';

1;

EOP
    if ($desc) {
        (my $d = $desc) =~ s/([\\\'])/\\$1/g;
        $code .= <<"EOP";
sub description
{
    return '$d';
}
EOP
    }
    if (@fields) {
        $code .= 'sub Fields { return ($_[0]->SUPER::Fields, ' . join(', ', map { "'$_'" } @fields) . ") }\n\n";
        foreach my $f (@fields) { $code .= sprintf("sub %s { \$_[0]->{%s} }\n", $f, $f); }
    }
    if ($defs) {
        $code .= "sub _defaults { return shift->SUPER::_defaults, our \%_DEFAULTS }\n";
        no strict 'refs';
        *{"$sub\::_DEFAULTS"} = {%$defs};
    }
    eval $code;
    die $@ if $@;
}
package Lang;
our $AUTOLOAD;
sub AUTOLOAD {
    no strict 'refs';
    if ($AUTOLOAD =~ /::twice\Z/) {
        my $type = ref($_[0]) || $_[0];
        *{"${type}::twice"} = sub { return "$_[1]$_[1] for $type" };
        goto &{"${type}::twice"};
    }
    return;
}
package Fin;
use constant { IPC => 'ipc', FMT => 'fmt' };
sub ipc { $_[0]->{ipc} } sub fmt { $_[0]->{fmt} }
BEGIN {
    for my $f (IPC, FMT) {
        my $orig = __PACKAGE__->can($f);
        my $new = sub {
            my $self = shift;
            $self->{done}++;
            $self->$orig;
        };
        no strict 'refs'; no warnings 'redefine';
        *{$f} = $new;
    }
}
package main;
Mk::make('Err::A', 'Base', "it's \\ bad", undef, 'x', 'y');
Mk::make('Err::B', 'Err::A', '', { z => 9 }, 'z');
print Err::A->new(x => 1)->text, "\n", Err::B->new(y => 2)->text, "\n";
print Err::B->new->isa('Err::A'), " ", Err::B->can('x') ? "can" : "no", " $Err::B::VERSION\n";
print Lang->twice("ab"), " ", Lang->twice("c"), "\n";
my $o = bless { ipc => 3, fmt => 4 }, 'Fin'; print $o->ipc, $o->fmt, $o->ipc, " $o->{done}\n";
sub light { my %ok = (a => 1); my %f = map +( $ok{$_} ? ($_ => $ok{$_} || 0) : ("z" => 2) ), @_; return join ",", %f; }
print light('a'), " ", light('b'), "\n";
my @v; for my $x (qw(1 a 2 b)) { push @v => $x xor next if $x =~ /\d/; push @v, "<$x>"; } print "@v\n";
my $STDOUT = "mine"; print STDOUT "$STDOUT\n";
{ local $!; local $^E; $! = 2; } print "end\n";
