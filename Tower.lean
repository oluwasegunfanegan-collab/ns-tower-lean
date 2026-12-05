/-
Copyright (c) 2026 Earthian. Released under the MIT license.

Tower.lean — THE TOWER-OF-EXPONENTIALS BOUND, DISCRETIZED.

A tiny, self-contained slice of a larger formal campaign: the
combinatorial core of the quantitative-blowup program for Navier–Stokes
(Tao 2019, "Quantitative bounds for critically bounded solutions to the
Navier-Stokes equations", arXiv:1908.04958; see also Tao 2007,
"A quantitative formulation of the global regularity problem for the
periodic Navier-Stokes equation").

THE STATEMENT: any natural-number quantity that at most SQUARES per
step satisfies X n ≤ (X 0)^(2^n) — a tower of exponentials of height n.
Blowup (X → ∞) requires infinitely many squarings: under at-most-squaring
growth there is NO finite-step blowup. The classic tower-of-twos
corollary (X 0 ≤ 2 ⇒ X n ≤ 2^(2^n)) follows immediately.

SCOPE (fail-closed honesty): this file is a DISCRETE COMBINATORIAL
lemma. It does NOT claim progress toward a solution of the Clay
millennium problem, and it says nothing about the continuous PDE by
itself. What it carries is kernel-checked with NO sorry, NO mathlib,
NO Std — pure Lean 4 core.

Axiom footprint: each theorem below reduces to [propext] only (the
#print axioms lines at the end of the file make this auditable on every
build).

Lean 4.33.1. Build: `lake build`.
-/

namespace NSTower

/-- One squaring step extends the tower by one level:
    (a^(2^n))² = a^(2^(n+1)). -/
theorem tower_step (a n : Nat) : (a ^ 2 ^ n) ^ 2 = a ^ 2 ^ n.succ := by
  rw [Nat.pow_two, ← Nat.pow_add, ← Nat.two_mul, Nat.mul_comm (2 : Nat) (2 ^ n),
    Nat.pow_succ]

/-- THE TOWER BOUND: at-most-squaring growth ⇒ a tower-of-exponentials
    upper bound at every horizon. -/
theorem tower_bound (X : Nat → Nat) (hg : ∀ k, X (k + 1) ≤ (X k) * (X k)) :
    ∀ n, X n ≤ (X 0) ^ (2 ^ n) := by
  intro n
  induction n with
  | zero =>
    show X 0 ≤ (X 0) ^ 2 ^ 0
    rw [Nat.pow_zero, Nat.pow_one]
    exact Nat.le_refl _
  | succ k ih =>
    have h2 : (X k) * (X k) ≤ ((X 0) ^ 2 ^ k) * ((X 0) ^ 2 ^ k) :=
      Nat.mul_le_mul ih ih
    calc X (k + 1) ≤ (X k) * (X k) := hg k
      _ ≤ ((X 0) ^ 2 ^ k) * ((X 0) ^ 2 ^ k) := h2
      _ = ((X 0) ^ 2 ^ k) ^ 2 := by rw [Nat.pow_two]
      _ = (X 0) ^ 2 ^ (k + 1) := tower_step (X 0) k

/-- The classic tower-of-twos corollary: X 0 ≤ 2 ⇒ X n ≤ 2^(2^n). -/
theorem tower_bound_two (X : Nat → Nat) (h0 : X 0 ≤ 2)
    (hg : ∀ k, X (k + 1) ≤ (X k) * (X k)) : ∀ n, X n ≤ 2 ^ 2 ^ n := by
  intro n
  have h := tower_bound X hg n
  have hle : (X 0) ^ 2 ^ n ≤ 2 ^ 2 ^ n := Nat.pow_le_pow_left h0 (2 ^ n)
  exact Nat.le_trans h hle

end NSTower

-- Axiom audit: every theorem above must show [propext] only.
#print axioms NSTower.tower_step
#print axioms NSTower.tower_bound
#print axioms NSTower.tower_bound_two