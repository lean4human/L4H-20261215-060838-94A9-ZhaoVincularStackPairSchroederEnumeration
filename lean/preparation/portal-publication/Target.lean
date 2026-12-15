import Mathlib

/-- Test whether pushing `next` creates 1-32 or 2-31 with the adjacent
    entries `first` and its successor below it. -/
def zhaoTableFourBlocked (next first : Nat) : List Nat → Bool
  | [] => false
  | second :: rest =>
      decide ((next < second ∧ second < first) ∨
        (second < next ∧ next < first)) ||
      zhaoTableFourBlocked next second rest

/-- Return the stack after consuming one input entry and the entries popped
    before that push, in output order. The stack is listed from top to bottom. -/
def zhaoTableFourPush (next : Nat) : List Nat → List Nat × List Nat
  | [] => ([next], [])
  | top :: rest =>
      if zhaoTableFourBlocked next top rest then
        let (stack, popped) := zhaoTableFourPush next rest
        (stack, top :: popped)
      else
        (next :: top :: rest, [])

/-- Process the remaining input and drain the stack when it is exhausted. -/
def zhaoTableFourSort : List Nat → List Nat → List Nat
  | [], stack => stack
  | next :: input, stack =>
      let (newStack, popped) := zhaoTableFourPush next stack
      popped ++ zhaoTableFourSort input newStack

def zhaoTableFourAvoidsClassical231 (word : List Nat) : Bool :=
  let indices := List.range word.length
  !(indices.any fun i => indices.any fun j => indices.any fun k =>
    decide (i < j ∧ j < k ∧ word[k]! < word[i]! ∧ word[i]! < word[j]!))

def zhaoTableFourSortingCount (n : Nat) : Nat :=
  (Finset.univ.filter (fun p : Equiv.Perm (Fin n) =>
    zhaoTableFourAvoidsClassical231 (zhaoTableFourSort (List.ofFn fun i => (p i).val) []) =
      true)).card

/-- The large Schröder numbers indexed from zero, as in OEIS A006318. -/
def zhaoTableFourLargeSchroeder (m : Nat) : Nat :=
  (Finset.range (m + 1)).sum fun k =>
    Nat.choose (m + k) (2 * k) * (Nat.choose (2 * k) k / (k + 1))

def wishpool_target_prop : Prop :=
  ∀ n : Nat, 0 < n →
    zhaoTableFourSortingCount n = zhaoTableFourLargeSchroeder (n - 1)
