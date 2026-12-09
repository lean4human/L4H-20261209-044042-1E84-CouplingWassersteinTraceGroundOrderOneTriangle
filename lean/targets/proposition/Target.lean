import Mathlib

open scoped BigOperators ComplexOrder

/-- Unit-vector representatives of pure states. -/
def CouplingWassersteinTrace.UnitVector (n : ℕ) :=
  {v : Fin n → ℂ // ∑ i, Complex.normSq (v i) = 1}

/-- The density matrix of a pure state, invariant under global phase. -/
noncomputable def CouplingWassersteinTrace.projector {n : ℕ}
    (u : CouplingWassersteinTrace.UnitVector n) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.vecMulVec u.val (star u.val)

/-- Half the trace norm of the difference of the two pure-state projectors. -/
noncomputable def CouplingWassersteinTrace.ground {n : ℕ}
    (u v : CouplingWassersteinTrace.UnitVector n) : ℝ :=
  Real.sqrt (1 - Complex.normSq (∑ i, star (u.val i) * v.val i))

/-- All finite or countably infinite plans, with zero weights allowed for padding. -/
structure CouplingWassersteinTrace.Plan {n : ℕ} (ρ σ : Matrix (Fin n) (Fin n) ℂ) where
  weight : ℕ → ℝ
  nonneg : ∀ j, 0 ≤ weight j
  source : ℕ → CouplingWassersteinTrace.UnitVector n
  target : ℕ → CouplingWassersteinTrace.UnitVector n
  left : HasSum (fun j => (weight j : ℂ) • CouplingWassersteinTrace.projector (source j)) ρ
  right : HasSum (fun j => (weight j : ℂ) • CouplingWassersteinTrace.projector (target j)) σ
  mass : HasSum weight 1

noncomputable def CouplingWassersteinTrace.cost {n : ℕ}
    {ρ σ : Matrix (Fin n) (Fin n) ℂ} (Q : CouplingWassersteinTrace.Plan ρ σ) : ℝ :=
  ∑' j, Q.weight j * CouplingWassersteinTrace.ground (Q.source j) (Q.target j)

noncomputable def CouplingWassersteinTrace.wasserstein {n : ℕ}
    (ρ σ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  sInf {c | ∃ Q : CouplingWassersteinTrace.Plan ρ σ, CouplingWassersteinTrace.cost Q = c}

def CouplingWassersteinTrace.IsDensity {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- The triangle inequality in the order-one, pure-state trace-distance instance
of Beatty and Stilck França's general question. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (ρ τ σ : Matrix (Fin n) (Fin n) ℂ),
    CouplingWassersteinTrace.IsDensity ρ →
    CouplingWassersteinTrace.IsDensity τ →
    CouplingWassersteinTrace.IsDensity σ →
    CouplingWassersteinTrace.wasserstein ρ σ ≤
      CouplingWassersteinTrace.wasserstein ρ τ + CouplingWassersteinTrace.wasserstein τ σ
