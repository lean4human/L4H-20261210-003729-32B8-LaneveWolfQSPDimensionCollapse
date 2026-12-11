-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Algebra.MultivariateQSPCollapseRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hConjecture
  apply D5.S3.Quantum.Algebra.MultivariateQSPCollapseRefutation.result
  intro m A g hInput hOutput hIntermediate
  obtain ⟨H, H', U, k, h, hDim, _, hAction⟩ :=
    hConjecture m A g hInput hOutput hIntermediate
  exact ⟨H, H', U, k, h, hDim, hAction⟩
