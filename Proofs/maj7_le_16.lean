import Circuits.Statements

/-!
A mathematical construction for the known size-16 majority-of-seven bound.
The earlier published bound is credited to Zachary Wilson (Prompt Solutions LLC),
with Claude and a local open-weights model, as recorded in
https://github.com/alexanderskulikov/boolean-circuits (majority, n=7, B2).
Derivation here uses triple parity p and unanimity u, and pair difference d
and both-opposite-to-p flag e. The majority b of the first five bits is
p xor (not u and (d or e)); their count is 2 or 3 iff u = e.
The last two bits reverse b precisely when both disagree with b and u = e.
-/
open Circuits

theorem Circuits.maj7_le_16 : Circuits.maj7_le_16.Statement := by
  let gates : List Gate := [
    ⟨6, 0, 1⟩,
    ⟨6, 1, 2⟩,
    ⟨1, 7, 8⟩,
    ⟨6, 7, 2⟩,
    ⟨6, 3, 4⟩,
    ⟨6, 3, 10⟩,
    ⟨4, 12, 11⟩,
    ⟨14, 11, 13⟩,
    ⟨2, 9, 14⟩,
    ⟨6, 10, 15⟩,
    ⟨9, 9, 13⟩,
    ⟨6, 5, 16⟩,
    ⟨6, 6, 16⟩,
    ⟨8, 18, 19⟩,
    ⟨8, 20, 17⟩,
    ⟨6, 16, 21⟩]
  exact ⟨gates, 22, by decide, by decide +kernel⟩
