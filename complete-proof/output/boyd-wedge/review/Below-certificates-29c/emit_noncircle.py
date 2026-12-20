"""Emit the compact inward, scalar and factor modules for the 29 rows.

Each row module is one `native_decide` applied to a shared soundness theorem.
The numeric row comes from `numeric% row29_NN` (the row literal with the
auxiliaries erased), so no row data is repeated. Factor irreducibility is one
shared table of the auxiliaries the rows use.
"""

import re

from common import COUNT, GENERATED, OLD, load, write

AUDIT = "#print axioms BoydClean.BelowCert29c.{}\n"
HEAD = "namespace BoydClean.BelowCert29c\nopen BoydClean.BelowCert\n"


def used_auxiliaries():
    rows = (OLD / "generated" / "BelowCert29Rows.lean").read_text(encoding="utf-8")
    return sorted(set(re.findall(r"\b(aux\d{3})\b", rows)))


def mod_certs(poly):
    certs = []
    for m in poly["factors"][0]["modular"]:
        fs = [f["coeffs"] for f in m["factors"] for _ in range(f["multiplicity"])]
        certs.append(f"⟨{m['prime']}, {m['unit']}, {compact(fs)}⟩")
    return "[" + ", ".join(certs) + "]"


def compact(value):
    return str(value).replace(" ", "")


def factor_data():
    names = used_auxiliaries()
    polys = load(OLD / "generated" / "factors.json")["polynomials"]
    special = {"aux035", "aux129"}
    rows = ",\n  ".join(f"({n}, {mod_certs(polys[int(n[3:])])})" for n in names if n not in special)
    return ("import BC29cIrreducibleCheck\nimport BelowCert29AuxData\nimport BelowCertQuarticFactor\n"
            "import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots\n" + HEAD
            + "open BoydClean.Nine Polynomial\n\n"
            f"def auxCerts : List (List ℤ × List ModCert) := [\n  {rows}]\n\n"
            "theorem aux129_irr : Irreducible ((Schur.poly aux129).map (algebraMap ℤ ℚ)) := by\n"
            "  have h : (Schur.poly aux129).map (algebraMap ℤ ℚ) = cyclotomic (2 ^ (2 + 1)) ℚ := by\n"
            "    rw [cyclotomic_prime_pow_eq_geom_sum (by decide : Nat.Prime 2)]\n"
            "    norm_num [Schur.poly, aux129, Finset.sum_range_succ] <;> ring\n"
            "  rw [h]\n  exact cyclotomic.irreducible_rat (by decide)\n\n"
            "def special : List (List ℤ) := [aux035, aux129]\n\n"
            "theorem special_facts : ∀ p ∈ special, (Schur.poly p).IsPrimitive ∧\n"
            "    Irreducible ((Schur.poly p).map (algebraMap ℤ ℚ)) := by\n"
            "  intro p hp\n  simp only [special, List.mem_cons, List.not_mem_nil, or_false] at hp\n"
            "  rcases hp with rfl | rfl\n"
            f"  · exact irr_of_check (cs := {mod_certs(polys[35])}) (skip := [4])\n"
            "      (fun a b h hd => aux035_no_quartic a b h (by simpa using hd)) (by decide +kernel)\n"
            "  · exact ⟨primOK_sound (by decide +kernel), aux129_irr⟩\n\n"
            "end BoydClean.BelowCert29c\n\n" + AUDIT.format("special_facts"))


COMPONENTS = {
    "Inward": ("BC29cInwardCheck", "InwardArithmetic", "inward_of_check row29_{n}"),
    "Scalar": ("BC29cScalarCheck", "ScalarCertificates",
               "scalar_of_check row29_{n} row29_{n}Weights rfl"),
    "Factors": ("BC29cFactorCheck\nimport BC29cFactorData", "FactorCertificates",
                "factors_of_check row29_{n} row29_{n}Weights rfl auxCerts special special_facts"),
}


def row_module(n, component):
    imports, statement, proof = COMPONENTS[component]
    name = f"row{n}_{component.lower()}"
    return (f"import {imports}\nimport BelowCert29Rows\n" + HEAD
            + f"theorem {name} : Below.{statement} row29_{n} :=\n"
            + f"  {proof.format(n=n)} (numeric% row29_{n}) rfl (by native_decide)\n"
            + "end BoydClean.BelowCert29c\n" + AUDIT.format(name))


def main():
    write(GENERATED / "BC29cFactorData.lean", factor_data())
    for i in range(1, COUNT + 1):
        for component in COMPONENTS:
            write(GENERATED / f"BC29cR{i:02}{component}.lean", row_module(f"{i:02}", component))


if __name__ == "__main__":
    main()
