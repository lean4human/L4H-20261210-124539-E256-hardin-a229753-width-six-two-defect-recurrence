import Mathlib

open scoped BigOperators

def hardin229753Low {n : ℕ} (i : Fin (n - 1)) : Fin n :=
  ⟨i.val, by omega⟩

def hardin229753High {n : ℕ} (i : Fin (n - 1)) : Fin n :=
  ⟨i.val + 1, by omega⟩

/-- Horizontal, vertical and both diagonal bond counts, each with free boundaries. -/
def hardin229753Defects {n k : ℕ} (f : Fin n × Fin k → Fin 4) : ℕ :=
  (∑ i : Fin n, ∑ j : Fin (k - 1),
    if f (i, hardin229753Low j) = f (i, hardin229753High j) then 1 else 0) +
  (∑ i : Fin (n - 1), ∑ j : Fin k,
    if f (hardin229753Low i, j) = f (hardin229753High i, j) then 1 else 0) +
  (∑ i : Fin (n - 1), ∑ j : Fin (k - 1),
    if f (hardin229753Low i, hardin229753Low j) =
      f (hardin229753High i, hardin229753High j) then 1 else 0) +
  (∑ i : Fin (n - 1), ∑ j : Fin (k - 1),
    if f (hardin229753Low i, hardin229753High j) =
      f (hardin229753High i, hardin229753Low j) then 1 else 0)

/-- Each smaller colour must have appeared earlier in row-major order. -/
def hardin229753Canonical {n k : ℕ} (f : Fin n × Fin k → Fin 4) : Prop :=
  let word : Fin (n * k) → Fin 4 := fun i => f (finProdFinEquiv.symm i)
  ∀ i b, b < word i → ∃ j, j < i ∧ word j = b

noncomputable def hardin229753Count (n k : ℕ) : ℕ :=
  Nat.card {f : Fin n × Fin k → Fin 4 // hardin229753Defects f = 2 ∧ hardin229753Canonical f}

/-- OEIS A229753, first FORMULA line, with width six and exactly two defects. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 12 ≤ n →
    (hardin229753Count n 6 : ℤ) =
      9 * (hardin229753Count (n - 1) 6 : ℤ) -
      33 * (hardin229753Count (n - 2) 6 : ℤ) +
      63 * (hardin229753Count (n - 3) 6 : ℤ) -
      66 * (hardin229753Count (n - 4) 6 : ℤ) +
      36 * (hardin229753Count (n - 5) 6 : ℤ) -
      8 * (hardin229753Count (n - 6) 6 : ℤ)
