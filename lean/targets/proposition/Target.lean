import Mathlib.Algebra.Group.Prod
import Mathlib.Data.Finset.Union
import Mathlib.Data.Int.Basic
import Mathlib.Logic.Relation
import Mathlib.Order.Lattice.Nat

abbrev UXPentomino.Cell := ℤ × ℤ

/-- Edge adjacency of unit cells in the square lattice. -/
def UXPentomino.Edge (p q : UXPentomino.Cell) : Prop :=
  (p.1 + 1 = q.1 ∧ p.2 = q.2) ∨ (q.1 + 1 = p.1 ∧ p.2 = q.2) ∨
  (p.2 + 1 = q.2 ∧ p.1 = q.1) ∨ (q.2 + 1 = p.2 ∧ p.1 = q.1)

def UXPentomino.IsPolyomino (board : Finset UXPentomino.Cell) : Prop :=
  board.Nonempty ∧ ∀ p ∈ board, ∀ q ∈ board,
    Relation.ReflTransGen
      (fun u v => u ∈ board ∧ v ∈ board ∧ UXPentomino.Edge u v) p q

/-- Translation vectors placing every cell of the shape in the board.
For a nonempty shape, each such vector is a board cell minus a shape cell. -/
noncomputable def UXPentomino.instances (board shape : Finset UXPentomino.Cell) :
    Finset UXPentomino.Cell := by
  classical
  exact (board.biUnion fun u => shape.image fun c => u - c).filter
    fun v => ∀ c ∈ shape, c + v ∈ board

noncomputable def UXPentomino.minimumArea (shape : Finset UXPentomino.Cell) (N : ℕ) : ℕ :=
  sInf {area : ℕ | ∃ board : Finset UXPentomino.Cell,
    UXPentomino.IsPolyomino board ∧ N ≤ (UXPentomino.instances board shape).card ∧
      board.card = area}

def UXPentomino.U : Finset UXPentomino.Cell := {(0, 0), (-1, 0), (-1, 1), (1, 0), (1, 1)}

def UXPentomino.X : Finset UXPentomino.Cell := {(0, 0), (-1, 0), (0, -1), (1, 0), (0, 1)}

/-- Condon, Dugan, Goldman and Williams, Polyomino Density, §10, first paragraph. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 0 < N → UXPentomino.minimumArea UXPentomino.U N =
    UXPentomino.minimumArea UXPentomino.X N
