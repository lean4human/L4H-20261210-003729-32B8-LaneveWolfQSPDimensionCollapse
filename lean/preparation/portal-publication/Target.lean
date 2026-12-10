import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Operator.LinearIsometry
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Eigenspace.Matrix

open MvPolynomial Matrix
open scoped BigOperators

/-- Analytic polynomial states of unit Euclidean norm on the two-variable torus. -/
def LaneveWolfQSP.PolyState := {g : Fin 3 → MvPolynomial (Fin 2) ℂ //
  ∀ a b : ℂ, ‖a‖ = 1 → ‖b‖ = 1 →
    ∑ i, ‖eval ![a, b] (g i)‖ ^ 2 = 1}

/-- Dimension of the complex span of the coefficient vectors. -/
noncomputable def LaneveWolfQSP.effDim (g : Fin 3 → MvPolynomial (Fin 2) ℂ) : ℕ :=
  Module.finrank ℂ (Submodule.span ℂ (Set.range fun s => fun i => (g i).coeff s))

noncomputable def LaneveWolfQSP.signalStep (g : Fin 3 → MvPolynomial (Fin 2) ℂ) :
    Fin 3 → MvPolynomial (Fin 2) ℂ := ![g 0, X 0 * g 1, X 1 * g 2]

/-- State after the first j signal and processing pairs. -/
noncomputable def LaneveWolfQSP.stage {m : ℕ}
    (A : Fin m → specialUnitaryGroup (Fin 3) ℂ)
    (g : Fin 3 → MvPolynomial (Fin 2) ℂ) : ℕ → Fin 3 → MvPolynomial (Fin 2) ℂ :=
  Nat.rec (motive := fun _ => Fin 3 → MvPolynomial (Fin 2) ℂ) g
    (fun j previous => if hj : j < m then
      fun i => ∑ l, C ((A ⟨j, hj⟩).val i l) * LaneveWolfQSP.signalStep previous l
    else previous)

noncomputable def LaneveWolfQSP.transferPrefix {m : ℕ}
    (A : Fin m → specialUnitaryGroup (Fin 3) ℂ)
    (a b : ℂ) : ℕ → Matrix (Fin 3) (Fin 3) ℂ :=
  Nat.rec (motive := fun _ => Matrix (Fin 3) (Fin 3) ℂ) 1
    (fun j previous => if hj : j < m then
      (A ⟨j, hj⟩).val * diagonal ![1, a, b] * previous
    else previous)

/-- The evaluated operator product, with the first step acting first. -/
noncomputable def LaneveWolfQSP.transfer {m : ℕ}
    (A : Fin m → specialUnitaryGroup (Fin 3) ℂ)
    (a b : ℂ) : Matrix (Fin 3) (Fin 3) ℂ := LaneveWolfQSP.transferPrefix A a b m

/-- U has a matrix in SU(d) in orthonormal coordinates on the two subspaces. -/
def LaneveWolfQSP.HasSpecialUnitaryCoordinates
    {H H' : Submodule ℂ (EuclideanSpace ℂ (Fin 3))} (U : H ≃ₗᵢ[ℂ] H') : Prop :=
  let d := Module.finrank ℂ H
  ∃ (e : EuclideanSpace ℂ (Fin d) ≃ₗᵢ[ℂ] H)
    (e' : EuclideanSpace ℂ (Fin d) ≃ₗᵢ[ℂ] H')
    (M : specialUnitaryGroup (Fin d) ℂ),
    ∀ y : EuclideanSpace ℂ (Fin d), U (e y) = e' (Matrix.toEuclideanLin M.val y)

/-- Laneve and Wolf's Conjecture 8 on Protocol C. -/
def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (A : Fin m → specialUnitaryGroup (Fin 3) ℂ) (g : LaneveWolfQSP.PolyState),
    LaneveWolfQSP.effDim g.val ≤ 2 →
    LaneveWolfQSP.effDim (LaneveWolfQSP.stage A g.val m) ≤ 2 →
    (∀ j, 0 < j → j < m → 2 < LaneveWolfQSP.effDim (LaneveWolfQSP.stage A g.val j)) →
    ∃ (H H' : Submodule ℂ (EuclideanSpace ℂ (Fin 3))) (U : H ≃ₗᵢ[ℂ] H') (k h : ℕ),
      2 ≤ Module.finrank ℂ H ∧
      LaneveWolfQSP.HasSpecialUnitaryCoordinates U ∧
      ∀ a b : ℂ, ‖a‖ = 1 → ‖b‖ = 1 → ∀ x : H,
        Matrix.toEuclideanLin (LaneveWolfQSP.transfer A a b) (x : EuclideanSpace ℂ (Fin 3)) =
          (a ^ k * b ^ h) • (U x : EuclideanSpace ℂ (Fin 3))
