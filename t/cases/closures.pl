use strict; use warnings; use feature qw(say state);
sub counter { my $n = shift // 0; return { inc => sub { return ++$n }, dec => sub { --$n }, get => sub { $n } } }
my $c1 = counter(5); my $c2 = counter();
$c1->{inc}->() for 1..3; $c1->{dec}(); $c2->{inc}->();
say $c1->{get}->(), " ", $c2->{get}->();
my @subs; for my $i (1..3) { push @subs, sub { return $i * $_[0] } }
say join ",", map { $_->(10) } @subs;
sub next_id { state $id = 100; return $id++; }
next_id() for 1..2; say next_id();
my %dispatch = (add => sub { $_[0] + $_[1] }, mul => sub { $_[0] * $_[1] }, neg => \&negate);
sub negate { return -$_[0] }
for my $op (sort keys %dispatch) { say "$op: ", $dispatch{$op}->(6, 7); }
sub apply(&@) { my ($f, @l) = @_; return map { $f->($_) } @l; }
say join " ", apply { $_[0] ** 2 } 1, 2, 3;
my $fact; $fact = sub { my $n = shift; $n <= 1 ? 1 : $n * $fact->($n - 1) }; say $fact->(10);
sub fib { my $n = shift; return $n < 2 ? $n : fib($n-1) + fib($n-2); } say fib(15);
my $compose = sub { my @f = reverse @_; return sub { my @a = @_; @a = $_->(@a) for @f; wantarray ? @a : $a[0]; }; };
say $compose->(sub { $_[0] + 1 }, sub { $_[0] * 2 })->(5);
sub ctx { return wantarray ? "list" : defined(wantarray) ? "scalar" : "void" }
my @l = ctx(); my $s = ctx(); say "$l[0] $s";
sub defaults { my ($a, $b) = @_; $b = 10 unless defined $b; $a ||= 1; return "$a-$b"; }
say defaults(), " ", defaults(0, 0), " ", defaults(3);
sub minmax { my @s = sort { $a <=> $b } @_; return ($s[0], $s[-1]); }
my ($lo, $hi) = minmax(3, 9, 1); say "$lo..$hi";
my $total = 0; sub add_to_total { $total += $_ for @_; } add_to_total(1..4); say $total;
sub change { my $r = shift; push @$r, 'new'; $$r[0] = 'first'; } my @arr = (1,2); change(\@arr); say "@arr";
my $str = ''; { local $_ = 'x'; $str .= $_ x 3; } say $str;
our $level = 0; sub show { return "level $level" } sub deeper { local $level = $level + 1; return show(); } say deeper(), " ", show();
OUTER: for my $i (1..3) { for my $j (1..3) { next OUTER if $j == 2; last OUTER if $i == 3; print "$i$j "; } } print "\n";
my $i = 0; do { $i += 2 } while ($i < 7); say $i; $i-- until $i <= 3; say $i;
say "chained: ", join ",", (sort { $b <=> $a } grep { $_ % 2 } map { $_ * 3 } 1..6)[0,1];
my ($first, @rest) = (1,2,3); say "$first | @rest"; say "last idx $#rest";
my @nested = ([1,2],[3,[4,5]]); say $nested[1][1][0], $nested[1]->[0], scalar @{$nested[1][1]};
my @spliced = splice(@arr, 1, 1); say "@spliced / @arr"; say "ok" if !@{[]};
printf("%s %05.2f %-5s| %+d %x %e\n", "a", 3.14159, "ab", 5, 255, 12345.678);
my $h = { list => [1..3], h => { k => 'v' } }; say "n: ${\ scalar(@{$h->{list}})} $h->{h}{k} @{$h->{list}}[1] $$h{h}{k}";
say join ",", map { sprintf "%s=%s", $_, ref $h->{$_} } sort keys %$h; say "a" lt "b" ? "lt" : "ge"; say 10 == 10.0 ? "eq" : "ne";
