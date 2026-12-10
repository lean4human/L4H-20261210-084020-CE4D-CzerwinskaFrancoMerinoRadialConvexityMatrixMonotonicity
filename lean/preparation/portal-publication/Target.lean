import Mathlib

open scoped MatrixOrder ComplexOrder

noncomputable def cfmVectorize (n : ℕ) :
    Matrix (Fin n) (Fin n) ℂ ≃ₗ[ℂ] EuclideanSpace ℂ (Fin n × Fin n) :=
  (LinearEquiv.curry ℂ ℂ (Fin n) (Fin n)).symm.trans
    (WithLp.linearEquiv 2 ℂ (Fin n × Fin n → ℂ)).symm

noncomputable def cfmFrobeniusNorm {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ‖cfmVectorize n A‖

noncomputable def cfmMatFun {n : ℕ} (f : ℝ → ℝ)
    (A : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  cfc f A

def cfmRadiallyConvexOrder (n : ℕ) (f : ℝ → ℝ) : Prop :=
  ∀ A C B : Matrix (Fin n) (Fin n) ℂ,
    A.PosDef → C.PosDef → B.PosDef → A ≤ C → C ≤ B →
    cfmFrobeniusNorm (cfmMatFun f C - cfmMatFun f A) ≤
        cfmFrobeniusNorm (cfmMatFun f B - cfmMatFun f A) ∧
      cfmFrobeniusNorm (cfmMatFun f B - cfmMatFun f C) ≤
        cfmFrobeniusNorm (cfmMatFun f B - cfmMatFun f A)

def cfmMatrixMonotoneDegree (n : ℕ) (f : ℝ → ℝ) : Prop :=
  (∀ A B : Matrix (Fin n) (Fin n) ℂ,
    A.PosDef → B.PosDef → A ≤ B → cfmMatFun f A ≤ cfmMatFun f B) ∨
  (∀ A B : Matrix (Fin n) (Fin n) ℂ,
    A.PosDef → B.PosDef → A ≤ B → cfmMatFun f B ≤ cfmMatFun f A)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ f : ℝ → ℝ,
    cfmRadiallyConvexOrder n f ↔ cfmMatrixMonotoneDegree n f
