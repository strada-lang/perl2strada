use strict;
use warnings;

package MyError;
sub new { my ($class, %a) = @_; return bless {%a}, $class; }
sub throw { my $class = shift; die $class->new(@_); }
sub message { $_[0]{message} }
sub code { return $_[0]->{code} // 0 }

package main;

sub risky {
    my $n = shift;
    die "negative\n" if $n < 0;
    MyError->throw(message => "too big", code => 42) if $n > 10;
    die { code => 7 } if $n == 7;
    return sqrt $n;
}

for my $n (4, -1, 20, 7) {
    my $r = eval { risky($n) };
    if (my $err = $@) {
        if (ref $err && ref $err ne 'HASH' && $err->isa('MyError')) { print "MyError: ", $err->message, " ", $err->code, "\n"; }
        elsif (ref $err eq 'HASH') { print "hash: $err->{code}\n"; }
        else { chomp $err; print "error: $err\n"; }
        next;
    }
    print "ok $r\n";
}

eval { die "with line" };
print "msg: $@" if $@;
print "still set\n" if $@ =~ /with line/;

my $ok = eval { risky(1); 1 };
print "ok=$ok err=[", ($@ || ''), "]\n";

eval {
    eval { die "inner\n" };
    print "caught $@";
    die "outer\n";
};
print "then $@";

eval { my $x = 1; my $y = 0; my $z = $x / $y; 1 } or do { print "div: ", ($@ =~ /division by zero/ ? "yes" : "no: $@"), "\n"; };

unless (eval { risky(-5); 1 }) { print "unless: $@"; }

local $@;
my @l = eval { (1, 2, 3) };
print scalar(@l), "\n";

local $SIG{__WARN__} = sub { print "WARN: $_[0]" };
warn "careful\n";
warn "at line";

sub nested { eval { return 5 }; return 6; }
print nested(), "\n";
my $v = eval { undef->foo(); 1 };
print defined $v ? "def" : "undef", "\n";
print "end\n";
