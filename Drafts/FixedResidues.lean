import Drafts.Basic

/-!
# PHI-004. What can fixed residues and bit length tell us about primality?

`finite_moduli` gives a simultaneous collision at every sufficiently large bit
length. The threshold may depend on the chosen moduli (`no_uniform_threshold`).
For the pair of moduli 90 and 128, `simultaneous_90_128_iff` gives the exact cutoff.
-/

namespace ProjectPhi.PHI004

/-- A single prime and a single composite match at all moduli in S. -/
def Collision (S : Finset ℕ) (b : ℕ) : Prop :=
  ∃ p c : ℕ, p.Prime ∧ Composite c ∧ p.size = b ∧ c.size = b ∧
    ∀ m ∈ S, p % m = c % m

/-- The original counterexample. These inputs have different bit lengths. -/
theorem original_phi004 :
    Nat.Prime 31 ∧ Composite 91 ∧ (31 : ℕ) % 30 = 91 % 30 := by
  exact ⟨by norm_num, ⟨7, by decide, by decide, by decide⟩, by decide⟩

theorem size_interval {n b : ℕ} (hb : 1 ≤ b) :
    n.size = b ↔ 2 ^ (b - 1) ≤ n ∧ n < 2 * 2 ^ (b - 1) := by
  have pow : 2 * 2 ^ (b - 1) = (2 : ℕ) ^ b := by
    rw [mul_comm, ← pow_succ, Nat.sub_add_cancel hb]
  rw [pow, ← Nat.lt_size, ← Nat.size_le]
  omega

/-- The same failure persists at seven bits, with witnesses 107 and 77. -/
theorem phi004_seven_bits : Collision {30} 7 := by
  refine ⟨107, 77, by norm_num, ⟨7, by decide, by decide, by decide⟩,
    ?_, ?_, by decide⟩ <;> norm_num [size_interval]

/-- A residue determines the input if the modulus covers the entire bit interval. -/
theorem eq_of_large_modulus {m b x y : ℕ} (hb : 1 ≤ b) (hm : 2 ^ (b - 1) ≤ m)
    (hx : x.size = b) (hy : y.size = b) (hr : x ≡ y [MOD m]) : x = y := by
  obtain ⟨xl, xu⟩ := (size_interval hb).mp hx
  obtain ⟨yl, yu⟩ := (size_interval hb).mp hy
  exact le_antisymm (hr.le_of_lt_add (by omega)) (hr.symm.le_of_lt_add (by omega))

/-- Count backwards from U. The CRT solution r is strictly below q*m.
    Hence c = U-r belongs to the interval and has the explicit factor q. -/
theorem residue_with_factor {m q L p : ℕ} (hm : 2 ≤ m)
    (hq : q.Prime) (hqm : ¬ q ∣ m) (hL : q * m ≤ L) (hp : p < 2 * L) :
    ∃ c : ℕ, L ≤ c ∧ c < 2 * L ∧ 1 < q ∧ q < c ∧ q ∣ c ∧ p % m = c % m := by
  have hq2 := hq.two_le
  have hmul := Nat.mul_le_mul_left q hm
  have hcop := hq.coprime_iff_not_dvd.mpr hqm
  let U := 2 * L - 1
  let r := Nat.chineseRemainder hcop U (U - p)
  have hr : r.val < q * m :=
    Nat.chineseRemainder_lt_mul hcop U (U - p) hq.ne_zero (by omega)
  have hrU : r.val ≤ U := by omega
  refine ⟨U - r.val, by omega, by omega, hq2, by omega, ?_, ?_⟩
  · exact (Nat.modEq_iff_dvd' hrU).mp r.property.1
  · have hmod := Nat.ModEq.sub_left hrU (Nat.sub_le U p) r.property.2
    rw [show U - (U - p) = p by omega] at hmod
    exact hmod.symm

/-- Apply Bertrand at L - 1 to stay below the exclusive upper endpoint.
    Then construct a composite in the same class modulo a common multiple M.
    The moduli in S need not be pairwise coprime. -/
theorem simultaneous_pair_of_common_multiple {S : Finset ℕ} {M q b : ℕ}
    (hM : 2 ≤ M) (hS : ∀ m ∈ S, m ∣ M) (hb : 1 ≤ b)
    (hq : q.Prime) (hqM : ¬ q ∣ M) (hL : q * M ≤ 2 ^ (b - 1)) :
    Collision S b := by
  let L : ℕ := 2 ^ (b - 1)
  have hq2 := hq.two_le
  have hmul := Nat.mul_le_mul_left q hM
  have hl : 2 ≤ L := by omega
  obtain ⟨p, hp, hp₁, hp₂⟩ := Nat.exists_prime_lt_and_le_two_mul (L - 1) (by omega)
  obtain ⟨c, hc₁, hc₂, hq₁, hqc, hd, he⟩ :=
    residue_with_factor hM hq hqM hL (by omega : p < 2 * L)
  refine ⟨p, c, hp, ⟨q, hq₁, hqc, hd⟩, (size_interval hb).mpr ⟨by omega, by omega⟩,
    (size_interval hb).mpr ⟨hc₁, hc₂⟩, ?_⟩
  exact fun m hm => Nat.ModEq.of_dvd (hS m hm) (show p ≡ c [MOD M] from he)

/-- Fix the set of moduli before choosing the threshold. Doubling the product
    also gives an admissible common multiple for the empty set. -/
theorem finite_moduli (S : Finset ℕ) (hS : ∀ m ∈ S, 2 ≤ m) :
    ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Collision S b := by
  let M := 2 * ∏ m ∈ S, m
  have hprod : 0 < ∏ m ∈ S, m := Finset.prod_pos (fun m h => lt_of_lt_of_le (by decide) (hS m h))
  have hm : 2 ≤ M := by omega
  obtain ⟨q, hqgt, hq⟩ := Nat.exists_infinite_primes (M + 1)
  have hqm : ¬ q ∣ M := fun hd => by
    have := Nat.le_of_dvd (by omega : 0 < M) hd
    omega
  refine ⟨(q * M).size + 1, ?_⟩
  intro b hb
  have wide : q * M ≤ 2 ^ (b - 1) :=
    (Nat.lt_size_self (q * M)).le.trans (Nat.pow_le_pow_right (by decide) (by omega))
  refine simultaneous_pair_of_common_multiple hm ?_ (by omega) hq hqm wide
  intro m h
  exact dvd_mul_of_dvd_right (Finset.dvd_prod_of_mem (fun i => i) h) 2

/-- A single modulus chosen after the threshold already refutes uniformity. -/
theorem no_uniform_threshold :
    ¬ ∃ B : ℕ, ∀ S : Finset ℕ, (∀ m ∈ S, 2 ≤ m) →
      ∀ b : ℕ, B ≤ b → Collision S b := by
  rintro ⟨B, h⟩
  let b := B + 2
  have hb : 2 ≤ b := by omega
  let m := (2 : ℕ) ^ (b - 1)
  have hm : 2 ≤ m := by
    change 2 ≤ (2 : ℕ) ^ (b - 1)
    exact le_trans (by decide : 2 ≤ (2 : ℕ) ^ 1)
      (Nat.pow_le_pow_right (by decide) (by omega))
  obtain ⟨p, c, hp, ⟨d, h₁, h₂, hd⟩, hps, hcs, he⟩ :=
    h {m} (by simpa using hm) b (by omega)
  have hpc := eq_of_large_modulus (by omega) (le_refl m) hps hcs (he m (by simp))
  exact Nat.not_prime_of_dvd_of_lt hd (by omega) h₂ (hpc ▸ hp)

/-- Joint observations modulo 90 and 128 are equivalent to a residue
    modulo 5760. Three explicit witnesses bridge the gap to the general bound. -/
theorem simultaneous_90_128_iff (b : ℕ) : Collision {90, 128} b ↔ 14 ≤ b := by
  constructor
  · rintro ⟨p, c, hp, ⟨d, h₁, h₂, hd⟩, hps, hcs, he⟩
    have hb : 1 ≤ b := hps ▸ Nat.size_pos.mpr hp.pos
    by_contra hn
    have hw : 2 ^ (b - 1) ≤ (5760 : ℕ) :=
      (Nat.pow_le_pow_right (by decide) (show b - 1 ≤ 12 by omega)).trans (by decide)
    have hr : p ≡ c [MOD 5760] := by
      rw [← show Nat.lcm 90 128 = 5760 by decide]
      exact Nat.mod_lcm (he 90 (by simp)) (he 128 (by simp))
    have hpc := eq_of_large_modulus hb hw hps hcs hr
    exact Nat.not_prime_of_dvd_of_lt hd h₁ h₂ (hpc ▸ hp)
  · intro hb
    by_cases h17 : 17 ≤ b
    · have hS : ∀ m ∈ ({90, 128} : Finset ℕ), m ∣ 5760 := by decide
      apply simultaneous_pair_of_common_multiple (by decide) hS (by omega)
        (by norm_num : Nat.Prime 7) (by decide)
      exact le_trans (by decide : 7 * 5760 ≤ (2 : ℕ) ^ 16)
        (Nat.pow_le_pow_right (by decide) (by omega))
    interval_cases b
    · refine ⟨8219, 13979, by norm_num, ⟨7, by decide, by decide, by decide⟩,
        ?_, ?_, by decide⟩ <;> norm_num [size_interval]
    · refine ⟨16451, 22211, by norm_num, ⟨7, by decide, by decide, by decide⟩,
        ?_, ?_, by decide⟩ <;> norm_num [size_interval]
    · refine ⟨32789, 38549, by norm_num, ⟨7, by decide, by decide, by decide⟩,
        ?_, ?_, by decide⟩ <;> norm_num [size_interval]

end ProjectPhi.PHI004
