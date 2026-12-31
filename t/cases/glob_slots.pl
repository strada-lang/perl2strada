use strict; use warnings;
package Aa; our @L = (1, 2); our %H = (k => 5); sub f { return "f(@_)" }
sub slot { no strict 'refs'; my ($n) = @_; return *{"Aa::$n"}{CODE} }
package main;
my $c = Aa::slot("f"); print $c->(3), " ", defined(Aa::slot("none")) ? "?" : "undef", "\n";
{ no strict 'refs'; my $p = "Aa"; print scalar(@{*{"${p}::L"}{ARRAY}}), " ", *{"${p}::H"}{HASH}{k}, " ", *{"${p}::H"}{NAME}, "\n"; }
print *Aa::f{CODE}->(1), "\n";
my $name = "/^b/i"; my $re = eval("qr$name"); print join(",", grep { $_ =~ $re } qw(abc Bcd bz)), "\n";
my $sg = "&"; my $s = eval "\\${sg}Aa::f"; print $s->("x"), "\n"; $sg = "\@"; my $l = eval "\\${sg}Aa::L"; print "@$l\n";
print eval('require No::Such::Module') ? "there" : "missing", " ", $@ =~ /^Can't locate No\/Such\/Module.pm/ ? 1 : 0, "\n";
print eval { require re; 1 } ? "re\n" : "";
