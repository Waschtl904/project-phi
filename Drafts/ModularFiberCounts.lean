import Mathlib
import Drafts.ResidueFibers
import Drafts.UnorderedFibers

namespace ProjectPhi

def unitReps (m : Nat) : Finset (Fin m) :=
  Finset.univ.filter (fun a => Nat.Coprime a.val m)

def squareRootReps (m s : Nat) : Finset (Fin m) :=
  Finset.univ.filter (fun a => Nat.Coprime a.val m ∧ (a.val * a.val) % m = s)

theorem unitReps30 : (unitReps 30).card = 8 := by decide
theorem unitReps360 : (unitReps 360).card = 96 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem roots30 : ∀ s : Fin 30, Nat.Coprime s.val 30 →
    (squareRootReps 30 s.val).card =
      (if s.val = 1 ∨ s.val = 19 then 4 else 0) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem roots360 : ∀ s : Fin 360, Nat.Coprime s.val 360 →
    (squareRootReps 360 s.val).card =
      (if s.val = 1 ∨ s.val = 49 ∨ s.val = 121 ∨ s.val = 169 ∨
        s.val = 241 ∨ s.val = 289 then 16 else 0) := by decide

abbrev UnitRepType (m : Nat) := {a : Fin m // Nat.Coprime a.val m}

def unitRepEquiv (m : Nat) [NeZero m] : (ZMod m)ˣ ≃ UnitRepType m where
  toFun u := ⟨⟨(u : ZMod m).val, ZMod.val_lt _⟩, ZMod.val_coe_unit_coprime u⟩
  invFun a := ZMod.unitOfCoprime a.val.val a.property
  left_inv u := by
    apply Units.ext
    change (ZMod.unitOfCoprime (u : ZMod m).val (ZMod.val_coe_unit_coprime u)
      : ZMod m) = (u : ZMod m)
    rw [ZMod.coe_unitOfCoprime, ZMod.natCast_zmod_val]
  right_inv a := by
    apply Subtype.ext
    apply Fin.ext
    change (ZMod.unitOfCoprime a.val.val a.property : ZMod m).val = a.val.val
    rw [ZMod.coe_unitOfCoprime, ZMod.val_natCast, Nat.mod_eq_of_lt a.val.isLt]

theorem unitCard_eq (m : Nat) [NeZero m] :
    Fintype.card ((ZMod m)ˣ) = (unitReps m).card := by
  rw [Fintype.card_congr (unitRepEquiv m)]
  exact Fintype.card_of_subtype _ (by intro a; simp [unitReps])

def squareRootRepEquiv (m : Nat) [NeZero m] (s : (ZMod m)ˣ) :
    {u : (ZMod m)ˣ // u*u=s} ≃
    {a : Fin m // Nat.Coprime a.val m ∧ (a.val*a.val)%m=(s : ZMod m).val} := by
  refine ((unitRepEquiv m).subtypeEquiv
    (p := fun u => u*u=s)
    (q := fun a => (a.val.val*a.val.val)%m=(s : ZMod m).val) ?_).trans
      (Equiv.subtypeSubtypeEquivSubtypeInter
        (fun a : Fin m => Nat.Coprime a.val m)
        (fun a : Fin m => (a.val*a.val)%m=(s : ZMod m).val))
  intro u
  change u*u=s ↔ ((u : ZMod m).val*(u : ZMod m).val)%m=(s : ZMod m).val
  constructor
  · intro h
    have h' := congrArg (fun z : (ZMod m)ˣ => (z : ZMod m).val) h
    simpa only [Units.val_mul, ZMod.val_mul] using h'
  · intro h
    apply Units.val_injective
    apply ZMod.val_injective m
    simpa only [Units.val_mul, ZMod.val_mul] using h

theorem rootCard_eq (m : Nat) [NeZero m] (s : (ZMod m)ˣ) :
    Fintype.card {u : (ZMod m)ˣ // u*u=s} =
      (squareRootReps m (s : ZMod m).val).card := by
  rw [Fintype.card_congr (squareRootRepEquiv m s)]
  exact Fintype.card_of_subtype _ (by intro a; simp [squareRootReps])

theorem ordered30 (s : (ZMod 30)ˣ) :
    Fintype.card {p : (ZMod 30)ˣ × (ZMod 30)ˣ // p.1*p.2=s} = 8 := by
  rw [orderedFiber_card ((ZMod 30)ˣ) s, unitCard_eq 30, unitReps30]

theorem ordered360 (s : (ZMod 360)ˣ) :
    Fintype.card {p : (ZMod 360)ˣ × (ZMod 360)ˣ // p.1*p.2=s} = 96 := by
  rw [orderedFiber_card ((ZMod 360)ˣ) s, unitCard_eq 360, unitReps360]

theorem rootFilterCard_eq (m : Nat) [NeZero m] (s : (ZMod m)ˣ) :
    (Finset.univ.filter (fun a : (ZMod m)ˣ => a*a=s)).card =
      (squareRootReps m (s : ZMod m).val).card := by
  rw [← Fintype.card_subtype (fun a : (ZMod m)ˣ => a*a=s), rootCard_eq m s]

theorem unordered30
    (rank : (ZMod 30)ˣ ≃ Fin (Fintype.card ((ZMod 30)ˣ)))
    (s : (ZMod 30)ˣ) :
    (Finset.univ.filter (fun a => rank a ≤ rank (a⁻¹ * s))).card =
      (if (s:ZMod 30).val = 1 ∨ (s:ZMod 30).val = 19 then 6 else 4) := by
  have h := unorderedFiber_card ((ZMod 30)ˣ) rank s
  have hs := roots30 ⟨(s : ZMod 30).val, ZMod.val_lt _⟩
    (ZMod.val_coe_unit_coprime s)
  have hu : Fintype.card ((ZMod 30)ˣ) = 8 := (unitCard_eq 30).trans unitReps30
  have hr := (rootFilterCard_eq 30 s).trans hs
  split_ifs at hr ⊢ <;> omega

theorem unordered360
    (rank : (ZMod 360)ˣ ≃ Fin (Fintype.card ((ZMod 360)ˣ)))
    (s : (ZMod 360)ˣ) :
    (Finset.univ.filter (fun a => rank a ≤ rank (a⁻¹ * s))).card =
      (if (s:ZMod 360).val = 1 ∨ (s:ZMod 360).val = 49 ∨
        (s:ZMod 360).val = 121 ∨ (s:ZMod 360).val = 169 ∨
        (s:ZMod 360).val = 241 ∨ (s:ZMod 360).val = 289 then 56 else 48) := by
  have h := unorderedFiber_card ((ZMod 360)ˣ) rank s
  have hs := roots360 ⟨(s : ZMod 360).val, ZMod.val_lt _⟩
    (ZMod.val_coe_unit_coprime s)
  have hu : Fintype.card ((ZMod 360)ˣ) = 96 := (unitCard_eq 360).trans unitReps360
  have hr := (rootFilterCard_eq 360 s).trans hs
  split_ifs at hr ⊢ <;> omega

end ProjectPhi
