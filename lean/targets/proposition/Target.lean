import Mathlib

def wishpool_target_prop : Prop :=
  ∃ d : ℕ,
    let totalDominates (S : Finset (Fin d → Bool)) : Prop :=
      ∀ v : Fin d → Bool,
        ∃ w ∈ S, ((Finset.univ : Finset (Fin d)).filter fun i => v i ≠ w i).card = 1
    let minimalTotalDominates (S : Finset (Fin d → Bool)) : Prop :=
      totalDominates S ∧ ∀ T ⊆ S, totalDominates T → T = S
    1 ≤ d ∧
      ∀ S T, minimalTotalDominates S → minimalTotalDominates T → S.card = T.card
