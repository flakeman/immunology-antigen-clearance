import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

namespace Immunology

/-- Discrete antigen–antibody clearance parameters over `ℝ`. -/
structure ImmuneParams where
  g : ℝ          -- antigen growth rate ≥ 0
  k : ℝ          -- antibody clearance rate > 0
  hg : 0 ≤ g
  hk : 0 < k

/-- One-step antigen update: `A' = A + g * A - k * B * A`. -/
def nextAntigen (p : ImmuneParams) (A B : ℝ) : ℝ :=
  A + p.g * A - p.k * B * A

/-- Clearance threshold antibody level `B* = g / k`. -/
noncomputable def clearanceThreshold (p : ImmuneParams) : ℝ := p.g / p.k

/-- End-to-end immune clearance theorem:
if antigen load `A > 0` and antibody level exceeds threshold `B > g / k`,
then the antigen load strictly decreases (`nextAntigen < A`). -/
theorem immune_clearance_e2e (p : ImmuneParams) (A B : ℝ)
    (hA : 0 < A) (hB : clearanceThreshold p < B) :
    nextAntigen p A B < A := by
  have hgk : p.g < p.k * B := by
    dsimp only [clearanceThreshold] at hB
    rw [div_lt_iff₀ p.hk] at hB
    linarith
  have hmul : p.g * A < p.k * B * A := mul_lt_mul_of_pos_right hgk hA
  dsimp only [nextAntigen]
  linarith

#print axioms immune_clearance_e2e

end Immunology
