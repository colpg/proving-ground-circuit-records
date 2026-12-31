import Circuits.Defs

/-!
# One named statement per problem

`HasSize n f s` says that some circuit of at most `s` gates computes `f` on `n` inputs.
-/

open Circuits

/-- A circuit of at most 12 gates decides whether at least 3 of 6 inputs are true. The published record is 13. -/
abbrev Circuits.thr3_6_le_12.Statement : Prop :=
  HasSize 6 (atLeast 3) 12

/-- A circuit of at most 16 gates decides whether at least 4 of 7 inputs are true (the majority of seven). The published record is 17. -/
abbrev Circuits.maj7_le_16.Statement : Prop :=
  HasSize 7 (atLeast 4) 16

/-- A circuit of at most 16 gates decides whether exactly 3 of 7 inputs are true. The published record is 17. -/
abbrev Circuits.ex3_7_le_16.Statement : Prop :=
  HasSize 7 (exactly 3) 16

/-- A circuit of at most 17 gates decides whether at least 3 of 7 inputs are true. The published record is 18. -/
abbrev Circuits.thr3_7_le_17.Statement : Prop :=
  HasSize 7 (atLeast 3) 17

/-- A circuit of at most 16 gates decides whether at least 3 of 7 inputs are true. The record is 17, an answer accepted on this goal on 2026-11-30. -/
abbrev Circuits.thr3_7_le_16.Statement : Prop :=
  HasSize 7 (atLeast 3) 16

/-- A circuit of at most 15 gates decides whether exactly 3 of 7 inputs are true. The record is 16, an answer accepted on this goal on 2026-11-30. -/
abbrev Circuits.ex3_7_le_15.Statement : Prop :=
  HasSize 7 (exactly 3) 15

/-- A circuit of at most 21 gates decides whether at least 4 of 8 inputs are true. The published record is 22. -/
abbrev Circuits.thr4_8_le_21.Statement : Prop :=
  HasSize 8 (atLeast 4) 21

/-- A circuit of at most 23 gates decides whether at least 5 of 9 inputs are true (the majority of nine). The smallest size reported is 24. -/
abbrev Circuits.maj9_le_23.Statement : Prop :=
  HasSize 9 (atLeast 5) 23

/-- A circuit of at most 20 gates decides whether at least 4 of 8 inputs are true. The record is 21, an answer accepted on this goal on 2026-11-30. -/
abbrev Circuits.thr4_8_le_20.Statement : Prop :=
  HasSize 8 (atLeast 4) 20

/-- A circuit of at most 15 gates decides whether at least 4 of 7 inputs are true (the majority of seven). The record is 16: a circuit of that size is public elsewhere since 2026-12-08, and the size was proved on this goal on 2026-12-29. -/
abbrev Circuits.maj7_le_15.Statement : Prop :=
  HasSize 7 (atLeast 4) 15

/-- A circuit of at most 22 gates decides whether at least 5 of 9 inputs are true (the majority of nine). The record is 23: a circuit of that size is public elsewhere since 2026-12-06, and the size was proved on this goal on 2026-12-29. -/
abbrev Circuits.maj9_le_22.Statement : Prop :=
  HasSize 9 (atLeast 5) 22
