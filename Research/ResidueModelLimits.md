# Historical research transfer: finite residue models

Date: 2026-12-03

## Scope

This is an elementary mathematical review of selected ideas in the earlier
arith-spectral-bridge research notebooks, not a claim of novelty or an
algorithmic breakthrough. The original repository is preserved in the archive.

## Uniform fibers of multiplication

Let M be a positive modulus, and let U_M be the finite group of units of
Z/MZ. Fix s in U_M. There are exactly |U_M| = phi(M) ordered pairs (a,b) in
U_M × U_M for which ab = s.

Proof: For each a in U_M, let b = a^{-1}s. This is the unique such b since
multiplication by a is bijective. Conversely, any solution has that form.
Thus the map a -> (a,a^{-1}s) is a bijection between U_M and the solution set.

For M=30 this gives exactly eight ordered pairs for each unit target,
correcting the earlier conjecture of nonuniform ordered multiplicities.

This statement concerns formal residue pairs, not a probability distribution
over integer factors. It neither proves a lower bound for arbitrary algorithms
nor identifies actual factors.

## Information loss under fixed residue projections

If an invariant has the form I(N)=F(N mod M), then equal residues necessarily
give equal invariants. For example 31 and 91 are both 1 modulo 30, while
31 is prime and 91 is composite. No decision based solely on that invariant
at this fixed modulus distinguishes the two inputs. The argument does not
cover methods using other information or varying moduli.

## Related reference

The [MOD 360 Atlas](https://github.com/Waschtl904/mod360-atlas), particularly
its CLAIMS registry and multiplicative shell baseline, is an independent
finite-arithmetic reference. Its finite-ring results and integer factor
relations must be distinguished.

## Provenance and status

- Historical origin: arith-spectral-bridge, notes/conjectures.md and
  notebooks/03_primes_mod.ipynb, notebooks/04_bridge.ipynb.
- The mathematical statements above have direct elementary arguments.
- No Lean formalization or kernel check is claimed.
- No new experimental results are claimed.
