sub t { for my $p (@_) { if (!eval "'' =~ m/$p/; 1;" or $@) { print "bad $p\n" } else { print "good $p\n" } } }
sub q2 { if (!eval "qq{$_[1]}; 1;" or $@) { print "bad\n" } else { print "good\n" } }
sub m { my ($w,@r)=@_; for (my $i=0;$i<@r;$i+=2) { if ($w =~ /^(?:$r[$i])$/i) { return eval '"'.$r[$i+1].'"'; } } "none" }
t("a+", "(b"); q2(1, "x y"); print &m("mouse", "(m)ouse", '$1ice\t${1}x'), "|", &m("a", "b", "c"), "\n";
