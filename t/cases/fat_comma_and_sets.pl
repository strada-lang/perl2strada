use strict; sub LazyLoad($$) { return "$_[0]/$_[1]" } sub ArrayRef { 7 }
print LazyLoad( ArrayRef => 'x' ), " ", LazyLoad(ArrayRef(), 'y'), "\n";
my $ENC = "a-c"; eval <<EOT; die $@ if $@;
sub _cnt
{
    \$_[0] =~ tr/$ENC//;
}
EOT
print _cnt("aabbxyz"), "\n"; my ($e, $x) = ("E", 3); sub st { my @s = ($!, $@, $?); ($!, $@, $?) = @_; return $@ } print st(0, "er", 0), "\n";
