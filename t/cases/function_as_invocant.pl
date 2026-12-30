# Mod::name->method: the function's result is the invocant, when there is one
package My::Path;
sub new { my ($c, $p) = @_; return bless { p => $p }, $c; }
sub cwd { return My::Path->new("here"); }
sub up { return $_[0]{p} . "/.."; }
package My::Path::Sub;
sub up { return "class " . $_[0]; }
package main;
print My::Path::cwd->up, "\n";
print My::Path::Sub->up, "\n";
print My::Path->new("x")->up, "\n";
