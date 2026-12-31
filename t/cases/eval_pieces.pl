package St; our (@EXPORT, @EXPORT_OK); my %n; my %S = (200 => 'OK', 404 => 'Not Found'); my $mc = ''; my ($code, $message);
while (($code, $message) = each %S) { $message =~ tr/a-z \-/A-Z__/; my $cn = "HTTP_" . $message;
  $mc .= "sub $cn () { $code }\n"; $mc .= "*RC_$message = \\&HTTP_$message;\n"; $mc .= "push(\@EXPORT, 'RC_$message');\n"; }
eval $mc; die if $@;
package main; use Config; print &{"St::HTTP_OK"}(), &{"St::RC_NOT_FOUND"}(), " @{[sort @St::EXPORT]}\n"; if (defined &utf8::downgrade) { *nou = \&utf8::downgrade; } my $q = "abc"; print nou($q, 1), "\n"; my @sn = split ' ', $Config{sig_name}; print "$sn[2]\n";
