#!/usr/bin/env python3
"""check_sources.py [--tree FILE]

Has a record moved? Each problem `<function>_le_<s>` of this goal asks for a circuit of at most s gates, one fewer
than the smallest known when the problem was written. The records come from the repository of Kulikov, Pechenev and
Slezkin, which keeps its circuits as files named `<function>_size<gates>.ckt`. This script lists that repository's
files again and compares: for each function of this goal, the smallest size it holds, against the smallest s that
this goal asks for.

It prints one line for each function. It exits 0 when the repository holds no circuit as small as a problem asks
for; 1 when it does (the question has then been answered there, and the maintainer has to say so and add a
successor); and 2 when the list could not be read or understood, which is not a clean bill. It also prints the
commit the repository's head is at, so that a change there is seen even when no record moved.

A circuit of 24 gates for the majority of nine is reported in a paper and is not a file of that repository; this
check cannot see such a record. With --tree it reads a saved copy of the list (the JSON that GitHub's API gives for
a tree), which is how it is tested. Standard library only."""
import glob, json, os, re, sys, urllib.request

REPO = "alexanderskulikov/circuit_improvement"
TREE = "https://api.github.com/repos/%s/git/trees/HEAD?recursive=1" % REPO
HERE = os.path.dirname(os.path.abspath(__file__))
# A problem's function, and the name that repository gives its files.
THEIRS = {"thr3_6": "th3_6", "thr3_7": "th3_7", "thr4_8": "maj08", "ex3_7": "ex3_7", "maj7": "maj07", "maj9": "maj09"}


def fetch(url):
    headers = {"User-Agent": "generic-client", "Accept": "application/vnd.github+json"}
    if os.environ.get("GITHUB_TOKEN"): headers["Authorization"] = "Bearer " + os.environ["GITHUB_TOKEN"]
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as r:
        return r.read().decode("utf-8")


def main():
    asks = {}
    for path in sorted(glob.glob(os.path.join(HERE, "..", "proving-ground", "problems", "*_le_*.toml"))):
        m = re.fullmatch(r"([a-z0-9_]+)_le_(\d+)\.toml", os.path.basename(path))
        if m: asks[m.group(1)] = min(asks.get(m.group(1), 10 ** 9), int(m.group(2)))
    if not asks:
        print("no record problem found: nothing was compared"); return 2
    unknown = sorted(set(asks) - set(THEIRS))
    if unknown:
        print("no file name is written down here for: %s" % ", ".join(unknown)); return 2
    try:
        i = sys.argv.index("--tree") if "--tree" in sys.argv else None
        tree = json.loads(open(sys.argv[i + 1], encoding="utf-8").read() if i else fetch(TREE))
    except Exception as e:
        print("the list could not be read: %s" % e); return 2
    sizes = {}
    for e in tree.get("tree", []):
        m = re.fullmatch(r"(?:.*/)?([A-Za-z0-9_]+?)_size(\d+)\.ckt", e.get("path", ""))
        if m: sizes.setdefault(m.group(1), []).append(int(m.group(2)))
    if tree.get("truncated") or len(sizes) < 30:
        print("the list was read but not understood: %d functions, truncated %s" % (len(sizes), tree.get("truncated"))); return 2
    print("the repository's head is at %s" % str(tree.get("sha"))[:8])
    moved = 0
    for fn, s in sorted(asks.items()):
        have = sorted(sizes.get(THEIRS[fn], []))
        state = "as stated"
        if have and have[0] <= s: state = "MOVED"; moved += 1
        elif not have: state = "no file there"
        print("%s: this goal asks for %d gates or fewer, the repository's smallest `%s` has %s: %s" % (fn, s, THEIRS[fn], have[0] if have else "none", state))
    print("%d of %d records moved" % (moved, len(asks)))
    return 1 if moved else 0


if __name__ == "__main__":
    sys.exit(main())
