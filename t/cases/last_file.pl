print -e "/etc" && -d _ ? "dir\n" : "no\n";
print -f _ ? "file\n" : "not a file\n";
my @s = stat("/etc/hostname"); print -f _ ? 1 : 0, -d _ ? 1 : 0, (-s _ > 0 ? 1 : 0), "\n";
print -e "/nonexistent" ? 1 : 0, -d _ ? 1 : 0, "\n";
opendir(my $d, "/etc") or die; my @l = readdir($d); print closedir($d) ? "closed\n" : "err\n";
open(my $f, "<", "/etc/hostname"); print defined fileno($f) ? 1 : 0; close $f; print defined fileno($f) ? 1 : 0, "\n";
print -e _ ? 1 : 0, "\n" if lstat("/etc/passwd");
