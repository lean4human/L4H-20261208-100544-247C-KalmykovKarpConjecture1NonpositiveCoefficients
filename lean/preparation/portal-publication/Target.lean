import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

open scoped BigOperators

/-- The Gamma product ratio in equation (10). -/
noncomputable def kkGammaRatio {p q : ℕ} (a : Fin p → ℝ) (b : Fin q → ℝ) (t : ℝ) : ℝ :=
  (∏ i, Real.Gamma (a i + t)) / (∏ j, Real.Gamma (b j + t))

/-- The finite Cauchy coefficient of degree m in equation (9). -/
noncomputable def kkTuranCoeff {p q : ℕ} (a : Fin p → ℝ) (b : Fin q → ℝ)
    (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (m + 1),
    (kkGammaRatio a b (μ + α + k) * kkGammaRatio a b (μ + β + ((m - k : ℕ) : ℝ)) -
      kkGammaRatio a b (μ + k) * kkGammaRatio a b (μ + α + β + ((m - k : ℕ) : ℝ))) /
      ((k.factorial : ℝ) * ((m - k).factorial : ℝ))

/-- The elementary symmetric function of the entries, retaining multiplicities. -/
noncomputable def kkEsymm {n : ℕ} (a : Fin n → ℝ) (k : ℕ) : ℝ :=
  ((Finset.univ : Finset (Fin n)).val.map a).esymm k

/-- The consecutive ratio inequalities in equation (12), for q ≤ p. -/
noncomputable def kkCond12 {p q : ℕ} (a : Fin p → ℝ) (b : Fin q → ℝ) : Prop :=
  ∀ j : ℕ, j < q →
    kkEsymm a (p - j) / kkEsymm b (q - j) ≤
      kkEsymm a (p - j - 1) / kkEsymm b (q - j - 1)

/-- Conjecture 1, the nonpositive coefficient conclusion of Theorem 3 under (12). -/
def wishpool_target_prop : Prop :=
  ∀ (p q : ℕ) (a : Fin p → ℝ) (b : Fin q → ℝ),
    q ≤ p → (∀ i, 0 < a i) → (∀ j, 0 < b j) → kkCond12 a b →
      ∀ μ α β : ℝ, 1 ≤ μ → 0 ≤ α → 0 ≤ β → α ≤ β + 1 →
        ∀ m : ℕ, kkTuranCoeff a b μ α β m ≤ 0
