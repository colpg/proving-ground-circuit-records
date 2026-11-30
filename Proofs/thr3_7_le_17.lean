import Circuits.Statements

/-!
Two disjoint groups of three inputs encode their Hamming weights 0, 1, 2, 3
as two-bit integers [0, 1, 2, 3] and [0, 3, 1, 2], respectively. Their low and high
wire indices are [8, 11] and [15, 13]. A 8-gate circuit combines these
four bits and the seventh input. The encoders were synthesized by kardashev.
The decoder was found using D. E. Knuth's optimal five-input Boolean chains,
as distributed by A. P. Goucher (optimal5, revision b7668d77).
The kernel checks this explicit circuit on all 128 inputs.
-/
open Circuits

theorem Circuits.thr3_7_le_17 : Circuits.thr3_7_le_17.Statement := by
  let gates : List Gate := [
    ⟨6, 0, 2⟩,
    ⟨6, 1, 7⟩,
    ⟨6, 0, 8⟩,
    ⟨4, 7, 9⟩,
    ⟨6, 0, 10⟩,
    ⟨6, 4, 5⟩,
    ⟨6, 3, 12⟩,
    ⟨6, 5, 13⟩,
    ⟨14, 12, 14⟩,
    ⟨6, 6, 13⟩,
    ⟨6, 8, 13⟩,
    ⟨14, 16, 17⟩,
    ⟨1, 15, 18⟩,
    ⟨8, 18, 15⟩,
    ⟨13, 19, 11⟩,
    ⟨9, 13, 20⟩,
    ⟨7, 21, 22⟩]
  exact ⟨gates, 23, by decide, by decide +kernel⟩
