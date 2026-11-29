import Std

namespace Orbit

def heightMax (x y : Rat) := if x ≤ y then y else x

/-- If two coordinates lie in [0,max(x,y)], their separation is at most that max. -/
theorem coordinate_bound (u v x y : Rat) (hu₀ : 0 ≤ u) (hv₀ : 0 ≤ v)
    (hu : u ≤ x) (hv : v ≤ y) :
    u - v ≤ heightMax x y ∧ v - u ≤ heightMax x y := by
  unfold heightMax
  split <;> grind

/-- The metric bound permits at most one orbit point with height always at most c. -/
theorem low_height_unique {G X : Type} (act : G → X → X) (f : X → Rat)
    (dist : X → X → Rat) (c : Rat)
    (bound : ∀ x y, dist x y ≤ heightMax (f x) (f y))
    (expansive : ∀ x y, x ≠ y → ∃ g, c < dist (act g x) (act g y))
    {x y : X} (lowX : ∀ g, f (act g x) ≤ c) (lowY : ∀ g, f (act g y) ≤ c) :
    x = y := by
  by_cases h : x = y
  · exact h
  · obtain ⟨g, hg⟩ := expansive x y h
    have hb := bound (act g x) (act g y)
    have hx := lowX g
    have hy := lowY g
    unfold heightMax at hb
    split at hb <;> grind

#print axioms coordinate_bound
#print axioms low_height_unique

end Orbit
