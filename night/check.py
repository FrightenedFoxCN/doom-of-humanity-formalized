"""Reproduce the night shift with Python 3.10+ and the pinned Lean toolchain."""

import argparse
import csv
import io
import math
import os
from pathlib import Path
import subprocess
from collections import Counter

ROOT = Path(__file__).resolve().parent.parent
N = 12
RUN_A = "f6752b5071518434fad559733a9f1f47f61c8969"
RUN_B = "1fdb8f83d4f077b7d8e684a3c8698c7d0533251f"


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def command(*args, expected=0, extra=None):
    env = os.environ.copy()
    env.pop("NIGHT_STOP_AFTER", None)
    env.update(extra or {})
    result = subprocess.run(args, cwd=ROOT, text=True, env=env,
                            capture_output=True, timeout=180)
    if result.returncode != expected:
        raise SystemExit(f"{args} exited {result.returncode}\n{result.stdout}{result.stderr}")
    return result.stdout + (result.stderr if expected else "")


def tape(rev):
    return f"{int(rev[:3], 16):012b}"


def verify_history():
    for path, sha in [("night/REGISTRATION.md", RUN_A), ("night/frozen.txt", RUN_B)]:
        recorded = command("git", "log", "-1", "--format=%H", "--diff-filter=A", "--", path)
        require(recorded.strip() == sha, f"{path}: missing or changed history, use a full clone")
        command("git", "diff", "--exit-code", sha, "--", path)
    require(command("git", "rev-parse", RUN_B + "^").strip() == RUN_A,
            "The freeze must immediately follow registration")
    print("Git receipts verified. The author controlled both commits.")


def verify_census(frozen):
    # Treat the bits as a single integer. Shifting one place supplies the previous lamp.
    rows = csv.reader(io.StringIO(command("lake", "env", "lean", "--run", "Replay.lean", "--csv")))
    require(next(rows) == "tape,baseline_errors,frozen_errors,baseline_hits,frozen_hits,balance".split(","),
            "Unexpected CSV columns")
    histogram = Counter()
    tape_hits = {}
    for number, row in zip(range(2**N), rows, strict=True):
        raw = number ^ (number >> 1)
        adjusted = raw ^ frozen
        direct, corrected = N - raw.bit_count(), N - adjusted.bit_count()
        expected = [f"{x:012b}" for x in (number, raw, adjusted)]
        expected += [str(direct), str(corrected), "0" if adjusted else "4096"]
        require(row == expected, f"Tape {number}: {row} differs from {expected}")
        histogram[corrected] += 1
        tape_hits[row[0]] = direct, corrected
    require(tape_hits[tape(RUN_A)] == (7, 12) and tape_hits[tape(RUN_B)] == (9, 4),
            "One of the four scores changed")
    require(all(histogram[k] == math.comb(N, k) for k in range(N + 1)), "Unexpected null distribution")
    output = command("lake", "env", "lean", "--run", "Replay.lean")
    for sha in (RUN_A, RUN_B):
        direct, corrected = tape_hits[tape(sha)]
        require(f"{tape(sha)}    {direct}/12 → {corrected}/12" in output, "Report differs from Git")
    invalid = command("lake", "env", "lean", "--run", "Replay.lean", "111", expected=2)
    require("twelve binary digits" in invalid, "Incomplete record passed validation")
    print("All 4,096 tapes, 13 score bins, 2 examples and 1 failed replication reproduced.")


def verify_orbits():
    histogram = Counter()
    for start in range(2**N):
        x = start
        for period in range(1, 17):
            x ^= x >> 1
            if x == start:
                histogram[period] += 1
                break
    require(histogram == {1: 2, 2: 2, 4: 12, 8: 240, 16: 3840}, "Period spectrum changed")
    output = command("lake", "env", "lean", "--run", "Replay.lean", "--orbit")
    rows = csv.DictReader(io.StringIO(output))
    a, b = int(tape(RUN_A), 2), int(tape(RUN_B), 2)
    for i, row in zip(range(17), rows, strict=True):
        require(row == {"revision": str(i), "discovery": f"{a:012b}", "replication": f"{b:012b}"},
                f"Wrong orbit at revision {i}")
        a ^= a >> 1
        b ^= b >> 1
    print("Both records repeat after 16 passes. So do 3,838 other records.")


def verify_audit():
    audit = command("lake", "env", "lean", "Audit.lean")
    actual = {s.split()[1] for s in audit.splitlines() if s.startswith("checked ")}
    expected = {"Doom"} | {".".join(p.relative_to(ROOT).with_suffix("").parts)
                           for p in (ROOT / "Doom").rglob("*.lean")}
    require(actual == expected, f"Module inventory differs: {sorted(actual ^ expected)}")
    previous = command("lake", "env", "lean", "Review.lean")
    require("42 theorem names accepted" in previous, "Previous edition failed review")
    print(f"All {len(actual)} modules passed the axiom audit. The previous 42 names still pass.")


def verify_printer(full):
    for hours in (range(13) if full else [0, 4, 12]):
        output = command("lake", "env", "lean", "Press.lean", extra={"NIGHT_STOP_AFTER": str(hours)})
        count = "name" if hours == 0 else "names"
        require(f"{2**hours} theorem {count} / 1 statement / 1 proof body" in output.splitlines(),
                f"Unreconciled print run at hour {hours}")
        require("Run.calibration Run.discovery" in output, "The printer discovered something new")
    invalid = command("lake", "env", "lean", "Press.lean", extra={"NIGHT_STOP_AFTER": "13"}, expected=1)
    require("must be an integer from 0 to 12" in invalid, "Invalid stop was accepted")
    print("Stop receipts match the actual number of declarations. One proof body survives.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--history", action="store_true", help="check original commits in a full Git clone")
    parser.add_argument("--full", action="store_true", help="test all thirteen printer cutoffs")
    args = parser.parse_args()
    if args.history:
        verify_history()
    frozen = (ROOT / "night/frozen.txt").read_text(encoding="ascii").strip()
    a = int(tape(RUN_A), 2)
    require(frozen == f"{a ^ (a >> 1):012b}", "The corrections differ from the first run")
    command("lake", "build")
    verify_census(int(frozen, 2))
    verify_orbits()
    verify_audit()
    verify_printer(args.full)


if __name__ == "__main__":
    main()
