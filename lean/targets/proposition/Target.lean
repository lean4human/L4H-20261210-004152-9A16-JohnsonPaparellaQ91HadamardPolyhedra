import Mathlib.Analysis.Complex.Order
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

open scoped BigOperators ComplexOrder

def jp2025HalfSpace {n : ℕ} (a : Fin n → ℂ) (b : ℝ) : Set (Fin n → ℂ) :=
  {x | b ≤ (∑ i : Fin n, star (a i) * x i).re}

def jp2025IsPolyhedron {n : ℕ} (K : Set (Fin n → ℂ)) : Prop :=
  ∃ (m : ℕ) (_ : 0 < m) (a : Fin m → Fin n → ℂ) (b : Fin m → ℝ),
    (∀ k : Fin m, a k ≠ 0) ∧
      K = {x | ∀ k : Fin m, x ∈ jp2025HalfSpace (a k) (b k)}

def jp2025IsPolytope {n : ℕ} (K : Set (Fin n → ℂ)) : Prop :=
  jp2025IsPolyhedron K ∧ Bornology.IsBounded K

def jp2025IsPolyhedralCone {n : ℕ} (K : Set (Fin n → ℂ)) : Prop :=
  ∃ (m : ℕ) (_ : 0 < m) (a : Fin m → Fin n → ℂ),
    (∀ k : Fin m, a k ≠ 0) ∧
      K = {x | ∀ k : Fin m, x ∈ jp2025HalfSpace (a k) 0}

noncomputable def jp2025Spectracone {n : ℕ}
    (S : Matrix (Fin n) (Fin n) ℂ) : Set (Fin n → ℂ) :=
  {x | ∀ (i : Fin n) (j : Fin n),
    (0 : ℂ) ≤ (S * Matrix.diagonal x * S⁻¹) i j}

noncomputable def jp2025Spectratope {n : ℕ}
    (S : Matrix (Fin n) (Fin n) ℂ) : Set (Fin n → ℂ) :=
  {x | x ∈ jp2025Spectracone S ∧
    (S * Matrix.diagonal x * S⁻¹).mulVec (1 : Fin n → ℂ) = 1}

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ (K : Set (Fin n → ℂ)),
    ((jp2025IsPolyhedralCone K →
      (∀ (x : Fin n → ℂ) (y : Fin n → ℂ), x ∈ K → y ∈ K → x * y ∈ K) →
      ∃ (S : Matrix (Fin n) (Fin n) ℂ), S.det ≠ 0 ∧ K = jp2025Spectracone S) ∧
     (jp2025IsPolytope K →
      (∀ (x : Fin n → ℂ) (y : Fin n → ℂ), x ∈ K → y ∈ K → x * y ∈ K) →
      ∃ (S : Matrix (Fin n) (Fin n) ℂ), S.det ≠ 0 ∧ K = jp2025Spectratope S))
