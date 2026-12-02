module

public import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
public import Mathlib.CategoryTheory.Monoidal.Closed.Types
public import Mathlib.CategoryTheory.Presentable.Finite

@[expose] public section

namespace Mathoverflow490927

open CategoryTheory CategoryTheory.Limits

/-- Objects of the De Morgan cube category, indexed by dimension. -/
structure Cube where
  /-- The dimension of a De Morgan cube. -/
  dim : ℕ

/-- Dual vertices of the `a.dim`-dimensional De Morgan cube. -/
abbrev Vertices (a : Cube) := Fin a.dim → Bool × Bool

/-- The order-reversing De Morgan involution `(p, q) ↦ (!q, !p)` applied coordinatewise. -/
def reverse (a : Cube) (x : Vertices a) : Vertices a :=
  fun i => (!(x i).2, !(x i).1)

/-- Morphisms of De Morgan cubes: monotone maps commuting with `reverse`. -/
structure CubeMap (a b : Cube) where
  /-- Underlying monotone map on dual vertices. -/
  map : Vertices a →o Vertices b
  /-- Equivariance with respect to the De Morgan involution `reverse`. -/
  respects : ∀ x, map (reverse a x) = reverse b (map x)

instance : SmallCategory Cube where
  Hom a b := CubeMap a b
  id a := ⟨OrderHom.id, fun _ => rfl⟩
  comp f g := ⟨g.map.comp f.map, fun x => by
    change g.map (f.map _) = _
    rw [f.respects, g.respects]; rfl⟩
  id_comp := by rintro a b ⟨_, _⟩; rfl
  comp_id := by rintro a b ⟨_, _⟩; rfl
  assoc := by rintro a b c d ⟨_, _⟩ ⟨_, _⟩ ⟨_, _⟩; rfl

/-- The presheaf category of De Morgan cubical sets. -/
abbrev CubicalSet := Cubeᵒᵖ ⥤ Type

/-- **Disproof of MathOverflow 490927.** Finitely presentable (compact) De Morgan cubical sets are
not closed under presheaf exponentiation `((ihom X).obj Y)`. -/
theorem mathoverflow_490927 :
    ¬ (∀ X Y : CubicalSet, IsFinitelyPresentable.{0} X →
      IsFinitelyPresentable.{0} Y → IsFinitelyPresentable.{0} ((ihom X).obj Y)) := by
  sorry

/-- **Non-compactness of equalizers / non-coherence.** There exist parallel De Morgan cube
morphisms `f, g : c ⟶ d` whose representable equalizer in `CubicalSet` is not finitely
presentable. -/
theorem exists_not_isFinitelyPresentable_equalizer :
    ∃ (c d : Cube) (f g : c ⟶ d),
      ¬ IsFinitelyPresentable.{0} (equalizer (yoneda.map f) (yoneda.map g)) := by
  sorry

end Mathoverflow490927

end
