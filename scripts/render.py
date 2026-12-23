#!/usr/bin/env python3
"""Run `quarto render` with the given arguments, one render at a time.

Two renders of one book at once overwrite each other's files. Each run takes a lock on
.render.lock and waits for any earlier run to finish, so several agents can render safely.
"""
import fcntl
import pathlib
import subprocess
import sys

root = pathlib.Path(__file__).resolve().parent.parent

with open(root / ".render.lock", "w") as lock:
    try:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        print("Waiting for another render to finish.", file=sys.stderr)
        fcntl.flock(lock, fcntl.LOCK_EX)
    sys.exit(subprocess.call(["quarto", "render", *sys.argv[1:]], cwd=root))
