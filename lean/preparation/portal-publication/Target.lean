import Mathlib

/-- The least host order forcing a triangle or an independent set of size k. -/
noncomputable def E544RamseyNumber (k : ℕ) : ℕ :=
  sInf {n : ℕ | ∀ G : SimpleGraph (Fin n),
    (SimpleGraph.completeGraph (Fin 3)).IsContained G ∨
      (SimpleGraph.completeGraph (Fin k)).IsContained Gᶜ}

def wishpool_target_prop : Prop :=
  Asymptotics.IsLittleO Filter.atTop
    (fun k : ℕ => (E544RamseyNumber (k + 1) : ℝ) - (E544RamseyNumber k : ℝ))
    (fun k : ℕ => (k : ℝ))
