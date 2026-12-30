package ClassImport;
use strict; use warnings;
sub import {
    my ($class, %args) = @_;
    my $name = $args{as} || 'loc';
    my $code = $class->make(%args);
    no strict 'refs';
    *{caller(0) . "::$name"} = $code;
}
sub make { my ($class, %args) = @_; my $p = $args{prefix} || '-'; return sub { return "$class$p" . join($p, @_); }; }
1;
