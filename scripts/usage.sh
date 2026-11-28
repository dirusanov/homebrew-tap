#!/bin/bash
# How many people get and use the Vaulto Mac apps — without any tracking in the apps.
#
#   scripts/usage.sh                    # print the summary
#   scripts/usage.sh --save usage.jsonl # also append a dated snapshot (compare days)
#
# Sources (all from GitHub; traffic needs push access to the repos, i.e. `gh auth`):
# - installs: downloads of the release archives. Homebrew installs download the same
#   versioned archive, so they are included. Our own test downloads are counted too.
# - active installs: downloads of appcast.xml. Every installed app with automatic
#   updates on fetches it about once a day, so the daily growth of this number
#   approximates daily active installs (Vaulto Note since 0.1.1, Vaulto Island since 0.11.0).
# - interest: stars, forks, repo page views and clones (last 14 days).
set -euo pipefail

SAVE=""
[ "${1:-}" = "--save" ] && SAVE="${2:?usage: scripts/usage.sh --save <file.jsonl>}"

python3 - "$SAVE" <<'PY'
import datetime, json, subprocess, sys

def gh(path):
    out = subprocess.run(["gh", "api", "--paginate", path], capture_output=True, text=True)
    if out.returncode != 0:
        return None
    text = out.stdout.strip()
    # --paginate concatenates JSON arrays: "[...][...]"
    return json.loads(text.replace("][", ",")) if text.startswith("[") else json.loads(text)

apps = {"Vaulto Island": "dirusanov/vaulto-island", "Vaulto Note": "dirusanov/vaulto-note-mac"}
snapshot = {"date": datetime.date.today().isoformat(), "apps": {}}
for name, repo in apps.items():
    releases = gh(f"repos/{repo}/releases") or []
    installs, checks, per_version = 0, 0, []
    for rel in releases:
        rel_installs = 0
        for asset in rel.get("assets", []):
            n, count = asset["name"], asset["download_count"]
            if n == "appcast.xml":
                checks += count
            elif n.endswith((".zip", ".dmg")):
                rel_installs += count
        installs += rel_installs
        per_version.append((rel["tag_name"], rel_installs))
    info = gh(f"repos/{repo}") or {}
    views = gh(f"repos/{repo}/traffic/views") or {}
    clones = gh(f"repos/{repo}/traffic/clones") or {}
    data = {
        "downloads": installs, "update_checks": checks,
        "stars": info.get("stargazers_count"), "forks": info.get("forks_count"),
        "views_14d": views.get("count"), "visitors_14d": views.get("uniques"),
        "clones_14d": clones.get("count"),
    }
    snapshot["apps"][name] = data
    print(f"\n{name}  ({repo})")
    print(f"  downloads (app archives, incl. Homebrew): {installs}")
    print(f"  update checks (appcast.xml fetches):      {checks}")
    print(f"  stars {data['stars']} · forks {data['forks']} · page views 14d {data['views_14d']} "
          f"(unique {data['visitors_14d']}) · clones 14d {data['clones_14d']}")
    print("  by version: " + ", ".join(f"{t} {c}" for t, c in per_version[:6]))

tap = gh("repos/dirusanov/homebrew-tap/traffic/clones") or {}
snapshot["tap_clones_14d"] = tap.get("count")
print(f"\nHomebrew tap clones, 14d: {tap.get('count')} (unique {tap.get('uniques')}) — roughly first-time brew installs")

if sys.argv[1]:
    with open(sys.argv[1], "a") as f:
        f.write(json.dumps(snapshot, ensure_ascii=False) + "\n")
    print(f"\nsaved snapshot to {sys.argv[1]}")
PY
