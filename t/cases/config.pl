#!/usr/bin/perl
# Reads a small ini text, checks options.
use strict;
use warnings;
use Getopt::Long;
use constant { DEBUG => 0, VERSION => '1.2', LIMITS => [1, 5, 10] };
use constant PI => 3.14159;
use constant COLORS => qw(red green blue);

=head1 NAME

config - a test program

=head2 parse_ini

Takes a text.

=cut

my %opt = (verbose => 0, name => 'default');
@ARGV = ('--verbose', '--name=test', '-n', 5, '--define', 'a=1', '--define', 'b=2', 'file1', 'file2');
GetOptions(\%opt, 'verbose!', 'name=s', 'n=i', 'define=s%') or die "bad options";
print "$_=", (ref $opt{$_} ? join(';', map { "$_:$opt{define}{$_}" } sort keys %{ $opt{define} }) : $opt{$_}), "\n" for sort keys %opt;
print "args: @ARGV\n";
my $file = shift @ARGV;
print "file $file\n";

sub parse_ini {
    my ($text) = @_;
    my (%conf, $section);
    $section = '_';
    for (split /\n/, $text) {
        s/;.*//;                    # comment
        next if /^\s*$/;
        if (/^\[(.+)\]$/) { $section = $1; next }
        if (my ($k, $v) = /^\s*(\w+)\s*=\s*(.*?)\s*$/) {
            $conf{$section}{$k} = $v;
        } else {
            warn "bad line: $_";
        }
    }
    return \%conf;
}

my $conf = parse_ini(<<'INI');
top = 1
[db]
host = localhost ; the host
port=5432

[web]
root = /var/www
INI

foreach my $sec (sort keys %$conf) {
    print "[$sec]\n";
    print "  $_ => '$conf->{$sec}{$_}'\n" foreach sort keys %{ $conf->{$sec} };
}
print "debug off\n" unless DEBUG;
print "version ", VERSION, " pi ", PI * 2, " ", (COLORS)[1], " ", scalar(my @c = COLORS), " ", LIMITS->[1], "\n";
print "port is numeric\n" if $conf->{db}{port} =~ /^\d+$/ && $conf->{db}{port} > 1024;
if (exists $conf->{db} and not exists $conf->{nope}) { print "exists ok\n" }
my @path = grep { defined && length } ($conf->{web}{root}, undef, '', 'x');
print join(':', @path), "\n";
print "env ok\n" if defined $ENV{PATH};
$ENV{MY_VAR} = 'set';
print "my var: $ENV{MY_VAR}\n";
print `echo \$MY_VAR`;
exit(0);
