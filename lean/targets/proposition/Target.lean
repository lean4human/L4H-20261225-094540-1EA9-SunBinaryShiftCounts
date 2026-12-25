import Mathlib.Init

def sunPair (n : Nat) (t : Nat × Nat × Nat × Nat) : Prop :=
  let (x, y, z, w) := t
  (w = 0 ∨ w = 1) ∧ 60 * n = 60 * (x ^ 4 + y ^ 2) + z ^ 2 + 11 * 16 ^ w

def sunExact (n v : Nat) : Prop :=
  ∃ ts : List (Nat × Nat × Nat × Nat), ts.Nodup ∧ ts.length = v ∧
    ∀ t : Nat × Nat × Nat × Nat, t ∈ ts ↔ sunPair n t

def wishpool_target_prop : Prop :=
  let data : List Nat :=
    [1,2,3,5,6,4,3,3,3,4,3,4,5,3,2,2,4,4,5,9,9,3,3,4,6,5,5,9,7,4,4,6,5,2,
     4,8,7,3,5,7,7,4,4,4,4,4,6,9,4,3,3,9,9,4,4,5,7,2,4,4,4,2,7,7,4,3,5,12,
     7,3,1,6,6,4,5,8,3,1,4,5,6,3,8,14,13,6,5,5,6,6,9,8,6,3,4,8,6,6,5,12]
  ∀ i : Fin data.length, sunExact (i.val + 1) (data.get i)
