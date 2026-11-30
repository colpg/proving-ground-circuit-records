import Circuits.Statements

/-!
Two disjoint groups of three inputs encode their Hamming weights 0, 1, 2, 3
as two-bit integers [0, 3, 1, 2] and [0, 3, 1, 2], respectively. Their low and high
wire indices are [10, 8] and [14, 12]. A 8-gate circuit combines these
four bits and the seventh input. The encoders were synthesized by kardashev.
The decoder was found using D. E. Knuth's optimal five-input Boolean chains,
as distributed by A. P. Goucher (optimal5, revision b7668d77).
The kernel checks this explicit circuit on all 128 inputs.
-/
open Circuits

theorem Circuits.ex3_7_le_16 : Circuits.ex3_7_le_16.Statement := by
  let gates : List Gate := [
    ⟨6, 1, 2⟩,
    ⟨6, 0, 7⟩,
    ⟨6, 2, 8⟩,
    ⟨14, 7, 9⟩,
    ⟨6, 4, 5⟩,
    ⟨6, 3, 11⟩,
    ⟨6, 5, 12⟩,
    ⟨14, 11, 13⟩,
    ⟨1, 10, 14⟩,
    ⟨6, 10, 14⟩,
    ⟨13, 15, 12⟩,
    ⟨8, 17, 6⟩,
    ⟨6, 18, 16⟩,
    ⟨6, 6, 12⟩,
    ⟨9, 20, 8⟩,
    ⟨1, 19, 21⟩]
  exact ⟨gates, 22, by decide, by decide +kernel⟩
