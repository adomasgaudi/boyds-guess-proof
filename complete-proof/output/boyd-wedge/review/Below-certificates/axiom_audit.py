"""Read Lean's complete printed axiom lists and apply the track's allowlist."""

import re

KERNEL = frozenset({"propext", "Classical.choice", "Quot.sound"})
COMPILER = frozenset({"Lean.ofReduceBool", "Lean.trustCompiler"})
NATIVE_DECL = re.compile(r"(?:^|\.)_native\.native_decide\.ax(?:_\d+)*$")
AUDIT = re.compile(r"^'([^'\r\n]+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", re.M)


def allowed(name, native=False):
    # Lean appends a dagger when printing an inaccessible imported private name.
    printed_name = name.removesuffix("✝")
    return name in KERNEL or native and (name in COMPILER or NATIVE_DECL.search(printed_name) is not None)


def records(text):
    for rec in AUDIT.finditer(text):
        axioms = tuple(a.strip() for a in (rec[2] or "").split(",") if a.strip())
        yield rec[1], axioms
