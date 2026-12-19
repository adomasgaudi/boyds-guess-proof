"""Run one targeted Lean check from lean/.

Local Windows checks wait up to five minutes for one of BOYD_LEAN_SLOTS
compiler slots (default 5, clamped to 1..8; set BOYD_LEAN_EXCLUSIVE=1 to take
them all, as before 19 Dec 2026). BOYD_LEAN_PRIORITY=1 puts the check ahead of
every waiting non-priority check; use it only for shared modules others wait on.
Inactive sessions, unavailable status or low memory immediately return 75.
Retry the same command manually when ready. Running children are left alone.
Windows CI retains the original two-slot gate.
"""
import argparse
from contextlib import ExitStack
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time

if os.name == "nt":
    import msvcrt
    from windows_guard import blocked_reason


def retry(reason):
    print(f"Lean not started: {reason}. Retry the same command when ready.", file=sys.stderr)
    return 75


def slot_count(local):
    if not local:
        return 2
    try:
        return min(8, max(1, int(os.environ.get("BOYD_LEAN_SLOTS", "5"))))
    except ValueError:
        return 5


def acquire_slots(stack, tmp, exclusive, slots=2, *, first=0):
    # Exclusive mode takes every slot so even an older runner cannot overlap.
    for slot in range(first, first + slots):
        lock = stack.enter_context((tmp / f"boyd-lean-{slot}.lock").open("a+b"))
        try:
            msvcrt.locking(lock.fileno(), msvcrt.LK_NBLCK, 1)
        except OSError:
            if exclusive:
                return False
            continue
        if not exclusive:
            return True
    return exclusive


def run(cmd, *, light=False):
    if os.name != "nt":
        return subprocess.call(cmd)

    local = os.environ.get("CI", "").strip().lower() in ("", "0", "false", "no", "off")
    exclusive = local and os.environ.get("BOYD_LEAN_EXCLUSIVE", "").strip().lower() in ("1", "true", "yes", "on")
    light = light and local and not exclusive
    status_check = (lambda: blocked_reason(light=True)) if light else blocked_reason
    deadline = time.monotonic() + 300
    if local and (reason := status_check()):
        return retry(reason)

    tmp = Path(tempfile.gettempdir())
    priority = local and os.environ.get("BOYD_LEAN_PRIORITY", "").strip().lower() in ("1", "true", "yes", "on")
    # Tickets are served in name order; a priority ticket sorts before every
    # time-stamped one ("0" < "1"). Closing the ticket removes it on success,
    # refusal or interruption.
    # A caller waiting for a normal slot cannot block an available extra slot.
    # Light checks borrow normal slots only when there is no normal queue.
    lane = "boyd-light-wait" if light else "boyd-wait"
    prefix = f"{lane}-{'0' if priority else ''}{time.time_ns()}-"
    suffix = ".exclusive.ticket" if exclusive else ".ticket"
    with tempfile.NamedTemporaryFile(prefix=prefix, suffix=suffix) as ticket:
        while True:
            if min(tmp.glob(f"{lane}-*.ticket"), default=None) == Path(ticket.name):
                with ExitStack() as locks:
                    if light:
                        admitted = not any(tmp.glob("boyd-wait-*.exclusive.ticket")) and (
                            acquire_slots(locks, tmp, False, 8, first=8)
                            or (not any(tmp.glob("boyd-wait-*.ticket"))
                                and acquire_slots(locks, tmp, False, slot_count(local))))
                    else:
                        admitted = acquire_slots(locks, tmp, exclusive, 16 if exclusive else slot_count(local))
                    if admitted:
                        ticket.close()
                        if local:
                            if reason := status_check():
                                return retry(reason)
                            return subprocess.call(cmd, creationflags=subprocess.BELOW_NORMAL_PRIORITY_CLASS)
                        return subprocess.call(cmd)
            time.sleep(1 if local else 0.35)
            if local:
                if time.monotonic() >= deadline:
                    return retry("compiler queue timed out after 5 minutes")
                if reason := status_check():
                    return retry(reason)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=Path)
    parser.add_argument("--check", action="store_true", help="omit olean output")
    args = parser.parse_args()
    lib = Path(".lake/build/lib/lean")
    paths = [lib, *Path(".lake/packages").glob("*/.lake/build/lib/lean")]
    os.environ["LEAN_PATH"] = os.pathsep.join(str(p.resolve()) for p in paths)
    cmd = ["lean", "-j2", str(args.source)]
    if not args.check:
        target = lib / args.source.resolve().relative_to(Path.cwd()).with_suffix(".olean")
        target.parent.mkdir(parents=True, exist_ok=True)
        cmd.extend(["-o", str(target)])
    return run(cmd)


if __name__ == "__main__":
    raise SystemExit(main())
