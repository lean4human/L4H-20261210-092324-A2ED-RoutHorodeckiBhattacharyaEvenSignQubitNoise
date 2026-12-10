import Mathlib

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder Kronecker

private abbrev RHBQubit := Matrix (Fin 2) (Fin 2) ℂ
private abbrev RHBPair := Fin 2 × Fin 2
private abbrev RHBDensity :=
  {ρ : CStarMatrix RHBPair RHBPair ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- A finite mixture of qubit PVMs with a stochastic readout for each branch. -/
private def RHBProjectiveSimulable (A : Fin 4 → RHBQubit) : Prop :=
  ∃ (r n : ℕ) (w : Fin r → ℝ) (P : Fin r → Fin n → RHBQubit)
    (p : Fin r → Fin n → Fin 4 → ℝ),
    (∀ j, 0 ≤ w j) ∧ (∑ j, w j = 1) ∧
    (∀ j i, (P j i).IsHermitian ∧ P j i * P j i = P j i) ∧
    (∀ j, ∑ i, P j i = 1) ∧ (∀ j i s, 0 ≤ p j i s) ∧
    (∀ j i, ∑ s, p j i s = 1) ∧
    ∀ s, A s = ∑ j, ∑ i, (w j * p j i s : ℝ) • P j i

private noncomputable def RHBJoint (ρ : RHBDensity) (A C : RHBQubit) : ℝ :=
  (Matrix.trace (CStarMatrix.ofMatrix.symm ρ.val * (A ⊗ₖ C))).re

/-- Two independently chosen local mixtures acting on one shared density state. -/
private def RHBRealizable (P : Fin 4 → Fin 4 → ℝ) : Prop :=
  ∃ (ρ : RHBDensity) (A C : Fin 4 → RHBQubit),
    RHBProjectiveSimulable A ∧ RHBProjectiveSimulable C ∧
      ∀ s t, RHBJoint ρ (A s) (C t) = P s t

/-- Appendix A.3, Eq. (A30), in its given row order. -/
private def RHBSigns : Fin 4 → Fin 3 → ℝ :=
  ![![1, 1, 1], ![1, -1, -1], ![-1, 1, -1], ![-1, -1, 1]]

private noncomputable def RHBLaw (a : Fin 3 → ℝ) (v : ℝ) (s t : Fin 4) : ℝ :=
  (1 - v * ∑ i, a i ^ 2 * RHBSigns s i * RHBSigns t i) / 16

/-- The exact singlet visibility in both regimes for the even-sign family. -/
def wishpool_target_prop : Prop :=
  ∀ (a : Fin 3 → ℝ), (∀ i, 0 < a i) → (∑ i, a i ^ 2 = 1) →
    ∀ (v : ℝ), 0 ≤ v → v ≤ 1 →
      ((∀ j, 2 * a j ≤ ∑ i, a i) →
        (RHBRealizable (RHBLaw a v) ↔ v ≤ 2 / (∑ i, a i) ^ 2)) ∧
      (∀ k, (∑ i, a i ≤ 2 * a k) →
        (RHBRealizable (RHBLaw a v) ↔
          v ≤ 1 / (a k ^ 2 + (∑ i, a i - a k) ^ 2)))
