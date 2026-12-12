-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Measurement.ProjectiveSimulation.EvenSign

open scoped BigOperators
open D5.S3.Quantum.Measurement.ProjectiveSimulation (Realizable)
open D5.S3.Quantum.Measurement.ProjectiveSimulation.EvenSign
  (target triangleVisibility dominantVisibility exact_threshold)

theorem wishpool_solution : wishpool_target_prop := by
  intro a ha _hnorm v hv _hv1
  change
    ((∀ j, 2 * a j ≤ ∑ i, a i) →
      (Realizable (target a v) ↔ v ≤ triangleVisibility a)) ∧
    (∀ k, (∑ i, a i ≤ 2 * a k) →
      (Realizable (target a v) ↔ v ≤ dominantVisibility a k))
  exact exact_threshold a ha v hv
