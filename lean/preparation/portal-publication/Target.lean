import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Logic.Function.Iterate
import Mathlib.SetTheory.Cardinal.Finite

/-- The cycle word beginning at `start`, with zero-based positions and labels. -/
def ArcherCyclic1432.cycleWord {n : ℕ} (π : Equiv.Perm (Fin n)) (start : Fin n) :
    Fin n → Fin n :=
  fun i => ((π : Fin n → Fin n)^[i.val]) start

/-- The orbit visits every label in the first `n` positions. -/
def ArcherCyclic1432.IsSingleCycle {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ x y : Fin n, ∃ i : Fin n, cycleWord π x i = y

/-- A decreasing pattern is a strictly decreasing subsequence of the one-line word. -/
def ArcherCyclic1432.AvoidsDecreasing {n : ℕ} (π : Equiv.Perm (Fin n)) (k : ℕ) : Prop :=
  ¬ ∃ i : Fin k → Fin n, StrictMono i ∧ StrictAnti (fun j => π (i j))

/-- Reading the cycle from any label gives a rotation. In an occurrence of 1432,
the four entries at increasing positions have ranks 1, 4, 3, 2. -/
def ArcherCyclic1432.Avoids1432InEveryRotation {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ start a b c d : Fin n, a < b → b < c → c < d →
    let w := cycleWord π start
    ¬ (w a < w d ∧ w d < w c ∧ w c < w b)

/-- The count denoted by `a°_{n,k}(1432)` in the paper. Each permutation is counted once. -/
noncomputable def ArcherCyclic1432.count (n k : ℕ) : ℕ :=
  Nat.card {π : Equiv.Perm (Fin n) //
    IsSingleCycle π ∧ AvoidsDecreasing π k ∧ Avoids1432InEveryRotation π}

/-- Candidate closed form for the open enumeration question, for positive n and k. -/
def ArcherCyclic1432.formula (n k : ℕ) : ℕ :=
  match k with
  | 0 | 1 => 0
  | 2 => if n = 1 then 1 else 0
  | 3 => 1 + ((n - 2) ^ 2 + 1) / 2
  | 4 => if n ≤ 2 then 1 else 2 ^ (n - 1) - (3 * (n - 2) + 1) / 2
  | _ => 2 ^ n + 1 - (2 * n + n.choose 3)

/-- Archer, Borsh, Bridges, Graves and Jeske, arXiv:2408.15000v1, §4, second open question.
The candidate gives an explicit value for every positive pair `(n, k)`. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 1 ≤ n → 1 ≤ k → ArcherCyclic1432.count n k = ArcherCyclic1432.formula n k
