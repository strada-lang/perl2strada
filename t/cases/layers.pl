open(my $f, "<", "/etc/hostname") or die;
print join(",", PerlIO::get_layers($f)), "\n";
binmode($f, ":utf8");
print scalar(grep { /utf8/ } PerlIO::get_layers($f)), "\n";
binmode($f, ":raw");
my $rounds = 0;
while (1 < (my $n = () = PerlIO::get_layers($f))) { binmode($f, ":pop"); $rounds++; }
print "$rounds ", join(",", PerlIO::get_layers($f)), "\n";
