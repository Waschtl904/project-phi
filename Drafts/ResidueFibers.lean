import Mathlib

namespace ProjectPhi

/-- A fixed target in any group has exactly one right factor for every
choice of left factor. This gives an explicit equivalence. -/
def orderedFiberEquiv (G : Type*) [Group G] (s : G) :
    G ≃ {p : G × G // p.1 * p.2 = s} where
  toFun a := ⟨(a, a⁻¹ * s), by simp [← mul_assoc]⟩
  invFun p := p.val.1
  left_inv _ := rfl
  right_inv p := by
    rcases p with ⟨⟨a, b⟩, hab⟩
    apply Subtype.ext
    change (a, a⁻¹ * s) = (a, b)
    rw [← hab]
    simp [← mul_assoc]

theorem orderedFiber_card (G : Type*) [Group G] [Fintype G]
    [DecidableEq G] (s : G) :
    Fintype.card {p : G × G // p.1 * p.2 = s} = Fintype.card G :=
  Fintype.card_congr (orderedFiberEquiv G s).symm

end ProjectPhi
