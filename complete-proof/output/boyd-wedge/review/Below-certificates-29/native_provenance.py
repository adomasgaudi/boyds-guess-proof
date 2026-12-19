"""Use the shared native audit with the 29-row inputs and export names."""

import importlib.util
import re

from common import HERE, SHARED

spec = importlib.util.spec_from_file_location("boyd_shared_native_provenance",
                                              SHARED / "native_provenance.py")
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
shared.OBJECTS = HERE / "objects-native"
shared.CODE = HERE / "native-code"
shared.COLUMNS = HERE / "columns-29.json"


def expected_export(module):
    match = re.fullmatch(r"BelowCert29R(\d{2})(Circles|Inward)?Native", module)
    if match:
        component = {None: "certificate", "Circles": "circles", "Inward": "inward"}
        return f"BoydClean.BelowCert.row29_{match[1]}_{component[match[2]]}_native"
    if module == "BelowCertificates29Native":
        return "BoydClean.boyd_nonreciprocal_units_29_native"
    return None


shared.expected_export = expected_export


def __getattr__(name):
    return getattr(shared, name)
