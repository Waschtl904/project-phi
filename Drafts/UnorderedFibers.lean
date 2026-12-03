import Mathlib

namespace ProjectPhi

/-- Select the smaller of each two-element orbit in a finite involution,
using any bijective labeling by a totally ordered finite set. Fixed points
are retained once. -/
theorem involution_unique_lower (α : Type*) [Fintype α]
    (rank : α ≃ Fin (Fintype.card α)) (f : α → α)
    (hf : Function.Involutive f) (x : α) :
    ∃! y, (y = x ∨ y = f x) ∧ rank y ≤ rank (f y) := by
  rcases le_total (rank x) (rank (f x)) with hx | hx
  · refine ⟨x, ⟨Or.inl rfl, hx⟩, ?_⟩
    intro y hy
    rcases hy with ⟨hy | hy, hle⟩
    · exact hy
    · subst y
      apply rank.injective
      exact le_antisymm (by simpa only [hf x] using hle) hx
  · refine ⟨f x, ⟨Or.inr rfl, ?_⟩, ?_⟩
    · simpa only [hf x] using hx
    · intro y hy
      rcases hy with ⟨hy | hy, hle⟩
      · subst y
        apply rank.injective
        exact le_antisymm hle hx
      · exact hy

/-- Twice the number of orbit representatives is the total number of
elements plus the number of fixed points. -/
theorem involution_card_lower (α : Type*) [Fintype α] [DecidableEq α]
    (rank : α ≃ Fin (Fintype.card α)) (f : α → α) (hf : Function.Involutive f) :
    2 * (Finset.univ.filter (fun x => rank x ≤ rank (f x))).card =
      Fintype.card α + (Finset.univ.filter (fun x => f x = x)).card := by
  let lo : Finset α := Finset.univ.filter (fun x => rank x ≤ rank (f x))
  let hi : Finset α := Finset.univ.filter (fun x => rank (f x) ≤ rank x)
  let fixed : Finset α := Finset.univ.filter (fun x => f x = x)
  have hcard : lo.card = hi.card := by
    apply Finset.card_bijective f hf.bijective
    intro x
    simp only [lo, hi, Finset.mem_filter, Finset.mem_univ, true_and, hf x]
  have hunion : lo ∪ hi = Finset.univ := by
    ext x
    simp only [lo, hi, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    exact le_total _ _
  have hinter : lo ∩ hi = fixed := by
    ext x
    simp only [lo, hi, fixed, Finset.mem_inter, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro h
      exact rank.injective (le_antisymm h.2 h.1)
    · intro h
      rw [h]
      exact ⟨le_rfl, le_rfl⟩
  have h := Finset.card_union_add_card_inter lo hi
  rw [hunion, hinter, Finset.card_univ] at h
  change 2 * lo.card = Fintype.card α + fixed.card
  omega

/-- In a commutative group, choosing the other factor twice returns the
original factor. -/
theorem factorPartner_involutive (G : Type*) [CommGroup G] (s : G) :
    Function.Involutive (fun a : G => a⁻¹ * s) := by
  intro a
  change (a⁻¹ * s)⁻¹ * s = a
  rw [mul_inv_rev, inv_inv]
  calc
    s⁻¹ * a * s = a * (s⁻¹ * s) := by ac_rfl
    _ = a := by simp

/-- Each swap orbit of product pairs is represented by exactly one left
factor with rank no larger than its partner's rank. -/
theorem unorderedFiber_unique (G : Type*) [CommGroup G] [Fintype G]
    (rank : G ≃ Fin (Fintype.card G)) (s a : G) :
    ∃! y, (y = a ∨ y = a⁻¹ * s) ∧ rank y ≤ rank (y⁻¹ * s) :=
  involution_unique_lower G rank (fun x => x⁻¹ * s)
    (factorPartner_involutive G s) a

/-- PHI-002: count unordered product pairs allowing equal factors.
The doubled equality avoids natural-number truncating division. -/
theorem unorderedFiber_card (G : Type*) [CommGroup G] [Fintype G]
    [DecidableEq G] (rank : G ≃ Fin (Fintype.card G)) (s : G) :
    2 * (Finset.univ.filter (fun a => rank a ≤ rank (a⁻¹ * s))).card =
      Fintype.card G + (Finset.univ.filter (fun a => a * a = s)).card := by
  let f : G → G := fun a => a⁻¹ * s
  have hf : Function.Involutive f := factorPartner_involutive G s
  have h := involution_card_lower G rank f hf
  have hfix : Finset.univ.filter (fun a => f a = a) =
      Finset.univ.filter (fun a => a * a = s) := by
    ext a
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, f]
    constructor
    · intro ha
      have heq := congrArg (fun z : G => a * z) ha
      simpa [← mul_assoc] using heq.symm
    · intro ha
      rw [← ha]
      simp [← mul_assoc]
  rw [hfix] at h
  exact h

end ProjectPhi
