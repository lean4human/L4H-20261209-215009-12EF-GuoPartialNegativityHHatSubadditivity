import Mathlib

open Matrix
open scoped ComplexOrder BigOperators

/-- A density matrix is positive semidefinite and has trace one. -/
def GuoPartialNegativity.IsDensity {n : Type*} [Fintype n] (ρ : Matrix n n ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Trace out the second factor. -/
noncomputable def GuoPartialNegativity.traceRight {A B : Type*} [Fintype B]
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun i j => ∑ b, ρ (i, b) (j, b)

/-- Trace out the first factor. -/
noncomputable def GuoPartialNegativity.traceLeft {A B : Type*} [Fintype A]
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun i j => ∑ a, ρ (a, i) (a, j)

/-- Square root of the product of the two largest eigenvalues, counted with
multiplicity. In dimension one the missing second eigenvalue is zero. -/
noncomputable def GuoPartialNegativity.hHat {n : Type*} [Fintype n] [DecidableEq n]
    (ρ : Matrix n n ℂ) (hρ : ρ.IsHermitian) : ℝ :=
  if h : 2 ≤ Fintype.card n then
    Real.sqrt (hρ.eigenvalues₀ ⟨0, by omega⟩ * hρ.eigenvalues₀ ⟨1, by omega⟩)
  else 0

/-- Guo, arXiv:2301.00334v3, equation (24). -/
def wishpool_target_prop : Prop :=
  ∀ (dA dB : ℕ) (ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ)
      (hρ : GuoPartialNegativity.IsDensity ρ),
    GuoPartialNegativity.hHat ρ hρ.1.1 ≤
      GuoPartialNegativity.hHat (GuoPartialNegativity.traceRight ρ) (by
        apply Matrix.IsHermitian.ext
        intro i j
        simp only [GuoPartialNegativity.traceRight, star_sum]
        exact Finset.sum_congr rfl fun b _ => hρ.1.1.apply (i, b) (j, b)) +
      GuoPartialNegativity.hHat (GuoPartialNegativity.traceLeft ρ) (by
        apply Matrix.IsHermitian.ext
        intro i j
        simp only [GuoPartialNegativity.traceLeft, star_sum]
        exact Finset.sum_congr rfl fun a _ => hρ.1.1.apply (a, i) (a, j))
