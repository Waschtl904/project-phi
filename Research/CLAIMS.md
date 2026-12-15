# Project Φ – Initial claim and transfer register

Date: 2026-12-03

This register separates mathematical correctness, finite computation, Lean
verification, and research novelty. All entries below are classical
facts or elementary consequences; no novelty claim is made.

## PHI-001 – Ordered unit multiplication fibers
**Mathematical status:** elementary proof reviewed.
**Lean status:** checked by `ProjectPhi.orderedFiber_card` at commit `974b9fa1c207d92c0334c221d91afaf23a499b35` ([CI run 1](https://github.com/Waschtl904/project-phi/actions/runs/47084356042)); axiom report: propext, Classical.choice, Quot.sound; no sorryAx or custom axioms.

For any finite group G, each fixed s in G admits exactly |G| ordered
solutions (a,b) of ab=s with a,b in G. The map a ↦ (a,a⁻¹s) is a bijection.

Origin: earlier arith-spectral-bridge question about ordered factors modulo
30; see Research/ResidueModelLimits.md. In MOD360, this is also the unit case
of M360-027.

## PHI-002 – Unordered unit multiplication fibers
**Mathematical status:** elementary proof reviewed.
**Lean status:** checked at commit `67fd231fcd981992de4adcc22dee595bff70abd7` ([CI run](https://github.com/Waschtl904/project-phi/actions/runs/47088526365)). `unorderedFiber_unique` proves unique representatives for each swap orbit; `unorderedFiber_card` proves the doubled identity, with no sorryAx or custom axioms.

For a finite abelian group G and s in G let R(s)=#{a in G : a²=s}.
The involution swapping (a,b) preserves the product fiber. Its fixed
points are precisely (a,a) with a²=s; all remaining orbits have size 2.
Consequently the number U(s) of unordered pairs (allowing a=b) satisfies
2 U(s) = |G| + R(s), or equivalently U(s)=(|G|+R(s))/2.
Lean selects the unique representative with the smaller arbitrary finite rank; the count is independent of the chosen rank.

The abelian assumption ensures the swap preserves the target. The
claim is only about residue pairs, not actual integer factors. In particular,
counts of unordered residue pairs are not probabilities of natural integer
factorizations; equal residue factors need not denote equal integers.

## PHI-003 – Modulo 30 and 360
**Mathematical status:** exact finite enumeration independently checked
for both moduli. **Lean status:** checked at commit `038e98108234127e33a9fa8894bdc8b1e7db683a` ([CI run](https://github.com/Waschtl904/project-phi/actions/runs/47089521691)). `unitReps30`, `unitReps360`, `roots30` and `roots360` cover exact finite arithmetic, while `unitRepEquiv` and `squareRootRepEquiv` transport it to the unit groups of ZMod. `ordered30`, `ordered360`, `unordered30`, and `unordered360` certify the counts for **every** unit target. No sorryAx, native evaluation axiom, or custom axioms were reported.

| Modulus | Units | Square targets | Roots per square target | Unordered pairs at square target | At other unit targets |
|---|---:|---|---:|---:|---:|
| 30 | 8 | 1, 19 | 4 | 6 | 4 |
| 360 | 96 | 1, 49, 121, 169, 241, 289 | 16 | 56 | 48 |

For every unit target the ordered count is respectively 8 or 96. The
enumeration of each finite unit set used gcd(a,M)=1, then all ordered
pairs and all pairs with first representative ≤ second representative.
For every target the identity 2·unordered = ordered + roots held.

## PHI-004 – Limits of a fixed projection

The prime 31 and the composite 91 both leave remainder 1 modulo 30.
Knowing the bit length distinguishes these two inputs. The prime 107 and
the composite 77 still agree after adding this information. Both have seven
bits and leave remainder 17 modulo 30.

For every fixed finite set of moduli at least 2, there is a threshold
depending on that set. At **every** bit length from that threshold onward,
some prime and some composite of that length have equal residues for all
the chosen moduli simultaneously. No single threshold works for every set.

For the two moduli 90 and 128 together the exact threshold is **14 bits**.
The [proof and examples](ResidueModelLimits.md#bit-length-and-a-fixed-set-of-moduli)
explain both directions and the limits of this observation model.

**Lean status.** Checked locally in
[`Drafts/FixedResidues.lean`](../Drafts/FixedResidues.lean) with Lean 4.24.0
and the pinned Mathlib revision. The namespace `ProjectPhi.PHI004` contains
`original_phi004`, `phi004_seven_bits`, `finite_moduli`,
`no_uniform_threshold` and `simultaneous_90_128_iff`. The project entry
point prints the axiom dependencies of all nine public theorems in the module.

## Source bindings

Only public mathematical statements and previously summarized findings are
recorded here. The archived arith-spectral-bridge original remains private;
this register does not reproduce its notes or notebooks.

- Historical arith-spectral-bridge snapshot:
  commit 85b802883522d4cf8648fe3992e3f69448be649a
  - notes/conjectures.md, blob f74031f2cfe6de9a1161a9b3c823d71d2da1ec19
  - notebooks/03_primes_mod.ipynb, blob 33c29b01713e137bc0cdc0461b4f8698254f89b2
  - notebooks/04_bridge.ipynb, blob c166ecbc619fcdb37f448c741cc9c497efd374f5
- [MOD360 Atlas snapshot](https://github.com/Waschtl904/mod360-atlas/tree/762e42d0931cba5e56e236c3ceb62dfeed2e1cee)
  - [CLAIMS.md](https://github.com/Waschtl904/mod360-atlas/blob/762e42d0931cba5e56e236c3ceb62dfeed2e1cee/CLAIMS.md),
    M360-001, M360-005/006, M360-014, M360-027:
    blob f078d41cdba2cf886b7797dae4fba60e8aa2ee9e
  - [Shell factorization baseline](https://github.com/Waschtl904/mod360-atlas/blob/762e42d0931cba5e56e236c3ceb62dfeed2e1cee/composites/shell-factorization-baseline.md):
    blob 9eda0864ff31473f1e8e80019b66ce3d63fad4f8

## Next acceptance gates

1. Initial Lean and Mathlib versions are pinned; CI run 1 checked the initial
   drafts. Retain the committed lockfile and recheck each changed revision.
2. Review the PHI-004 check on the proposed revision. The general power-map
   fiber identity remains open, with the Atlas power images as exact reference data.
3. Revisit the earlier candidate-list lower bound only with its original
   quantifiers, input family, and cost model recorded.
4. Keep finite modular identities separate from integer search and from
   claims about general computational complexity.
