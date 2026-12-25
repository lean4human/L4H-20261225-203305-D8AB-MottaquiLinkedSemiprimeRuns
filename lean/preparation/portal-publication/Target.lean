import Mathlib.Data.Nat.Prime.Basic
import Mathlib.SetTheory.Cardinal.Finite

def mkSemiprime (n : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ n = p * q

def mkRun (r : ℕ) : Prop :=
  mkSemiprime (r ^ 2) ∧ mkSemiprime (r ^ 2 + 1) ∧ mkSemiprime (r ^ 2 + 2)

def mkLink (r : ℕ) : Prop :=
  r.Prime ∧ mkRun r ∧ ∃ s : ℕ, 3 * s = r ^ 2 + 2 ∧ mkRun s

def wishpool_target_prop : Prop :=
  ∀ B : ℕ, ∃ r : ℕ, B < r ∧ mkLink r
