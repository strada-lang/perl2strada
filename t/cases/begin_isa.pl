# @ISA set in a BEGIN block
package B; sub new { return bless {}, shift } sub hi { return "hi from " . ref(shift) }
package K; BEGIN { @ISA = qw(B) }
package K2;
BEGIN { @ISA = ('B'); }
package main; print K->new->hi, " ", K2->new->hi, "\n";
