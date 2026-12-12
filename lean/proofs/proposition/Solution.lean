-- trureturing-ref: d1008b868ae445029307205e4417a40fcc9a7dbe
import Target
import D5.S3.Combinatorics.Graph.Domination.HypercubeWellTotalDomination

open D5.S3.Combinatorics.Graph.Hypercube (hypercube)
open D5.S3.Combinatorics.Graph.Domination.HypercubeWellTotalDomination
  (WellTotallyDominated hypercube_wellTotallyDominated_iff)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  have witness : WellTotallyDominated (hypercube 1) :=
    (hypercube_wellTotallyDominated_iff 1 (by decide)).mpr ⟨by decide, by decide⟩
  exact ⟨1, by decide, witness⟩
