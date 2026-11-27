import Erdos50FC
open scoped Nat
open Erdos50 Erdos50.AtE Erdos50.Cont Erdos50.Sing Filter Topology MeasureTheory
-- Each `example` before the "true restatements" marker is a near miss of a proved R4b statement and must be
-- REJECTED (one error each). The examples after the marker are true restatements and must be ACCEPTED.
example (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f) : IsPurelySingularOn f (Set.Icc 0 2) := erdos_50_singular f hf
example (f : ℝ → ℝ) : IsPurelySingularOn f (Set.Icc 0 1) := erdos_50_singular f
example (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f) : ∀ x ∈ Set.Icc (0 : ℝ) 1, derivWithin f (Set.Icc 0 1) x = 0 := ae_derivWithin_eq_zero f hf
example : ∀ᵉ (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f), ¬∃ x ∈ Set.Icc (0 : ℝ) 1, ∃ y > 0, HasDerivWithinAt f y (Set.Icc 0 1) x := fun f hf => erdos_50_singular f hf
example (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f) : ∀ᵐ x ∂(volume.restrict (Set.Icc (0 : ℝ) 1)), derivWithin f (Set.Icc 0 1) x = 1 := ae_derivWithin_eq_zero f hf
example {f : ℝ → ℝ} (hmono : MonotoneOn f (Set.Icc 0 1)) : ∀ᵐ x ∂(volume.restrict (Set.Icc (0 : ℝ) 1)), derivWithin f (Set.Icc 0 1) x = 0 := ae_zero_of_covers hmono (c := 0) le_rfl
example {N : ℕ} (hN : 2 ≤ N) (hS : ∀ c : ℝ, ∃ v, (S c).HasDensity v) {η : ℝ} (hη : 0 < η) : G N (1 - η) ≤ 1 / (N * η) := G_tail hN hS hη
example {y : ℕ} (hy : 1000 ≤ y) : (3 / 4) * (1 / rho y) ≤ ∑ T ∈ (primesTo y).powerset.filter (fun T => L T ≤ 4 * Real.log y), 1 / w T := good_mass hy
example (P : Finset ℕ) : ∑ T ∈ P.powerset, 1 / w T = 1 / Q P := sum_inv_w P
example (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f) : MonotoneOn f (Set.Icc 0 2) := monotoneOn_f f hf

-- true restatements (accepted)

example (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f) : IsPurelySingularOn f (Set.Icc 0 1) := erdos_50_singular f hf
example (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f) :
    ∀ᵐ x ∂(volume.restrict (Set.Icc (0 : ℝ) 1)), derivWithin f (Set.Icc 0 1) x = 0 := ae_derivWithin_eq_zero f hf
example {N : ℕ} (hN : 2 ≤ N) (hS : ∀ c : ℝ, ∃ v, (S c).HasDensity v) {η : ℝ} (hη : 0 < η) :
    G N (1 - η) ≤ 2 / (N * η) := G_tail hN hS hη
example {y : ℕ} (hy : 1000 ≤ y) : (1 / 2) * (1 / rho y) ≤
    ∑ T ∈ (primesTo y).powerset.filter (fun T => L T ≤ 4 * Real.log y), 1 / w T := good_mass hy
example (P : Finset ℕ) (hP : ∀ p ∈ P, p.Prime) : ∑ T ∈ P.powerset, 1 / w T = 1 / Q P := sum_inv_w P hP
