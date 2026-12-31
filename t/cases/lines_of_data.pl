use strict; use warnings; use utf8;
binmode STDOUT, ":utf8";
sub isa_it { return UNIVERSAL::isa(@_) ? "isa" : "not"; }
sub isa_go { goto &UNIVERSAL::isa; }
while (<DATA>) { chomp; next if /^#/; my ($k, $v) = split(/\t+/, $_); print "$k=", defined $v ? $v : 'undef', "\n"; last if $k eq 'stop'; }
my @l; while (my $x = <DATA>) { chomp $x; push @l, "<$x>"; } print "@l\n";
print isa_it([], 'ARRAY'), isa_it({}, 'ARRAY'), isa_go(bless({}, 'Kk'), 'Kk') ? 1 : 0, "\n";
print "end\n";
__DATA__
# é
a	1
é	ü
b
stop	2
x

0
y
