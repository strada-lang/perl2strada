# Name->method: the class, or a call of the sub Name when that comes first
package Dt; sub new { return bless({ k => $_[1] || "class" }, $_[0]); } sub k { $_[0]{k} }
package T; sub new { bless {}, shift } sub Dt { my $r = Dt->new(); return $r->k(); } sub early { return Later->new("early")->k; } sub Later { return "Dt" } sub late { return Later->new("late")->k; }
package Later; our @ISA = ('Dt');
package main;
{ local ($^W) = 0; print T->new->Dt, " ", T->new->early, " ", T->new->late, "\n"; }
