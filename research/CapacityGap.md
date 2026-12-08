# Erdős 1046 diameter — the capacity gap

## The claim

For monic `f : ℂ[X]` of degree `n ≥ 1`, the closed lemniscate
`K = {z : |f(z)| ≤ 1}` has diameter at least 2. Connectedness is NOT needed.
(Proved in the literature; the fc file's own docstring gives the argument.)

## The documented proof (fc docstring)

1. `cap(K) = 1`: the closed lemniscate of a monic polynomial has logarithmic
   capacity 1 — Ransford, *Potential Theory in the Complex Plane*, Thm 5.2.5.
   The Green function of `ℂ ∖ K` with pole at ∞ is `(1/n)·log|f|`, and
   `cap = exp(−lim_{z→∞} (g(z) − log|z|)) = 1` since `f` is monic.
2. Pólya [Po28]: `cap(E) ≤ diam(E) / 2` for every compact `E ⊆ ℂ`
   (see BPS02, (1.2)).
3. Hence `2 = 2·cap(K) ≤ diam(K)`.

## What is missing in Mathlib (verified 2026-12-07)

Grep over the fc clone's Mathlib checkout (v4.33.1): no logarithmic capacity,
no transfinite diameter, no Fekete points (the two "Fekete" hits are Fekete's
lemma for subadditive sequences — unrelated), no Green function / equilibrium
measure, no Chebyshev constant, no lemniscate API at all. A web search for a
Lean formalization of logarithmic capacity / transfinite diameter returns
nothing relevant (only information-theoretic "capacity", unrelated).

So steps (1)–(2) above are a from-scratch potential-theory development:
Fekete diameters, their monotonicity and limit, equivalence with the
Green-function / energy definitions of capacity, the capacity of a lemniscate,
and Pólya's inequality. That is a multi-week project, not a burner-day task.

## Why no fixed-degree elementary shortcut exists

The natural elementary attempt — bound the diameter via the Vandermonde
product of the `n` roots of `f(z) = c` for a well-chosen `|c| = 1` — provably
falls short for `n ≥ 3`, which is why the limit (capacity) is genuinely needed:

- `Disc(f − c) = (−1)^{n(n−1)/2} · n^n · ∏_{j=1}^{n−1} (f(ζ_j) − c)`, where the
  `ζ_j` are the critical points (roots of `f'`). Hence
  `|Disc(f − c)| = n^n · ∏_j |f(ζ_j) − c|`.
- Jensen's formula: the average of `log|f(ζ_j) − c|` over `|c| = 1` is
  `log⁺|f(ζ_j)| ≥ 0`. So the average of `log|Disc(f − c)|` over the circle is
  `≥ n·log n`, and some `c` with `|c| = 1` has `|Disc(f − c)| ≥ n^n`.
- For the roots `z_1, …, z_n` of `f(z) = c` (all in `K`):
  `∏_{i<j} |z_i − z_j| = |Disc(f − c)|^{1/2} ≥ n^{n/2}`, so the largest pair
  satisfies `max_{i<j} |z_i − z_j| ≥ n^{1/(n−1)}`.
- That bound is `2` for `n = 2`, but `√3 ≈ 1.73` for `n = 3`, `∛4 ≈ 1.59`
  for `n = 4`, and `→ 1` as `n → ∞`. Using `m` levels `f(z) = e^{2πik/m}`
  instead gives `(mn)^{1/(mn−1)} → 1`. Fixed finite point configurations
  cannot see the factor 2; it comes from Pólya's inequality, i.e. from the
  limit over all `m` (the transfinite diameter) plus the Chebyshev-polynomial
  comparison. There is no known way to get `diam ≥ 2` without passing through
  capacity (or an equivalent limit).

## Consequence for the scan ranking

The scan ranked 1046 `(a*) clean classical statement`. The *statement* is
clean and classical; the *formalization* is not short: the diameter variant
is blocked on the capacity development above. Recommended re-rank:
long-horizon, behind the shared lemniscate package. The shippable near-term
pieces are the elementary topology in `Solution.lean` §1 and the
connectedness characterization (first lemma in `Challenge.lean`), which feed
the shared package and the 1047 component work.

## References

- [EHP58] Erdős–Herzog–Piranian, *Metric properties of polynomials*,
  J. Analyse Math. (1958), 125–148.
- [Po59] Pommerenke, *On some problems by Erdős, Herzog and Piranian*,
  Michigan Math. J. (1959), 221–225.
- [Po28] Pólya, *Beitrag zur Verallgemeinerung des Verzerrungssatzes…* (1928).
- [BPS02] Barnard–Pearce–Solynin, *An isoperimetric inequality for
  logarithmic capacity*, Ann. Acad. Sci. Fenn. Math. (2002), 419–436.
- [Ra95] Ransford, *Potential Theory in the Complex Plane*, LMS Student
  Texts 28, Cambridge Univ. Press (1995), Thm 5.2.5.
