"""Read-only admission checks for local Windows Lean launches."""
import ctypes as c
from ctypes import wintypes as w

WTS_CURRENT_SESSION = 0xFFFFFFFF
WTS_CONNECT_STATE = 8
WTS_ACTIVE = 0
WTS_DISCONNECTED = 4
GIB = 1024**3


class PerformanceInfo(c.Structure):
    _fields_ = [
        ("cb", w.DWORD),
        *((name, c.c_size_t) for name in (
            "CommitTotal", "CommitLimit", "CommitPeak", "PhysicalTotal",
            "PhysicalAvailable", "SystemCache", "KernelTotal", "KernelPaged",
            "KernelNonpaged", "PageSize",
        )),
        ("HandleCount", w.DWORD), ("ProcessCount", w.DWORD), ("ThreadCount", w.DWORD),
    ]


def session_state():
    # The caller's session may be active over RDP even when the console differs.
    # A locked desktop alone does not change WTSActive to WTSDisconnected.
    api = c.WinDLL("wtsapi32", use_last_error=True)
    state = c.POINTER(c.c_int)()
    size = w.DWORD()
    if not api.WTSQuerySessionInformationW(
        None, w.DWORD(WTS_CURRENT_SESSION), WTS_CONNECT_STATE, c.byref(state), c.byref(size)
    ):
        raise c.WinError(c.get_last_error())
    try:
        if not state or size.value != c.sizeof(c.c_int):
            raise OSError("invalid WTS session information")
        return state.contents.value
    finally:
        api.WTSFreeMemory(state)


def memory_available():
    info = PerformanceInfo()
    info.cb = c.sizeof(info)
    api = c.WinDLL("psapi", use_last_error=True)
    if not api.GetPerformanceInfo(c.byref(info), info.cb):
        raise c.WinError(c.get_last_error())
    if not info.PageSize or not info.PhysicalTotal or not info.CommitLimit:
        raise OSError("invalid Windows memory counters")
    return (info.PhysicalAvailable * info.PageSize,
            (info.CommitLimit - info.CommitTotal) * info.PageSize)


def blocked_reason(*, light=False):
    try:
        state = session_state()
        if state == WTS_DISCONNECTED:
            return "this Windows session is disconnected"
        if state != WTS_ACTIVE:
            return f"this Windows session is inactive (WTS state {state})"
        ram, commit = memory_available()
    except (AttributeError, OSError) as exc:
        return f"Windows session or memory check unavailable ({exc})"
    # Commit headroom 3 GiB (was 6 until 19 Dec 2026): the pagefile is
    # system-managed and grows on demand, so commit is a soft ceiling here.
    if light:
        if ram < 4 * GIB or commit < 11 * GIB // 4:
            return (f"available RAM {ram / GIB:.1f} GiB, commit headroom {commit / GIB:.1f} GiB "
                    "(need 4 and 2.75 GiB respectively for light checks)")
        return None
    if ram < 4 * GIB or commit < 3 * GIB:
        return (f"available RAM {ram / GIB:.1f} GiB, commit headroom {commit / GIB:.1f} GiB "
                "(need 4 and 3 GiB respectively)")
    return None
