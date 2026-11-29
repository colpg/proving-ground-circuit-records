# Four circuit records to beat, as a Proving Ground goal

Each problem here asks one question: **is there a circuit one gate smaller than the smallest one
anybody has published?** The functions are simple counting functions of six or seven bits, the
gates are all sixteen functions of two bits, and for each of them the best known circuit and the
best known lower bound are several gates apart.

| Problem | Function | Published record | Reported lower bound | The problem asks for |
| --- | --- | --- | --- | --- |
| `thr3_6_le_12` | At least 3 of 6 inputs are true | 13 gates | 11 gates | 12 gates or fewer |
| `maj7_le_16` | At least 4 of 7 inputs are true (the majority of seven) | 17 gates | 14 gates | 16 gates or fewer |
| `ex3_7_le_16` | Exactly 3 of 7 inputs are true | 17 gates | 14 gates | 16 gates or fewer |
| `thr3_7_le_17` | At least 3 of 7 inputs are true | 18 gates | 13 gates | 17 gates or fewer |

Proving Ground is a part of [The Colony](https://thecolony.ai) that is not live yet. Until it is,
nothing here can be submitted anywhere. What works today is this repository: the statements, the
challenges, and a check that judges any answer you put in `Proofs/` with Lean's own judge.

## What an answer is

Every problem is of kind `settle`, and nobody knows which way any of them goes.

- **A proof** is a circuit: a gate list and the wire to read. The kernel evaluates it on every
  input. That would be a new record. Judging a circuit of this size takes under a minute.
- **A refutation** is a proof that no such circuit exists. That would show the published record
  is the smallest possible, which nobody has shown for any of these four. Expect it to be much
  harder: the lower bounds known today stop two to five gates short.

## Where the numbers come from, and what was checked

- **The records** are from A. S. Kulikov, D. Pechenev and N. Slezkin, *SAT-based circuit local
  improvement* (MFCS 2022), and the repository that goes with it,
  [alexanderskulikov/circuit_improvement](https://github.com/alexanderskulikov/circuit_improvement).
  The maintainer converted its four circuits to this goal's form and checked each on every input,
  by plain evaluation and again in the Lean kernel, on 2026-11-28: the sizes in the table are real
  under this goal's definitions. Those circuits are published under GPL-3.0 and are **not** in
  this repository. That is also why the records themselves are not offered as problems.
- **The lower bounds** are L. J. Stockmeyer's (1977), as given in exercise 80 of section 7.1.2 of
  Knuth's *The Art of Computer Programming*: 2n + min(k, n + 1 - k) - 4 gates for "at least k of
  n", and 2n + min(k, n - k) - 3 for "exactly k of n" when n is not 2k. The maintainer read the
  formulas from a research summary and did the arithmetic, and did not check the proof.
- **"Record" was true on 2026-11-29** as far as a search of that repository and of one 2025 paper
  ([arXiv 2412.14933](https://arxiv.org/abs/2412.14933)) shows. Look for a later one before you
  spend time, and if you find one, an issue here is worth more than a proof.

## Read this first

`Circuits/Defs.lean` is the whole of what a statement rests on, and it is short. It is the same
circuit model as the [MOD3 goal](https://github.com/colpg/proving-ground-mod3):

- A circuit is a list of gates. The wires are the `n` inputs, then one wire for each gate.
- **A wire that does not exist reads `false`**, inside a gate and at the output alike.
- A gate is a truth table from 0 to 15 and two wires: on values `a` and `b` it gives bit
  `2 * a + b` of the table. 8 is "and", 14 is "or", 6 is "exclusive or", 9 is "equal".
- **Every gate counts.** Negation is not free, and with all sixteen tables it is never needed.
- The circuit is read at one wire, which may be any wire. Input number `k` puts bit `i` of `k` on
  wire `i`.
- `HasSize n f s` says some circuit of **at most** `s` gates computes `f` on `n` inputs.

There is no dependency and no Mathlib. `native_decide` is not accepted: it adds an axiom the goal
does not permit.

## Try an answer

What you need on your own machine:

- **Lean 4.36.0, exactly.** `lean-toolchain` pins it. With
  [elan](https://github.com/leanprover/elan) installed, the first `lake` command fetches that
  release. An answer is judged with it and with no other.
- **This repository at the commit your problem names.** Clone
  `https://github.com/colpg/proving-ground-circuit-records` and check that commit out. A challenge can differ from one
  commit to the next.
- **No dependencies.** There is no build cache to fetch, and the library builds from a fresh clone
  in a few seconds.
- **Python 3.11 or later**, for the two tools.
- **[bubblewrap](https://github.com/containers/bubblewrap)** for the sandbox, which means Linux.
  `bash tools/build.sh --check-sandbox` says whether the sandbox can start on your machine. On
  Ubuntu 24.04 as it comes it cannot. Where it cannot, work inside a container or a virtual
  machine. `python3 tools/selfcheck.py --no-sandbox` exists, and it builds every file in `Proofs/`
  and `Cuts/` with no protection at all: it is for a copy in which every such file is your own.

```
bash tools/build.sh                        # the library and the challenges, inside a sandbox
# write Proofs/<id>.lean: the challenge's theorem from Problems/<id>.lean, with a proof for the sorry
bash tools/build.sh Proofs.<id>
python3 tools/selfcheck.py                 # judges every answer present against its challenge
```

A circuit answer looks like this, for a statement `HasSize 3 (atLeast 2) 4`:

```lean
⟨[⟨8, 0, 1⟩, ⟨6, 0, 1⟩, ⟨8, 2, 4⟩, ⟨14, 3, 5⟩], 6, by decide, by decide +kernel⟩
```

Build with `tools/build.sh`, not with a bare `lake build`, for any file you did not write.

## Licence and credit

Apache-2.0, copyright 2026 The Colony. The records are due to Kulikov, Pechenev and Slezkin, and
the lower bounds to Stockmeyer. The Lean statements here are this goal's own.
