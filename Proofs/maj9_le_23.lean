import Circuits.Statements

/-!
A mathematical construction for the known size-23 majority-of-nine bound.
The earlier published bound is credited to Zachary Wilson (Prompt Solutions LLC),
with Claude and a local open-weights model, as recorded in
https://github.com/alexanderskulikov/boolean-circuits (majority, n=9, B2).
Derivation: partition the first eight inputs into two triples and a pair.
Triple parity p, q and unanimity u, v determine their counts; d indicates
that the pair differs, e indicates that both its inputs oppose p. Relative
to p the total number of opposite bits is 2H+L with
H = (1-u)+e+XNOR(q xor p,v) and L = (q xor p)+d+(x9 xor p).
The majority differs from p by H's parity if H is 0 or 3, or if all three
low bits equal that parity, and by the opposite otherwise.
The 512 truth-table rows are divided into short independently checked blocks.
-/
open Circuits

private def majorityNineGates : List Gate := [
  ⟨6, 0, 2⟩,
  ⟨6, 1, 2⟩,
  ⟨6, 9, 1⟩,
  ⟨1, 9, 10⟩,
  ⟨6, 3, 5⟩,
  ⟨6, 4, 5⟩,
  ⟨6, 13, 4⟩,
  ⟨1, 13, 14⟩,
  ⟨6, 6, 7⟩,
  ⟨6, 7, 11⟩,
  ⟨4, 18, 17⟩,
  ⟨6, 12, 19⟩,
  ⟨6, 16, 20⟩,
  ⟨6, 15, 21⟩,
  ⟨6, 11, 22⟩,
  ⟨9, 19, 23⟩,
  ⟨8, 20, 24⟩,
  ⟨6, 17, 23⟩,
  ⟨6, 8, 22⟩,
  ⟨1, 26, 27⟩,
  ⟨4, 28, 21⟩,
  ⟨1, 25, 29⟩,
  ⟨6, 22, 30⟩
]

private theorem majorityNineBlock0 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 0))).getD 31 false =
        atLeast 5 (bits 9 (k + 0)) := by
  decide +kernel

private theorem majorityNineBlock1 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 16))).getD 31 false =
        atLeast 5 (bits 9 (k + 16)) := by
  decide +kernel

private theorem majorityNineBlock2 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 32))).getD 31 false =
        atLeast 5 (bits 9 (k + 32)) := by
  decide +kernel

private theorem majorityNineBlock3 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 48))).getD 31 false =
        atLeast 5 (bits 9 (k + 48)) := by
  decide +kernel

private theorem majorityNineBlock4 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 64))).getD 31 false =
        atLeast 5 (bits 9 (k + 64)) := by
  decide +kernel

private theorem majorityNineBlock5 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 80))).getD 31 false =
        atLeast 5 (bits 9 (k + 80)) := by
  decide +kernel

private theorem majorityNineBlock6 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 96))).getD 31 false =
        atLeast 5 (bits 9 (k + 96)) := by
  decide +kernel

private theorem majorityNineBlock7 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 112))).getD 31 false =
        atLeast 5 (bits 9 (k + 112)) := by
  decide +kernel

private theorem majorityNineBlock8 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 128))).getD 31 false =
        atLeast 5 (bits 9 (k + 128)) := by
  decide +kernel

private theorem majorityNineBlock9 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 144))).getD 31 false =
        atLeast 5 (bits 9 (k + 144)) := by
  decide +kernel

private theorem majorityNineBlock10 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 160))).getD 31 false =
        atLeast 5 (bits 9 (k + 160)) := by
  decide +kernel

private theorem majorityNineBlock11 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 176))).getD 31 false =
        atLeast 5 (bits 9 (k + 176)) := by
  decide +kernel

private theorem majorityNineBlock12 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 192))).getD 31 false =
        atLeast 5 (bits 9 (k + 192)) := by
  decide +kernel

private theorem majorityNineBlock13 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 208))).getD 31 false =
        atLeast 5 (bits 9 (k + 208)) := by
  decide +kernel

private theorem majorityNineBlock14 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 224))).getD 31 false =
        atLeast 5 (bits 9 (k + 224)) := by
  decide +kernel

private theorem majorityNineBlock15 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 240))).getD 31 false =
        atLeast 5 (bits 9 (k + 240)) := by
  decide +kernel

private theorem majorityNineBlock16 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 256))).getD 31 false =
        atLeast 5 (bits 9 (k + 256)) := by
  decide +kernel

private theorem majorityNineBlock17 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 272))).getD 31 false =
        atLeast 5 (bits 9 (k + 272)) := by
  decide +kernel

private theorem majorityNineBlock18 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 288))).getD 31 false =
        atLeast 5 (bits 9 (k + 288)) := by
  decide +kernel

private theorem majorityNineBlock19 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 304))).getD 31 false =
        atLeast 5 (bits 9 (k + 304)) := by
  decide +kernel

private theorem majorityNineBlock20 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 320))).getD 31 false =
        atLeast 5 (bits 9 (k + 320)) := by
  decide +kernel

private theorem majorityNineBlock21 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 336))).getD 31 false =
        atLeast 5 (bits 9 (k + 336)) := by
  decide +kernel

private theorem majorityNineBlock22 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 352))).getD 31 false =
        atLeast 5 (bits 9 (k + 352)) := by
  decide +kernel

private theorem majorityNineBlock23 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 368))).getD 31 false =
        atLeast 5 (bits 9 (k + 368)) := by
  decide +kernel

private theorem majorityNineBlock24 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 384))).getD 31 false =
        atLeast 5 (bits 9 (k + 384)) := by
  decide +kernel

private theorem majorityNineBlock25 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 400))).getD 31 false =
        atLeast 5 (bits 9 (k + 400)) := by
  decide +kernel

private theorem majorityNineBlock26 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 416))).getD 31 false =
        atLeast 5 (bits 9 (k + 416)) := by
  decide +kernel

private theorem majorityNineBlock27 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 432))).getD 31 false =
        atLeast 5 (bits 9 (k + 432)) := by
  decide +kernel

private theorem majorityNineBlock28 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 448))).getD 31 false =
        atLeast 5 (bits 9 (k + 448)) := by
  decide +kernel

private theorem majorityNineBlock29 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 464))).getD 31 false =
        atLeast 5 (bits 9 (k + 464)) := by
  decide +kernel

private theorem majorityNineBlock30 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 480))).getD 31 false =
        atLeast 5 (bits 9 (k + 480)) := by
  decide +kernel

private theorem majorityNineBlock31 :
    ∀ k, k < 16 →
      (run majorityNineGates (bits 9 (k + 496))).getD 31 false =
        atLeast 5 (bits 9 (k + 496)) := by
  decide +kernel

theorem Circuits.maj9_le_23 : Circuits.maj9_le_23.Statement := by
  refine ⟨majorityNineGates, 31, by decide, ?_⟩
  unfold Computes
  intro k hk
  change k < 512 at hk
  by_cases h0 : k < 16
  · simpa only [Nat.add_zero] using majorityNineBlock0 k h0
  by_cases h1 : k < 32
  · have small : k - 16 < 16 := by omega
    have eq : k - 16 + 16 = k := by omega
    simpa only [eq] using majorityNineBlock1 (k - 16) small
  by_cases h2 : k < 48
  · have small : k - 32 < 16 := by omega
    have eq : k - 32 + 32 = k := by omega
    simpa only [eq] using majorityNineBlock2 (k - 32) small
  by_cases h3 : k < 64
  · have small : k - 48 < 16 := by omega
    have eq : k - 48 + 48 = k := by omega
    simpa only [eq] using majorityNineBlock3 (k - 48) small
  by_cases h4 : k < 80
  · have small : k - 64 < 16 := by omega
    have eq : k - 64 + 64 = k := by omega
    simpa only [eq] using majorityNineBlock4 (k - 64) small
  by_cases h5 : k < 96
  · have small : k - 80 < 16 := by omega
    have eq : k - 80 + 80 = k := by omega
    simpa only [eq] using majorityNineBlock5 (k - 80) small
  by_cases h6 : k < 112
  · have small : k - 96 < 16 := by omega
    have eq : k - 96 + 96 = k := by omega
    simpa only [eq] using majorityNineBlock6 (k - 96) small
  by_cases h7 : k < 128
  · have small : k - 112 < 16 := by omega
    have eq : k - 112 + 112 = k := by omega
    simpa only [eq] using majorityNineBlock7 (k - 112) small
  by_cases h8 : k < 144
  · have small : k - 128 < 16 := by omega
    have eq : k - 128 + 128 = k := by omega
    simpa only [eq] using majorityNineBlock8 (k - 128) small
  by_cases h9 : k < 160
  · have small : k - 144 < 16 := by omega
    have eq : k - 144 + 144 = k := by omega
    simpa only [eq] using majorityNineBlock9 (k - 144) small
  by_cases h10 : k < 176
  · have small : k - 160 < 16 := by omega
    have eq : k - 160 + 160 = k := by omega
    simpa only [eq] using majorityNineBlock10 (k - 160) small
  by_cases h11 : k < 192
  · have small : k - 176 < 16 := by omega
    have eq : k - 176 + 176 = k := by omega
    simpa only [eq] using majorityNineBlock11 (k - 176) small
  by_cases h12 : k < 208
  · have small : k - 192 < 16 := by omega
    have eq : k - 192 + 192 = k := by omega
    simpa only [eq] using majorityNineBlock12 (k - 192) small
  by_cases h13 : k < 224
  · have small : k - 208 < 16 := by omega
    have eq : k - 208 + 208 = k := by omega
    simpa only [eq] using majorityNineBlock13 (k - 208) small
  by_cases h14 : k < 240
  · have small : k - 224 < 16 := by omega
    have eq : k - 224 + 224 = k := by omega
    simpa only [eq] using majorityNineBlock14 (k - 224) small
  by_cases h15 : k < 256
  · have small : k - 240 < 16 := by omega
    have eq : k - 240 + 240 = k := by omega
    simpa only [eq] using majorityNineBlock15 (k - 240) small
  by_cases h16 : k < 272
  · have small : k - 256 < 16 := by omega
    have eq : k - 256 + 256 = k := by omega
    simpa only [eq] using majorityNineBlock16 (k - 256) small
  by_cases h17 : k < 288
  · have small : k - 272 < 16 := by omega
    have eq : k - 272 + 272 = k := by omega
    simpa only [eq] using majorityNineBlock17 (k - 272) small
  by_cases h18 : k < 304
  · have small : k - 288 < 16 := by omega
    have eq : k - 288 + 288 = k := by omega
    simpa only [eq] using majorityNineBlock18 (k - 288) small
  by_cases h19 : k < 320
  · have small : k - 304 < 16 := by omega
    have eq : k - 304 + 304 = k := by omega
    simpa only [eq] using majorityNineBlock19 (k - 304) small
  by_cases h20 : k < 336
  · have small : k - 320 < 16 := by omega
    have eq : k - 320 + 320 = k := by omega
    simpa only [eq] using majorityNineBlock20 (k - 320) small
  by_cases h21 : k < 352
  · have small : k - 336 < 16 := by omega
    have eq : k - 336 + 336 = k := by omega
    simpa only [eq] using majorityNineBlock21 (k - 336) small
  by_cases h22 : k < 368
  · have small : k - 352 < 16 := by omega
    have eq : k - 352 + 352 = k := by omega
    simpa only [eq] using majorityNineBlock22 (k - 352) small
  by_cases h23 : k < 384
  · have small : k - 368 < 16 := by omega
    have eq : k - 368 + 368 = k := by omega
    simpa only [eq] using majorityNineBlock23 (k - 368) small
  by_cases h24 : k < 400
  · have small : k - 384 < 16 := by omega
    have eq : k - 384 + 384 = k := by omega
    simpa only [eq] using majorityNineBlock24 (k - 384) small
  by_cases h25 : k < 416
  · have small : k - 400 < 16 := by omega
    have eq : k - 400 + 400 = k := by omega
    simpa only [eq] using majorityNineBlock25 (k - 400) small
  by_cases h26 : k < 432
  · have small : k - 416 < 16 := by omega
    have eq : k - 416 + 416 = k := by omega
    simpa only [eq] using majorityNineBlock26 (k - 416) small
  by_cases h27 : k < 448
  · have small : k - 432 < 16 := by omega
    have eq : k - 432 + 432 = k := by omega
    simpa only [eq] using majorityNineBlock27 (k - 432) small
  by_cases h28 : k < 464
  · have small : k - 448 < 16 := by omega
    have eq : k - 448 + 448 = k := by omega
    simpa only [eq] using majorityNineBlock28 (k - 448) small
  by_cases h29 : k < 480
  · have small : k - 464 < 16 := by omega
    have eq : k - 464 + 464 = k := by omega
    simpa only [eq] using majorityNineBlock29 (k - 464) small
  by_cases h30 : k < 496
  · have small : k - 480 < 16 := by omega
    have eq : k - 480 + 480 = k := by omega
    simpa only [eq] using majorityNineBlock30 (k - 480) small
  have small : k - 496 < 16 := by omega
  have eq : k - 496 + 496 = k := by omega
  simpa only [eq] using majorityNineBlock31 (k - 496) small
