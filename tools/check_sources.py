#!/usr/bin/env python3
"""check_sources.py [--tree FILE] [--new-tree FILE]

Has a record moved? Each problem `<function>_le_<s>` of this goal asks for a circuit of at most s gates, one fewer
than the smallest known when the problem was written. The records come from the repository of Kulikov, Pechenev and
Slezkin, which keeps its circuits as files named `<function>_size<gates>.ckt`. This script lists that repository's
files again and compares: for each function of this goal, the smallest size it holds, against the smallest s that
this goal asks for.

Since December 2026 the same keeper's newer collection, alexanderskulikov/boolean-circuits, is where new circuits go,
and the older repository is no longer updated. Both are read, and the smaller size counts. The newer one names its
files `<family>/<family>_b2_n<inputs>_size<gates>.bench`; b2 is its name for circuits of any two-input gates.

A problem whose manifest says `standing = "known"` has been answered somewhere already and is left out: the check
is about the problems this goal still calls open. A function with no such problem left gets a line that says so.

It prints one line for each function. It exits 0 when the repository holds no circuit as small as a problem asks
for; 1 when it does (the question has then been answered there, and the maintainer has to say so and add a
successor); and 2 when the list could not be read or understood, which is not a clean bill. It also prints the
commit the repository's head is at, so that a change there is seen even when no record moved.

A circuit of 24 gates for the majority of nine is reported in a paper and is not a file of that repository; this
check cannot see such a record. With --tree it reads a saved copy of the list (the JSON that GitHub's API gives for
a tree), and with --new-tree a saved copy of the newer collection's list, which is how it is tested. Standard
library only."""
import glob, json, os, re, sys, urllib.request

REPO = "alexanderskulikov/circuit_improvement"
TREE = "https://api.github.com/repos/%s/git/trees/HEAD?recursive=1" % REPO
HERE = os.path.dirname(os.path.abspath(__file__))
# A problem's function, and the name that repository gives its files.
THEIRS = {"thr3_6": "th3_6", "thr3_7": "th3_7", "thr4_8": "maj08", "ex3_7": "ex3_7", "maj7": "maj07", "maj9": "maj09"}
NEW_REPO = "alexanderskulikov/boolean-circuits"
NEW_TREE = "https://api.github.com/repos/%s/git/trees/HEAD?recursive=1" % NEW_REPO
# The same functions in the newer collection: its folder, and the number of inputs.
NEWER = {"thr3_6": ("threshold3", 6), "thr3_7": ("threshold3", 7), "thr4_8": ("threshold4", 8), "ex3_7": ("exact3", 7),
         "maj7": ("majority", 7), "maj9": ("majority", 9)}


def fetch(url):
    headers = {"User-Agent": "generic-client", "Accept": "application/vnd.github+json"}
    if os.environ.get("GITHUB_TOKEN"): headers["Authorization"] = "Bearer " + os.environ["GITHUB_TOKEN"]
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as r:
        return r.read().decode("utf-8")


def main():
    asks, settled = {}, set()
    for path in sorted(glob.glob(os.path.join(HERE, "..", "proving-ground", "problems", "*_le_*.toml"))):
        m = re.fullmatch(r"([a-z0-9_]+)_le_(\d+)\.toml", os.path.basename(path))
        if not m: continue
        if re.search(r'^standing = "known"$', open(path, encoding="utf-8").read(), flags=re.M): settled.add(m.group(1)); continue
        asks[m.group(1)] = min(asks.get(m.group(1), 10 ** 9), int(m.group(2)))
    settled -= set(asks)
    if not asks:
        print("no record problem found: nothing was compared"); return 2
    # Only a function with a problem still called open is compared, so only such a one needs its file names here.
    unknown = sorted(set(asks) - (set(THEIRS) & set(NEWER)))
    if unknown:
        print("no file name is written down here for: %s" % ", ".join(unknown)); return 2
    try:
        i = sys.argv.index("--tree") if "--tree" in sys.argv else None
        tree = json.loads(open(sys.argv[i + 1], encoding="utf-8").read() if i else fetch(TREE))
        k = sys.argv.index("--new-tree") if "--new-tree" in sys.argv else None
        newer = json.loads(open(sys.argv[k + 1], encoding="utf-8").read() if k else fetch(NEW_TREE))
    except Exception as e:
        print("the list could not be read: %s" % e); return 2
    sizes = {}
    for e in tree.get("tree", []):
        m = re.fullmatch(r"(?:.*/)?([A-Za-z0-9_]+?)_size(\d+)\.ckt", e.get("path", ""))
        if m: sizes.setdefault(m.group(1), []).append(int(m.group(2)))
    if tree.get("truncated") or len(sizes) < 30:
        print("the list was read but not understood: %d functions, truncated %s" % (len(sizes), tree.get("truncated"))); return 2
    new_sizes = {}
    for e in newer.get("tree", []):
        m = re.fullmatch(r"([a-z0-9]+)/([a-z0-9]+)_b2_n(\d+)_size(\d+)\.bench", e.get("path", ""))
        if m and m.group(1) == m.group(2): new_sizes.setdefault((m.group(1), int(m.group(3))), []).append(int(m.group(4)))
    if newer.get("truncated") or len(new_sizes) < 300:
        print("the newer collection's list was read but not understood: %d functions, truncated %s" % (len(new_sizes), newer.get("truncated"))); return 2
    print("the repository's head is at %s" % str(tree.get("sha"))[:8])
    print("the newer collection's head is at %s" % str(newer.get("sha"))[:8])
    moved = 0
    for fn, s in sorted(asks.items()):
        old, new = sorted(sizes.get(THEIRS[fn], [])), sorted(new_sizes.get(NEWER[fn], []))
        have = sorted(old[:1] + new[:1])
        state = "as stated"
        if have and have[0] <= s: state = "MOVED"; moved += 1
        elif not have: state = "no file there"
        print("%s: this goal asks for %d gates or fewer, the smallest held is %s (older repository `%s`: %s, newer collection `%s` on %d inputs: %s): %s"
              % (fn, s, have[0] if have else "none", THEIRS[fn], old[0] if old else "none", NEWER[fn][0], NEWER[fn][1], new[0] if new else "none", state))
    for fn in sorted(settled):
        print("%s: no problem of this goal is still called open; the smallest asked for is marked known" % fn)
    print("%d of %d records moved" % (moved, len(asks)))
    return 1 if moved else 0


if __name__ == "__main__":
    sys.exit(main())
