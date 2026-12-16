-- trureturing-ref: c1a6b5a7182cdd7de36635b68a3801138cf5f39c
import Target
import D5.S3.Combinatorics.VincularStack.AdjacentPeakEnumeration

open D5.S3.Combinatorics.VincularStack

private theorem sameBlock (x y : ℕ) (s : List ℕ) :
    zhaoTableFourBlocked x y s = AdjacentPeakMachine.zhaoTableFourBlocked x y s := by
  induction s generalizing y with
  | nil => rfl
  | cons z s ih =>
    simp only [zhaoTableFourBlocked, AdjacentPeakMachine.zhaoTableFourBlocked, ih]

private theorem samePush (x : ℕ) (s : List ℕ) :
    zhaoTableFourPush x s = AdjacentPeakMachine.zhaoTableFourPush x s := by
  induction s with
  | nil => rfl
  | cons y rest ih =>
    simp only [zhaoTableFourPush, AdjacentPeakMachine.zhaoTableFourPush, sameBlock, ih]

private theorem sameSort (w s : List ℕ) :
    zhaoTableFourSort w s = AdjacentPeakMachine.zhaoTableFourSort w s := by
  induction w generalizing s with
  | nil => rfl
  | cons x rest ih =>
    simp only [zhaoTableFourSort, AdjacentPeakMachine.zhaoTableFourSort, samePush, ih]

private theorem sameCount (n : ℕ) :
    zhaoTableFourSortingCount n = AdjacentPeakMachine.zhaoTableFourSortingCount n := by
  unfold zhaoTableFourSortingCount AdjacentPeakMachine.zhaoTableFourSortingCount
  congr 1
  apply Finset.filter_congr
  intro p _
  rw [sameSort]
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  rw [sameCount, AdjacentPeakEnumeration.result n hn]
  rfl
