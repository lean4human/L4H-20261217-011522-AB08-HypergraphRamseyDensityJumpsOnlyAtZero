import Mathlib

/-
The threshold representation is adapted from Formal Conjectures, Erdős Problem 161,
and FormalConjecturesForMathlib/Combinatorics/Hypergraph/Extremal.lean at
9bc65daced6ad17f08f3fada894af359ce75c38b.
Copyright 2026 The Formal Conjectures Authors.
Licensed under the Apache License, Version 2.0.
https://www.apache.org/licenses/LICENSE-2.0
-/

open Filter Asymptotics

open scoped Classical in
/-- The least size from which a two-coloring satisfies the strict density bound in every
vertex subset. At zero density the condition requires both colors to occur. -/
noncomputable def erdos161Threshold (n t : ℕ) (α : ℝ) : ℕ :=
  sInf {m : ℕ | ∃ color : Finset (Fin n) → Bool,
    ∀ X : Finset (Fin n), m ≤ X.card → ∀ b : Bool,
      α * (X.card.choose t : ℝ) <
        (((X.powersetCard t).filter (fun edge => color edge = b)).card : ℝ)}

/-- For each uniformity at least three, all positive densities have the logarithmic power
order, and the zero-density threshold belongs to a different asymptotic order. -/
def wishpool_target_prop : Prop :=
  ∀ t : ℕ, 3 ≤ t →
    let scale : ℕ → ℝ := fun n => (Real.log (n : ℝ)) ^ (1 / ((t : ℝ) - 1))
    (∀ α : ℝ, 0 < α → α < 1 / 2 →
      (fun n : ℕ => (erdos161Threshold n t α : ℝ)) =Θ[atTop] scale) ∧
    ¬ ((fun n : ℕ => (erdos161Threshold n t 0 : ℝ)) =Θ[atTop] scale)
