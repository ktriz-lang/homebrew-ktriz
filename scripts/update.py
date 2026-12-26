#!/usr/bin/env python3
"""Point the package file at the latest kTRIZ release. Usage: update.py <file>"""
import json, re, sys, urllib.request

req = urllib.request.Request(
    "https://api.github.com/repos/ktriz-lang/kTRIZ/releases/latest",
    headers={"User-Agent": "ktriz-package-update"},
)
with urllib.request.urlopen(req, timeout=30) as response:
    release = json.load(response)
match = re.fullmatch(r"v(\d+\.\d+\.\d+)", release["tag_name"])
if not match:
    sys.exit(f"unexpected tag {release['tag_name']!r}")
version = match.group(1)
name = f"ktriz-{version}.zip"
digest = next((a.get("digest") or "" for a in release["assets"] if a["name"] == name), "")
if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
    sys.exit(f"no sha256 digest for {name}")
sha = digest.split(":")[1]

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
old = re.search(r"releases/download/v(\d+\.\d+\.\d+)/", text).group(1)
if old == version:
    print(f"current: {version}")
    sys.exit(0)
text = text.replace(f"/v{old}/ktriz-{old}.zip", f"/v{version}/{name}")
text = text.replace(f'"version": "{old}"', f'"version": "{version}"')
text = text.replace(f'"extract_dir": "ktriz-{old}"', f'"extract_dir": "ktriz-{version}"')
text, count = re.subn(r'((?:sha256|"hash":)\s+")[0-9a-f]{64}', rf"\g<1>{sha}", text)
if count != 1:
    sys.exit("checksum line not found")
open(path, "w", encoding="utf-8").write(text)
print(f"updated {old} -> {version}")
