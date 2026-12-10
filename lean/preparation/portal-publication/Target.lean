import Mathlib.Data.Finset.Card

/-- Letters `a ↦ false`, `b ↦ true`; a binary word is a `List Bool`.
`u` is an abelian square: an even-length word whose two halves have equal Parikh vectors. -/
def FazekasConj4.IsAbelianSquare (u : List Bool) : Prop :=
  let p := u.length / 2
  0 < p ∧ u.length = 2 * p ∧
    (u.take p).count false = (u.drop p).count false ∧
      (u.take p).count true = (u.drop p).count true

private instance fazekasConj4IsAbelianSquareDecidable : DecidablePred FazekasConj4.IsAbelianSquare :=
  fun u => inferInstanceAs (Decidable (
    let p := u.length / 2
    0 < p ∧ u.length = 2 * p ∧
      (u.take p).count false = (u.drop p).count false ∧
        (u.take p).count true = (u.drop p).count true))

/-- The abelian squares of `w`: its distinct contiguous factors (prefixes of suffixes)
that are abelian squares. -/
def FazekasConj4.abelianSquares (w : List Bool) : Finset (List Bool) :=
  (w.tails.flatMap List.inits).toFinset.filter FazekasConj4.IsAbelianSquare

/-- Trivial: a positive even power of a single letter. -/
def FazekasConj4.IsTrivial (u : List Bool) : Prop :=
  ∃ m : ℕ, 0 < m ∧ (u = List.replicate (2 * m) false ∨ u = List.replicate (2 * m) true)

/-- Conjecture 4 of arXiv:2604.23188v1. -/
def wishpool_target_prop : Prop :=
  ∀ w : List Bool, w.length / 4 ≤ (FazekasConj4.abelianSquares w).card ∧
    ((FazekasConj4.abelianSquares w).card = w.length / 4 → ∀ u ∈ FazekasConj4.abelianSquares w, FazekasConj4.IsTrivial u)
