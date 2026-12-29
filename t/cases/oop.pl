#!/usr/bin/env perl
use strict;
use warnings;

package Animal;

my $born = 0;

sub new {
    my ($class, %args) = @_;
    my $self = { name => $args{name} || 'nobody', sound => 'generic', legs => 4, %args };
    $born++;
    return bless $self, $class;
}

sub name { $_[0]->{name} }

sub legs {
    my $self = shift;
    $self->{legs} = shift if @_;
    return $self->{legs};
}

sub speak {
    my $self = shift;
    my $times = shift || 1;
    return join ' ', ($self->name . " says " . $self->sound) x $times;
}

sub sound { my $self = shift; return $self->{sound} }
sub born { return $born }

package Dog;
our @ISA = ('Animal');

sub new {
    my $class = shift;
    my $self = $class->SUPER::new(@_, tricks => []);
    return $self;
}

sub sound { "Woof" }

sub add_trick {
    my ($self, @tricks) = @_;
    push @{ $self->{tricks} }, @tricks;
    return $self;
}

sub tricks { @{ shift->{tricks} } }

package Bird;
use parent -norequire, 'Animal';

sub sound { my $self = shift; $self->{quiet} ? '...' : $self->SUPER::sound() . '!' }

sub DESTROY { print "bye $_[0]{name}\n" }

package main;

my $d = Dog->new(name => 'Rex');
print $d->speak, "\n";
print $d->speak(2), "\n";
$d->add_trick('sit')->add_trick('roll', 'beg');
print "Tricks: ", join(', ', $d->tricks), " (", scalar($d->tricks), ")\n";
$d->legs(3);
print $d->name, " has ", $d->legs, " legs\n";
{
    my $b = Bird->new(name => "Tweety", quiet => 0);
    print $b->speak, "\n";
    print ref($b), " is an Animal\n" if $b->isa('Animal');
    print "can speak\n" if Bird->can('speak');
}
print "Born: ", Animal::born(), "\n";
my $m = "name";
print "Dynamic: ", $d->$m, "\n";
my $class = 'Dog';
my $e = $class->new(name => 'Fido');
print $e->speak(), "\n";
for my $a ($d, $e) { my $code = $a->can('sound'); print $a->$code(), "/" }
print "\n";
