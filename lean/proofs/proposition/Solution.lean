import Target
import Mathlib.Data.List.Nodup
import Mathlib.Data.List.ProdSigma
import Mathlib.Data.Nat.Basic

abbrev SunBinaryCounts.Pair := Nat × Nat
abbrev SunBinaryCounts.Quad := Nat × Nat × Nat × Nat

def SunBinaryCounts.leftScore (p : SunBinaryCounts.Pair) : Nat :=
  p.1 ^ 4 + p.2 ^ 2

def SunBinaryCounts.rightScore (p : SunBinaryCounts.Pair) : Nat :=
  p.1 ^ 2 + 11 * 16 ^ p.2

def SunBinaryCounts.left : List SunBinaryCounts.Pair :=
  ((List.range 4) ×ˢ (List.range 11)).filter fun p =>
    decide (SunBinaryCounts.leftScore p ≤ 100)

def SunBinaryCounts.right : List SunBinaryCounts.Pair :=
  ((List.range 78) ×ˢ (List.range 2)).filter fun p =>
    decide (SunBinaryCounts.rightScore p ≤ 6000 ∧ SunBinaryCounts.rightScore p % 60 = 0)

def SunBinaryCounts.combine
    (p : SunBinaryCounts.Pair × SunBinaryCounts.Pair) : SunBinaryCounts.Quad :=
  (p.1.1, p.1.2, p.2.1, p.2.2)

theorem SunBinaryCounts.combine_injective : Function.Injective SunBinaryCounts.combine := by
  rintro ⟨⟨x, y⟩, ⟨z, w⟩⟩ ⟨⟨x', y'⟩, ⟨z', w'⟩⟩ h
  simp only [SunBinaryCounts.combine, Prod.mk.injEq] at h ⊢
  exact ⟨⟨h.1, h.2.1⟩, h.2.2⟩

def SunBinaryCounts.entries (n : Nat) : List SunBinaryCounts.Quad :=
  ((SunBinaryCounts.left ×ˢ SunBinaryCounts.right).filter fun p =>
    decide (60 * n =
      60 * SunBinaryCounts.leftScore p.1 + SunBinaryCounts.rightScore p.2)).map
    SunBinaryCounts.combine

theorem SunBinaryCounts.entries_nodup (n : Nat) : (SunBinaryCounts.entries n).Nodup := by
  apply List.Nodup.map SunBinaryCounts.combine_injective
  apply List.Nodup.filter
  exact List.Nodup.product
    (List.Nodup.filter _ (List.Nodup.product List.nodup_range List.nodup_range))
    (List.Nodup.filter _ (List.Nodup.product List.nodup_range List.nodup_range))

theorem SunBinaryCounts.mem_entries {n : Nat} (bounded : n ≤ 100)
    (t : SunBinaryCounts.Quad) : t ∈ SunBinaryCounts.entries n ↔ sunPair n t := by
  rcases t with ⟨x, y, z, w⟩
  constructor
  · intro h
    obtain ⟨p, hp, eq⟩ := List.mem_map.mp h
    have same : p = ((x,y),(z,w)) := SunBinaryCounts.combine_injective eq
    subst p
    have base := (List.mem_filter.mp hp).1
    have hr := (List.mem_product.mp base).2
    have hw := (List.mem_product.mp (List.mem_filter.mp hr).1).2
    have hwBound := List.mem_range.mp hw
    refine ⟨by omega, ?_⟩
    simpa only [SunBinaryCounts.leftScore, SunBinaryCounts.rightScore, Nat.add_assoc] using
      of_decide_eq_true (List.mem_filter.mp hp).2
  · rintro ⟨hw, h⟩
    change 60 * n = 60 * (x ^ 4 + y ^ 2) + z ^ 2 + 11 * 16 ^ w at h
    have leftBound : x ^ 4 + y ^ 2 ≤ 100 := by omega
    have rightBound : z ^ 2 + 11 * 16 ^ w ≤ 6000 := by omega
    have exactQuotient : (z ^ 2 + 11 * 16 ^ w) % 60 = 0 := by omega
    have hx : x < 4 := by
      by_contra! large
      have lower := Nat.pow_le_pow_left large 4
      omega
    have hy : y < 11 := by
      by_contra! large
      have lower := Nat.pow_le_pow_left large 2
      omega
    have hz : z < 78 := by
      by_contra! large
      have lower := Nat.pow_le_pow_left large 2
      omega
    refine List.mem_map.mpr ⟨((x,y),(z,w)), List.mem_filter.mpr ⟨?_, ?_⟩, rfl⟩
    · simp only [SunBinaryCounts.left, SunBinaryCounts.right, List.mem_product, List.mem_filter,
        List.mem_range, SunBinaryCounts.leftScore, SunBinaryCounts.rightScore]
      exact ⟨⟨⟨hx, hy⟩, decide_eq_true leftBound⟩,
        ⟨⟨hz, by omega⟩, decide_eq_true ⟨rightBound, exactQuotient⟩⟩⟩
    · apply decide_eq_true
      simpa only [SunBinaryCounts.leftScore, SunBinaryCounts.rightScore, Nat.add_assoc] using h

def SunBinaryCounts.counts : List Nat :=
  [1,2,3,5,6,4,3,3,3,4,3,4,5,3,2,2,4,4,5,9,9,3,3,4,6,5,5,9,7,4,4,6,5,2,
   4,8,7,3,5,7,7,4,4,4,4,4,6,9,4,3,3,9,9,4,4,5,7,2,4,4,4,2,7,7,4,3,5,12,
   7,3,1,6,6,4,5,8,3,1,4,5,6,3,8,14,13,6,5,5,6,6,9,8,6,3,4,8,6,6,5,12]

theorem SunBinaryCounts.entries_length :
    ∀ i : Fin SunBinaryCounts.counts.length,
      (SunBinaryCounts.entries (i.val + 1)).length = SunBinaryCounts.counts.get i := by
  decide +kernel

theorem wishpool_solution : wishpool_target_prop := by
  change ∀ i : Fin SunBinaryCounts.counts.length,
    sunExact (i.val + 1) (SunBinaryCounts.counts.get i)
  intro i
  have size : SunBinaryCounts.counts.length = 100 := by decide
  have bounded : i.val + 1 ≤ 100 := by have h := i.isLt; omega
  exact ⟨SunBinaryCounts.entries (i.val + 1), SunBinaryCounts.entries_nodup (i.val + 1),
    SunBinaryCounts.entries_length i, SunBinaryCounts.mem_entries bounded⟩
