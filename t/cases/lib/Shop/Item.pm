package Shop::Item;

use strict;
use warnings;
use Carp;
use overload '""' => \&as_string, '==' => sub { $_[0]->price == $_[1]->price }, '+' => \&add;

our $VERSION = '0.03';
my $count = 0;

=head1 NAME

Shop::Item - one thing to sell

=cut

sub new {
    my $class = shift;
    my %args = (qty => 1, @_);
    croak "name is required" unless defined $args{name};
    $count++;
    return bless { %args }, $class;
}

# accessors
for my $f (qw(name price qty)) {
    no strict 'refs';
    *{$f} = sub { my $self = shift; $self->{$f} = shift if @_; $self->{$f} };
}

sub total { my $self = shift; return $self->price * $self->qty; }
sub count { $count }
sub as_string { my $self = shift; sprintf "%s x%d", $self->name, $self->qty }
sub add { my ($x, $y) = @_; return $x->total + (ref $y ? $y->total : $y); }

1;
