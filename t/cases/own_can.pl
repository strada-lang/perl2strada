package Hd; sub new { bless {}, shift } sub header { my $s = shift; return "h(@_)" }
package Ms; our $AUTOLOAD; sub new { bless { h => Hd->new }, shift } sub headers { $_[0]{h} } sub own { "own" }
sub AUTOLOAD { my ($package, $method) = $AUTOLOAD =~ m/\A(.+)::([^:]*)\z/; my $code = $_[0]->can($method); die "no $method" unless $code; goto &$code; }
sub can { my ($self, $method) = @_; if (my $own = $self->SUPER::can($method)) { return $own; }
  my $h = ref($self) ? $self->headers : 'Hd'; if ($h->can($method)) { no strict 'refs'; *$method = sub { shift->headers->$method(@_) }; return \&$method; } return undef; }
sub DESTROY {}
package main; my $m = Ms->new; print $m->header(1, 2), " ", $m->header(3), " ", $m->own, " ", eval { $m->zip; 1 } ? "?" : "none", "\n";
