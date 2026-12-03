import Mathlib

namespace ProjectPhi

theorem admissible_mod30 (r : Fin 30)
    (h2 : r.val % 2 ≠ 0)
    (h3 : r.val % 3 ≠ 0)
    (h5 : r.val % 5 ≠ 0) :
    r.val = 1 ∨ r.val = 7 ∨ r.val = 11 ∨ r.val = 13 ∨
    r.val = 17 ∨ r.val = 19 ∨ r.val = 23 ∨ r.val = 29 := by
  fin_cases r <;> norm_num at *

end ProjectPhi
