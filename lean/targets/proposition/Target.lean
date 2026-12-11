import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d r : ℕ, 1 ≤ d → 1 ≤ r → (1 < r ∨ 1 < d) →
    ∃ (q c C : ℝ) (L : ℕ),
      0 < q ∧ q < 1 ∧ 0 < c ∧ 0 < C ∧ 2 * r + 1 ≤ L ∧
        ∀ side : Fin d → ℕ, (∀ i, L ≤ side i) →
          let Vertex : Type := (i : Fin d) → Fin (side i)
          let adjacent : Vertex → Vertex → Prop := fun v w =>
            v ≠ w ∧ ∀ i : Fin d,
              let gap := max (v i).val (w i).val - min (v i).val (w i).val
              min gap (side i - gap) ≤ r
          let degree : ℕ := (2 * r + 1) ^ d - 1
          let Neighbor : Vertex → Type := fun v => {w : Vertex // adjacent v w}
          let Profile : Type := (v : Vertex) → (Neighbor v ≃ Fin degree)
          let prefers : Profile → (Vertex → Vertex) → Vertex → Vertex → Prop :=
            fun ranking partner v w =>
              ∃ hw : adjacent v w,
                partner v = v ∨
                  ∃ hp : adjacent v (partner v),
                    (ranking v ⟨w, hw⟩).val < (ranking v ⟨partner v, hp⟩).val
          let solvable : Profile → Prop := fun ranking =>
            ∃ partner : Vertex → Vertex,
              Function.Involutive partner ∧
                (∀ v, partner v = v ∨ adjacent v (partner v)) ∧
                (∀ v w, partner v ≠ w →
                  ¬ (prefers ranking partner v w ∧ prefers ranking partner w v))
          let n : ℕ := Finset.prod (Finset.univ : Finset (Fin d)) side
          let p : ℝ := (Nat.card {ranking : Profile // solvable ranking} : ℝ) /
            (Nat.factorial degree : ℝ) ^ n
          c * q ^ n ≤ p ∧ p ≤ C * q ^ n
