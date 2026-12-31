package Foo::Bar; our $VERSION = 2; sub baz { 1 } package Foo::Bar::Deep; sub q1 { 2 } package Foo; sub a1 { 3 } package main;
sub lst { my $pack = shift; $pack .= "::" unless $pack =~ /::$/; my @r; for my $c (sort grep /::$/, keys %{$pack}) { $c =~ s/::$//; push @r, "$pack$c", lst($pack . $c); } return @r; }
print join(" ", lst("Foo")), "\n"; my $p = "Foo::Bar"; print join(",", grep { defined &{"${p}::$_"} } sort keys %{"${p}::"}), " ", (%{"No::Such::"} ? 1 : 0), (%{"$p\::"} ? 1 : 0), "\n";
