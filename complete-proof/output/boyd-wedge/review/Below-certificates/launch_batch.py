"""Queue the one-slot circle batch after an existing guarded pilot process."""

import argparse
import ctypes
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent


def await_windows_process(pid):
    kernel = ctypes.WinDLL("kernel32",use_last_error=True)
    kernel.OpenProcess.argtypes = [ctypes.c_ulong,ctypes.c_int,ctypes.c_ulong]
    kernel.OpenProcess.restype = ctypes.c_void_p
    kernel.WaitForSingleObject.argtypes = [ctypes.c_void_p,ctypes.c_ulong]
    kernel.WaitForSingleObject.restype = ctypes.c_ulong
    kernel.CloseHandle.argtypes = [ctypes.c_void_p]
    handle = kernel.OpenProcess(0x00100000,False,pid)
    if not handle:
        error = ctypes.get_last_error()
        if error == 87:
            return
        raise ctypes.WinError(error)
    try:
        if kernel.WaitForSingleObject(handle,0xffffffff) != 0:
            raise ctypes.WinError(ctypes.get_last_error())
    finally:
        kernel.CloseHandle(handle)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--after-pid",type=int,nargs="+",default=[])
    parser.add_argument("--rows",nargs="+",type=int,default=[1,65])
    parser.add_argument("--components",action="store_true")
    args = parser.parse_args()
    for pid in args.after_pid:
        print(f"Waiting for guarded pilot process {pid}.",flush=True)
        await_windows_process(pid)
    print(f"Starting the guarded circle batch for rows {args.rows}.",flush=True)
    command = [sys.executable,"-B",str(HERE/"batch.py"),"--rows",*map(str,args.rows)]
    if args.components:
        command.append("--components")
    return subprocess.call(command,cwd=HERE)


if __name__ == "__main__":
    raise SystemExit(main())
