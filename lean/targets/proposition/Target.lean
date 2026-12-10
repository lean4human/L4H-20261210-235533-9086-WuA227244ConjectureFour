import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, n % 55 ≠ 26 →
    Nat.Prime 59 ∧
    (59 : ℤ) ∣ (((2 : ℤ) ^ (2 ^ (168*n+43)) + 1) *
      2 ^ (2 ^ (2 ^ (168*n+43))) - 1) ∧
    ∀ q : ℕ, Nat.Prime q →
      (q : ℤ) ∣ (((2 : ℤ) ^ (2 ^ (168*n+43)) + 1) *
        2 ^ (2 ^ (2 ^ (168*n+43))) - 1) → 59 ≤ q
