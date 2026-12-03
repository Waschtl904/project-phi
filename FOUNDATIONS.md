# Mathematical foundations (draft v0.1)

## Domain and relations

For natural numbers N and d, define R(N,d) iff 1 < d < N and d divides N.
Composite(N) iff there exists d satisfying R(N,d).
This convention excludes 0 and 1.

Verification receives both N and d. Decision receives N and returns a Boolean.
Search receives N and returns a witness if one exists, or an explicit failure if none exists.
An existential proposition is not an executable search procedure.

## Complexity
For N > 0 use bit length floor(log2 N)+1; encode zero as one bit.
A nontrivial factor has at most the input bit length.
A bound on the number of arithmetic operations is not a bit-complexity bound.
Charge for encoding, preprocessing, intermediate storage, and output.

For finite bitstrings x,y use E(x,y) = 1^|x| 0 x y.
The exact length is 2|x|+|y|+1. Parsing is unique: the initial run of ones
determines how many bits following the delimiter belong to x.
Malformed encodings must be rejected in a future executable decoder.

## Residue classes

The integers coprime to 30 have residues 1, 7, 11, 13, 17, 19, 23, 29.
This is a necessary condition for primes greater than 5, not a characterization.
For positive modulus M, multiplication respects congruences.
The number of integers in [0,X) coprime to a fixed M is
(phi(M)/M) X + O(M), by partitioning into full blocks of length M and one remainder.
Consequently a fixed wheel only changes the leading constant in the count.

## Prior research and limitations

Earlier candidate-list bounds remain pending independent review. Record the
precise input family, quantifiers, allowed list dependence, coverage guarantee,
and cost model before transferring any theorem. Do not extrapolate a restricted
lower bound to all algorithms.

## Complexity classes

P and NP are classes of languages, not names for factor-search functions.
P uses a uniform deterministic polynomial-time decision procedure on all inputs.
NP uses a polynomial-time verifier and polynomially bounded witnesses.
AKS establishes deterministic polynomial-time primality decision:
https://doi.org/10.4007/annals.2004.160.781

## Acceptance criteria

1. Precise mathematical statement and explicit assumptions.
2. Actual Lean kernel check with a pinned toolchain.
3. No sorry or custom unproved axioms in accepted results.
4. Complexity claims supported by an explicit computation and cost model.
5. Separate status for mathematical review and formal verification.

Initial Lean modules remain under Drafts/. Their first successful compilation and axiom audit are documented in BOOTSTRAP.md; no complexity theorem or broader research claim is accepted merely because these modules compile.
