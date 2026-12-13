import GodelMonodromy.BoydTeam.T6.RawLight

/-!
# T2: radii constants for the k = 3 certificates (light file; AI-only, unrefereed, 13 Dec 2026)

As T6's `RawLight.R1_31` etc.: `R1_d0 ≥ exp(L0/d0)` and `kap_d0_n ≥ sinh(n L0/d0)/(n L0/d0)` (7 decimals, rounded
up). Their properties are proved in `T2/K3C/Side.lean` (Taylor bounds, `norm_num`), so any slack only makes the
kernel checks harder, never unsound.
-/

namespace BoydTeam.T2.K3C

def R1_35 : ℕ × ℕ := (10121246, 10000000)
def kap_35_1 : ℕ × ℕ := (10000243, 10000000)
def kap_35_2 : ℕ × ℕ := (10000969, 10000000)
def kap_35_3 : ℕ × ℕ := (10002179, 10000000)

end BoydTeam.T2.K3C
