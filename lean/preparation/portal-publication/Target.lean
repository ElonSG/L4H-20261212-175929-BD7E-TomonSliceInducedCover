import Mathlib

def TomonPermutationCover {n : ℕ} (π : Fin n → ℕ) (i j : Fin n) : Prop :=
  i < j ∧ π i < π j ∧ ∀ a, i < a → a < j → ¬ (π i < π a ∧ π a < π j)

def TomonPermutationAdjacent {n : ℕ} (π : Fin n → ℕ) (i j : Fin n) : Prop :=
  TomonPermutationCover π i j ∨ TomonPermutationCover π j i

/-- The first class has smaller values. Both classes are ranked in descending order. -/
def TomonNoiseRank {m : ℕ} (label : Fin m → Bool) (i : Fin m) : ℕ :=
  ((Finset.univ : Finset (Fin m)).filter fun a =>
    (label a = false ∧ label i = true) ∨ (label a = label i ∧ i < a)).card

abbrev TomonSample (m k : ℕ) := Fin k → Fin (m ^ k / m) → Fin m → Bool

/-- One uniform rank assignment per slice at each level.
In a valid slice its rank is below the slice size. -/
def TomonSlicePermutation (m k : ℕ) (seed : TomonSample m k) :
    ℕ → Fin (m ^ k) → ℕ
  | 0, _ => 0
  | level + 1, point => Id.run do
      let previous := TomonSlicePermutation m k seed level
      let block := point.val / m ^ (level + 1)
      let tag := previous point
      let slice := block * m ^ level + tag
      let index := ((Finset.univ : Finset (Fin (m ^ k))).filter fun x =>
        x < point ∧ x.val / m ^ (level + 1) = block ∧ previous x = tag).card
      if hLevel : level < k then
        if hSlice : slice < m ^ k / m then
          if hIndex : index < m then
            return m * tag + TomonNoiseRank (seed ⟨level, hLevel⟩ ⟨slice, hSlice⟩) ⟨index, hIndex⟩
          else return 0
        else return 0
      else return 0

def TomonSliceCover {n : ℕ} (rank : Fin n → ℕ) (inSlice : Fin n → Prop)
    (i j : Fin n) : Prop :=
  i < j ∧ rank i < rank j ∧
    ∀ a, inSlice a → i < a → a < j → ¬ (rank i < rank a ∧ rank a < rank j)

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 0 < k → Even k →
    let m := 2 ^ (k / 2)
    ∀ (seed : TomonSample m k) (j : ℕ), 1 ≤ j → j ≤ k →
      ∀ (block tag : ℕ), block < m ^ (k - j) → tag < m ^ (j - 1) →
        let inSlice := fun point : Fin (m ^ k) =>
          point.val / m ^ j = block ∧ TomonSlicePermutation m k seed (j - 1) point = tag
        let localRank := TomonSlicePermutation m k seed j
        let finalRank := TomonSlicePermutation m k seed k
        ∀ i l, inSlice i → inSlice l →
          (TomonPermutationAdjacent finalRank i l ↔
            TomonSliceCover localRank inSlice i l ∨ TomonSliceCover localRank inSlice l i)
