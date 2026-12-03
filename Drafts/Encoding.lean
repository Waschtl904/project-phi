import Mathlib

namespace ProjectPhi

abbrev Bits := List Bool

def encodePair (x y : Bits) : Bits :=
  List.replicate x.length true ++ ([false] ++ (x ++ y))

theorem encodePair_length (x y : Bits) :
    (encodePair x y).length = 2 * x.length + y.length + 1 := by
  simp [encodePair]
  <;> omega

end ProjectPhi
