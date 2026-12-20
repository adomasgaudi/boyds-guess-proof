"""Use the shared native audit with the compact 29-row inputs and export names."""

import importlib.util
import re

from common import COLUMNS, HERE, SHARED

spec = importlib.util.spec_from_file_location("boyd_shared_native_provenance",
                                              SHARED / "native_provenance.py")
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
shared.OBJECTS = HERE / "objects-native"
shared.CODE = HERE / "native-code"
shared.COLUMNS = COLUMNS


def expected_export(module):
    match = re.fullmatch(r"BC29cR(\d{2})(Circles|Inward|Scalar|Factors)?", module)
    if match:
        component = (match[2] or "certificate").lower()
        return f"BoydClean.BelowCert29c.row{match[1]}_{component}"
    if module == "BelowCertificates29c":
        return "BoydClean.boyd_nonreciprocal_units_29c_native"
    return None


shared.expected_export = expected_export


def __getattr__(name):
    return getattr(shared, name)
