import Mathlib

namespace ProjectPhi

def NontrivialFactor (n d : Nat) : Prop :=
  1 < d ∧ d < n ∧ d ∣ n

def Composite (n : Nat) : Prop :=
  ∃ d, NontrivialFactor n d

theorem factor_implies_composite {n d : Nat}
    (h : NontrivialFactor n d) : Composite n :=
  ⟨d, h⟩

theorem not_composite_no_factor {n d : Nat}
    (h : ¬ Composite n) : ¬ NontrivialFactor n d := by
  intro hd
  exact h ⟨d, hd⟩

end ProjectPhi
