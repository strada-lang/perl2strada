package Hand::On;
# has no functions but one: the others are those of Hand::Real
use strict;
use vars qw(@ISA @EXPORT @EXPORT_OK %EXPORT_TAGS);
BEGIN # a comment before the block
{
    require Exporter;
    @ISA = qw(Exporter);
    require Hand::Real;
    @EXPORT      = (@Hand::Real::EXPORT);
    @EXPORT_OK   = (@Hand::Real::EXPORT_OK);
    %EXPORT_TAGS = (all => [@EXPORT_OK]);
    Hand::Real->import(@EXPORT, @EXPORT_OK);
}
sub own { return "own"; }
1;
