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

## Bit length and a fixed set of moduli

The numbers 31 and 91 have different bit lengths. A stronger example uses
107 (prime) and 77 = 7 × 11. Both are seven-bit integers with remainder
17 modulo 30.

Fix a finite set $S$ of moduli, each at least 2. For $b \ge 1$, write
$L=2^{b-1}$. The $b$-bit integers lie in $[L,2L)$.
A **collision** at length $b$ means
that a prime $p$ and a composite $c$ in this interval satisfy
$p \equiv c \pmod{m}$ for **every** $m \in S$. The same pair must work
for the whole set. It may change with $b$.

### Why collisions eventually occur

Choose any common multiple $M \ge 2$ of the moduli and a prime $q$ that
does not divide $M$. Whenever $qM \le L$, the following construction works.

1. Bertrand's postulate at $L-1$ gives a prime $p$ with
   $L \le p \le 2L-2$.
2. The Chinese remainder theorem prescribes a single class modulo $qM$
   satisfying $c \equiv p \pmod{M}$ and $c \equiv 0 \pmod{q}$. The interval
   contains at least $qM$ consecutive integers, so it contains a representative.
3. Since $c \ge L \ge qM > q$, the divisor $q$ is proper. Every modulus in
   $S$ divides $M$, so the pair agrees at all the observed residues.

The proof of `finite_moduli` uses twice the product of the moduli as $M$,
which also handles the empty set. Common factors between moduli are allowed.
Once the length condition holds, it continues to hold at every larger bit
length.

The order of choices matters. For any proposed universal threshold $B$,
choose $b=B+2$ and the single modulus $L=2^{b-1}$. On this interval
$n=L+(n \bmod L)$, so equal residues force equal inputs. This proves
`no_uniform_threshold`.

### Exact boundary for the joint observation modulo 90 and 128

Matching both residues is equivalent to matching modulo their least common
multiple, 5760. For bit lengths up to 13 the interval has at most 4096 elements,
so distinct inputs cannot have the same two residues. The next three
lengths have explicit collisions, each with a difference of 5760.

| Bits | Prime | Composite |
| ---: | ---: | ---: |
| 14 | 8219 | 13979 = 7 × 1997 |
| 15 | 16451 | 22211 = 7 × 3173 |
| 16 | 32789 | 38549 = 7 × 5507 |

From 17 bits onward, use $M=5760$ and $q=7$. The prime 7 does not divide
5760 and $7 \cdot 5760=40320 \le 65536=2^{16}$. This proves both
directions of `simultaneous_90_128_iff`.

These collisions limit classifiers whose entire input consists of bit length
and these fixed residues. They give no running-time lower bound for primality
testing or factorization with access to the full input.

## Related reference

The [MOD 360 Atlas](https://github.com/Waschtl904/mod360-atlas), particularly
its CLAIMS registry and multiplicative shell baseline, is an independent
finite-arithmetic reference. Its finite-ring results and integer factor
relations must be distinguished.

## Provenance and status

- Historical origin: arith-spectral-bridge, notes/conjectures.md and
  notebooks/03_primes_mod.ipynb, notebooks/04_bridge.ipynb.
- The mathematical statements above have direct elementary arguments.
- The [claim register](CLAIMS.md) records the Lean status of the individual
  results. The fixed-residue proofs use the existing definition of
  `ProjectPhi.Composite` and the [pinned build procedure](../BOOTSTRAP.md).
- No new experimental results are claimed.
