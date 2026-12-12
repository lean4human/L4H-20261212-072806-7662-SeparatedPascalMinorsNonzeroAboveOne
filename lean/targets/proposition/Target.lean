import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) (alpha beta : Fin k → ℕ) (r : ℝ),
    0 < k →
    1 < r →
    (∀ i j : Fin k, i < j → alpha i < alpha j) →
    (∀ i j : Fin k, i < j → beta i < beta j) →
    (∀ i : Fin k, alpha i ≤ n) →
    (∀ j : Fin k, beta j ≤ n) →
    (∀ i j : Fin k, beta j < alpha i) →
    Matrix.det (Matrix.of fun i j : Fin k =>
      Real.rpow (Nat.choose (alpha i) (beta j) : ℝ) r) ≠ 0
