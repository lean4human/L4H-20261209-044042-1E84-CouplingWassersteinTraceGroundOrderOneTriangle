-- trureturing-ref: 150fa8326d7ceb83d193426db10090878718f520
import Target
import D5.S3.Quantum.QuantumChannels.CouplingWassersteinTriangleRefutation

open D5.S3.Quantum.QuantumChannels

private def toUpstreamPlan {n : ℕ} {ρ σ : Matrix (Fin n) (Fin n) ℂ}
    (Q : CouplingWassersteinTrace.Plan ρ σ) :
    CouplingWassersteinTriangleRefutation.Plan ρ σ :=
  ⟨Q.weight, Q.nonneg, Q.source, Q.target, Q.left, Q.right, Q.mass⟩

private def fromUpstreamPlan {n : ℕ} {ρ σ : Matrix (Fin n) (Fin n) ℂ}
    (Q : CouplingWassersteinTriangleRefutation.Plan ρ σ) :
    CouplingWassersteinTrace.Plan ρ σ :=
  ⟨Q.weight, Q.nonneg, Q.source, Q.target, Q.left, Q.right, Q.mass⟩

private theorem wasserstein_eq {n : ℕ} (ρ σ : Matrix (Fin n) (Fin n) ℂ) :
    CouplingWassersteinTrace.wasserstein ρ σ =
      CouplingWassersteinTriangleRefutation.wasserstein ρ σ := by
  unfold CouplingWassersteinTrace.wasserstein CouplingWassersteinTriangleRefutation.wasserstein
  congr 1
  ext c
  constructor
  · rintro ⟨Q, hQ⟩
    exact ⟨toUpstreamPlan Q, hQ⟩
  · rintro ⟨Q, hQ⟩
    exact ⟨fromUpstreamPlan Q, hQ⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro triangle
  apply CouplingWassersteinTriangleRefutation.result
  intro n ρ τ σ hρ hτ hσ
  simpa only [wasserstein_eq] using triangle n ρ τ σ hρ hτ hσ
