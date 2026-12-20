import Boyd.Check.InwardGroup

namespace BoydClean.BelowCert.InwardGroup

open InwardCheck

def uGroupOK (f : Formula) (lo hi : ℚ) (data : String) : Bool :=
  match decode data with
  | some tree => checkU f lo hi tree
  | none => false

theorem uGroup_sound (f : Formula) (lo hi : ℚ) (data : String)
    (h : uGroupOK f lo hi data = true) : PositiveU f lo hi :=
  of_decode (checkU_sound f lo hi) h

end BoydClean.BelowCert.InwardGroup
