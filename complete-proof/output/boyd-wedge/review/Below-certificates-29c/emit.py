"""Emit the generated row and final modules for the compact 29-row theorem.

Each row module is the command `boyd_row NN` (defined in BC29cRow), which proves
`RowCertificates row29_NN` from one Boolean check per component. No row data is
repeated: the checks read the row through `numeric% row29_NN`.
"""

import sys

from common import COUNT, GENERATED, write


def row(n):
    return (f"import BC29cRow\nboyd_row {n}\n"
            f"#print axioms BoydClean.BelowCert29c.row{n}_certificate\n")


def final():
    rows = [f"{i:02}" for i in range(1, COUNT + 1)]
    cases = "".join(f"    · exact BelowCert29c.row{n}_certificate\n" for n in rows)
    return ("import Integrated29\n" + "".join(f"import BC29cR{n}\n" for n in rows) +
            "namespace BoydClean\nopen scoped Polynomial\n"
            "theorem Below.verifiedRows29c : Below.FrozenRowProofs29 where\n"
            "  row := by\n    intro i\n    fin_cases i\n" + cases +
            "theorem boyd_nonreciprocal_units_29c_native (P : ℤ[X]) (hP : NonReciprocalUnit P) :\n"
            "    BoydIneq plastic P :=\n"
            "  boyd_nonreciprocal_units_29 Below.verifiedRows29c P hP\n"
            "end BoydClean\n#print axioms BoydClean.boyd_nonreciprocal_units_29c_native\n")


def main():
    rows = [int(a) for a in sys.argv[1:]] or range(1, COUNT + 1)
    for i in rows:
        write(GENERATED / f"BC29cR{i:02}.lean", row(f"{i:02}"))
    write(GENERATED / "BelowCertificates29c.lean", final())


if __name__ == "__main__":
    main()
