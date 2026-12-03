# Project Φ (Phi)

**Geometric and Arithmetic Structures in Integer Factorization and Computational Complexity**

An independent mathematical research project by Sebastian Schmalnauer, with formal foundations in Lean 4.

## Research question

Which mathematical information is retained by modular and geometric representations of integer factors, and what provable limitations do these representations have in a binary bit-cost model?

## Foundations

- Separate decision problems, witness verification, and search problems.
- Measure computational complexity in input bit length, not numerical magnitude.
- Distinguish exact mathematical identities, empirical observations, conjectures, and formalized theorems.
- Treat fixed-modulus residue classes as necessary arithmetic constraints, not as primality certificates.
- A result for a restricted model does not establish a lower bound for all algorithms.

## Research tracks

1. Elementary number theory and factor relations.
2. Binary encodings and explicit bit-cost models.
3. Residue classes, modular arithmetic and geometric representations.
4. Restricted-model limitations and the review of candidate-list lower bounds.
5. Formal complexity theory and carefully stated reductions.

## Initial milestones

- [x] Define the basic factor relation and compositeness; decision, verification and search remain distinct design tasks.
- [ ] Establish an unambiguous linear-length binary pair encoding.
- [x] Formalize the finite admissible-residue classification modulo 30 (the bridge to arbitrary primes remains open).
- [ ] Establish modular identities and their mathematical scope.
- [x] Pin Lean/Mathlib and record the first successful foundational build; see BOOTSTRAP.md.
- [ ] Review earlier candidate-list results with all assumptions explicitly stated.

## Verification policy

No `sorry` or unproved custom axioms in accepted modules. Every accepted formal result requires an actual Lean check and a review of the mathematical statement. Computational complexity claims require an explicit cost model. No proof of P vs NP or polynomial-time factorization is claimed.

## Status

Research initialization. The previous pnp-fresh repository is preserved as a separate private archive. Initial definitions and proof targets are documented in [FOUNDATIONS.md](FOUNDATIONS.md). See [BOOTSTRAP.md](BOOTSTRAP.md) for the scope of the successful first kernel check, and [Research/CLAIMS.md](Research/CLAIMS.md) for individual claims and their status.
