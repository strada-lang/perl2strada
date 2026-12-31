use strict; use warnings;
package Mod; sub who { my $c = caller; my @c = caller(0); return "$c $c[3]" } sub into { my $p = caller; no strict 'refs'; *{"${p}::made"} = sub { "made for $p" }; }
package main;
{ package Aa; print Mod::who(), "\n"; Mod::into(); sub x { Mod::who() } print x(), "\n"; my $f = sub { Mod::who() }; print $f->(), "\n"; eval { print Mod::who(), "\n"; }; }
do { package Dd; print Mod::who(), "\n"; Mod::into(); }; print Dd->made(), "\n";
print Mod::who(), "\n"; print Aa->made(), "\n";
{ package Bb; for my $i (1) { print Mod::who(), "\n" } } package Cc; print Mod::who(), "\n"; package main; print Mod::who(), "\n";
