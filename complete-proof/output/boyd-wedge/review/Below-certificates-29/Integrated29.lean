import ProofChain
import RowRegistry29

namespace BoydClean

open scoped Polynomial

/-- Boyd's inequality in all degrees, given the 29 candidate row certificates. -/
theorem boyd_nonreciprocal_units_29 (rows : Below.FrozenRowProofs29) :
    ∀ P : ℤ[X], NonReciprocalUnit P → BoydIneq plastic P :=
  boyd_nonreciprocal_units_of_certificates (Below.frozenCertificates29 rows)

end BoydClean

#print axioms BoydClean.boyd_nonreciprocal_units_29
