# a DEBUG constant that the program may have set before; names in qw(&f)
package M; BEGIN { *DEBUG = sub () {0} unless defined &DEBUG } BEGIN { unless (defined &LEVEL) { *LEVEL = sub () { 2 }; } }
sub f { DEBUG and print "debug\n"; DEBUG > 2 and print "more\n"; return LEVEL + 1; }
package main; print M::f(), M::DEBUG(), "\n";
sub id { my $id = (defined $_[0] and !ref $_[0] and $_[0] ne '') ? shift : return "none"; my $n = !@_ ? return "$id alone" : shift; return "$id $n"; }
print id(""), "|", id("a"), "|", id("a", 2), "\n";
sub pick { my ($i, $c) = @_; for my $k ($i, 9) { my $x = $k or $c ? next : return "none"; return "x$x"; } return "end"; }
print pick(5, 0), pick(0, 1), pick(0, 0), "\n";
