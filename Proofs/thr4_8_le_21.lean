import Circuits.Statements

/-!
A 21-gate threshold-four circuit, obtained by kardashev via single-output resubstitution.
The starting topology was maj08_size22.ckt by Kulikov, Pechenev and Slezkin, revision 451e420f
of https://github.com/alexanderskulikov/circuit_improvement . For an internal gate I computed
which input rows can affect the final answer and expressed the required signal on those rows
using the original wires 5, 6, 7, 15 and 16 (zero-based and in topological order).
I synthesized the replacement using D. E. Knuth's optimal five-input Boolean chains,
distributed by A. P. Goucher, optimal5 revision b7668d77. Unused gates were removed and
complements absorbed into fanout gate tables. I checked all 256 inputs independently.
-/
open Circuits

theorem Circuits.thr4_8_le_21 : Circuits.thr4_8_le_21.Statement := by
  let gates : List Gate := [
    ⟨6, 0, 1⟩,
    ⟨6, 1, 2⟩,
    ⟨14, 8, 9⟩,
    ⟨6, 8, 2⟩,
    ⟨6, 3, 11⟩,
    ⟨6, 3, 4⟩,
    ⟨4, 12, 13⟩,
    ⟨6, 11, 13⟩,
    ⟨6, 10, 14⟩,
    ⟨6, 10, 11⟩,
    ⟨2, 16, 17⟩,
    ⟨7, 15, 7⟩,
    ⟨1, 15, 7⟩,
    ⟨7, 6, 5⟩,
    ⟨1, 6, 5⟩,
    ⟨11, 16, 20⟩,
    ⟨8, 23, 21⟩,
    ⟨13, 22, 16⟩,
    ⟨8, 25, 19⟩,
    ⟨14, 24, 26⟩,
    ⟨13, 18, 27⟩]
  exact ⟨gates, 28, by decide, by decide +kernel⟩
