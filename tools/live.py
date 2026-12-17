#!/usr/bin/env python3
"""Restart the game whenever a Godot file changes.

    python3 tools/live.py                 # windowed, ~1s relaunch per save
    python3 tools/live.py --headless      # no window, smoke-check only

Godot scripts are interpreted, so the *editor's* F5 gives you true hot reload
(save -> running game updates in place). This script is the alternative when the
game runs as its own process: save -> process restarts with the new code.
"""

import argparse
import os
import signal
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WATCHED = (".gd", ".tscn", ".tres", ".gdshader", ".godot")


def snapshot():
    stamps = {}
    for base, dirs, files in os.walk(ROOT):
        dirs[:] = [d for d in dirs if d not in (".godot", ".git", "__pycache__")]
        for name in files:
            if name.endswith(WATCHED):
                path = os.path.join(base, name)
                try:
                    stamps[path] = os.stat(path).st_mtime_ns
                except OSError:
                    pass
    return stamps


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--headless", action="store_true")
    parser.add_argument("--quit-after", type=int, default=0)
    args = parser.parse_args()

    cmd = ["godot", "--path", ROOT]
    if args.headless:
        cmd.append("--headless")
    if args.quit_after:
        cmd += ["--quit-after", str(args.quit_after)]

    stamps = snapshot()
    proc = subprocess.Popen(cmd)
    print(f"[live] started ({' '.join(cmd[1:])}), watching {len(stamps)} files", flush=True)

    try:
        while True:
            time.sleep(0.4)
            if proc.poll() is not None:
                print("[live] game exited", flush=True)
                return proc.returncode

            current = snapshot()
            changed = [p for p, t in current.items() if stamps.get(p) != t]
            if changed:
                stamps = current
                names = ", ".join(os.path.relpath(p, ROOT) for p in sorted(changed)[:3])
                print(f"[live] changed {names} -> restarting", flush=True)
                proc.terminate()
                try:
                    proc.wait(timeout=3)
                except subprocess.TimeoutExpired:
                    proc.kill()
                proc = subprocess.Popen(cmd)
    except KeyboardInterrupt:
        pass
    finally:
        if proc.poll() is None:
            proc.terminate()
            try:
                proc.wait(timeout=3)
            except subprocess.TimeoutExpired:
                proc.kill()
        print("[live] stopped", flush=True)
    return 0


if __name__ == "__main__":
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    sys.exit(main())
