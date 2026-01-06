#!/usr/bin/python
import json
import sys
from subprocess import check_output
from pathlib import Path

count_file = Path.home() / ".cache/dircount"

try:
    MAX_WS = int(count_file.read_text().strip())
except Exception:
    MAX_WS = 2  # fallback if file missing or corrupt

if len(sys.argv) > 1:
    n = -1
else:
    n = 1

workspaces = json.loads(check_output(["swaymsg", "-t", "get_workspaces"]))
workspace_nums = [ws["num"] for ws in workspaces]
f = next(ws["num"] for ws in workspaces if ws["focused"])

if f + n <= MAX_WS and f + n > 0:
    print(f + n)
else:
    print(f)

