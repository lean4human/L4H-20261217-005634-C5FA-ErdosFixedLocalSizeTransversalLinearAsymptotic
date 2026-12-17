import Mathlib

/-- The least uniform bound on the size of a transversal under the local condition. -/
noncomputable def erdos644TransversalBound (k r : ℕ) : ℕ :=
  sInf { b : ℕ |
    ∀ (m n : ℕ) (A : Fin n → Finset (Fin m)),
      (∀ i, (A i).card = k) →
      (∀ I : Finset (Fin n), I.card = min r n →
        ∃ T : Finset (Fin m), T.card ≤ 2 ∧
          ∀ i ∈ I, ∃ x ∈ T, x ∈ A i) →
      ∃ T : Finset (Fin m), T.card ≤ b ∧
        ∀ i, ∃ x ∈ T, x ∈ A i }

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 3 ≤ r → ∃ c : ℝ, 0 < c ∧
    Asymptotics.IsEquivalent Filter.atTop
      (fun k : ℕ => (erdos644TransversalBound k r : ℝ))
      (fun k : ℕ => c * (k : ℝ))
