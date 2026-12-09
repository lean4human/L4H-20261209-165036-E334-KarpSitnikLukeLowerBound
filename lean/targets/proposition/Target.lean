import Mathlib

open Polynomial
open scoped BigOperators

noncomputable def KarpSitnikLukeLowerBound.pochRatio
    {q : ℕ} (a b : Fin q → ℝ) (n : ℕ) : ℝ :=
  (∏ i, (ascPochhammer ℝ n).eval (a i)) /
    ∏ i, (ascPochhammer ℝ n).eval (b i)

noncomputable def KarpSitnikLukeLowerBound.hyperTerm
    {q : ℕ} (σ : ℝ) (a b : Fin q → ℝ) (z : ℝ) (n : ℕ) : ℝ :=
  (ascPochhammer ℝ n).eval σ * KarpSitnikLukeLowerBound.pochRatio a b n /
    (n.factorial : ℝ) * z ^ n

noncomputable def KarpSitnikLukeLowerBound.hyper
    {q : ℕ} (σ : ℝ) (a b : Fin q → ℝ) (z : ℝ) : ℝ :=
  ∑' n, KarpSitnikLukeLowerBound.hyperTerm σ a b z n

def wishpool_target_prop : Prop :=
  ∀ (q : ℕ) (a b : Fin q → ℝ) (σ x : ℝ),
    (∀ i, 0 < a i) → (∀ i, 0 < b i) → 0 < ∑ i, (b i - a i) →
    0 < σ → -1 < x → x < 1 → 0 < 1 + x * ∏ i, a i / b i →
    Summable (KarpSitnikLukeLowerBound.hyperTerm σ a b (-x)) →
    1 / (1 + x * ∏ i, a i / b i) ^ σ < KarpSitnikLukeLowerBound.hyper σ a b (-x)
