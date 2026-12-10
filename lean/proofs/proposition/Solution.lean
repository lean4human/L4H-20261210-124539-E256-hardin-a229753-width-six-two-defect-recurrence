-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.Potts.KingDefects.HardinA229753

open scoped BigOperators
open D5.S3.StatisticalMechanics.Potts.KingDefects

private theorem hardin229753_count_eq (n k : ℕ) :
    hardin229753Count n k = KingTwoGrid.T n k := by
  unfold hardin229753Count KingTwoGrid.T
  apply Nat.card_congr
  refine Equiv.subtypeEquivRight ?_
  intro f
  have h :
      (Finset.univ.filter (fun e : KingGrid.Edge n k => KingGrid.mono f e)).card =
        hardin229753Defects f := by
    calc
      _ = ∑ e : KingGrid.Edge n k, (if KingGrid.mono f e then 1 else 0) := by
        rw [Finset.card_eq_sum_ones, Finset.sum_filter]
      _ = hardin229753Defects f :=
        KingGrid.sum_edges (fun e : KingGrid.Edge n k => if KingGrid.mono f e then 1 else 0)
  change (hardin229753Defects f = 2 ∧ hardin229753Canonical f) ↔
    ((Finset.univ.filter (fun e : KingGrid.Edge n k => KingGrid.mono f e)).card = 2 ∧
      KingGrid.normal f)
  rw [h] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn
  simpa only [hardin229753_count_eq] using HardinA229753.result n hn
