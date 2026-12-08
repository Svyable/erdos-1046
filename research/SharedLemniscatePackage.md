# Shared lemniscate package — design note (1046 / 1047 / 114)

Read `~/workspace/erdos-cook/erdos-114-scope/` (README, Challenge, Solution)
before building any of this. The three problems share one body of lemniscate
infrastructure; building it three times (or once per fc file) is the failure
mode to avoid. The fc files currently each define their own copies of the
basic definitions — that duplication is itself a reason for a shared module.

## Duplication already present upstream

- `FormalConjectures/ErdosProblems/1046.lean` defines `lemniscate` /
  `closedLemniscate`.
- `FormalConjectures/ErdosProblems/1047.lean` defines its own `sublevelSet` /
  `strictSublevelSet` (the same sets as 1046's `closedLemniscate` /
  `lemniscate`, at a general level `c`) plus `componentsIn`.
- `FormalConjectures/ErdosProblems/114.lean` defines `lemniscate` /
  `lemniscateLength` itself.
- A shared home for these would be `FormalConjecturesForMathlib/` (which must
  contain no `sorry`), with the problem files importing it. Note the fc
  AGENTS.md rule: problem files normally import only `FormalConjecturesUtil`,
  so landing a shared module needs a maintainer conversation, not a drive-by.

## Lemmas to share, by layer

### Layer 0 — definitions (one home, all three problems)

- `lemniscate f = {z | ‖f.eval z‖ < 1}` (open), `closedLemniscate f`
  (`≤ 1`), and the level set `{z | ‖f.eval z‖ = 1}` (114's object).
- `lemniscateLength p = μH[1] (lemniscate p)` (114).

### Layer 1 — elementary topology (1046 §1; needed by all three)

- `isOpen_lemniscate`, `isClosed_closedLemniscate` (continuity of `eval`).
- `root_mem_lemniscate`, `root_mem_closedLemniscate` (zeros are in the sets).
- `isBounded_closedLemniscate`, `isCompact_closedLemniscate` for monic
  `f`, degree ≥ 1 (monic polynomials are proper: `‖f(z)‖ → ∞`).
- `nonempty_closedLemniscate` (a root exists; ℂ algebraically closed).
- Preimage-of-compact-is-compact for monic polynomials (generalizes the above).

### Layer 2 — connectedness / component counting (1046 first lemma; 1047 core; 114 extremal step)

- **Connectedness characterization** (1046 first lemma, `Challenge.lean`):
  `IsConnected (lemniscate f) ↔ ∀ z, f.derivative.eval z = 0 → z ∈ lemniscate f`.
- **Component count**: the components of `{z : |f(z)| < c}` are counted by
  critical values — each component contains a zero of `f`, and components
  merge exactly at critical points. 1047 needs the count (Pommerenke's family
  has 2 components, Goodman's has 3, one non-convex); 114's Eremenko–Hayman
  step needs "some extremal has connected `E(p)` containing all critical
  points". This layer is the argument-principle / Riemann–Hurwitz machinery:
  `f : E → disc` as a branched cover, monodromy around critical values.
- **Non-convexity witness** (1047): two points in a component whose segment
  leaves it — needs explicit points, not just counting.

### Layer 3 — measure / length of level sets (114 core; 1047 secondary)

- 1-dim Hausdorff measure of `{z : |f(z)| = 1}`: finiteness, continuity in
  coefficients (needed for 114's maximizer existence), the beta-function
  closed form `ℓ(z^n − 1) = 2^{1/n}·B(1/2, 1/(2n))`.
- Isometry-invariance of Hausdorff measure (already in Mathlib, used by the
  114 `n = 1` proof).

### Layer 4 — logarithmic capacity / potential theory (1046 diameter; 114 (b) core)

- `feketeDiameter`, `logCapacity` (scaffolded in `Solution.lean` §2).
- `logCapacity_closedLemniscate_eq_one` (Ransford Thm 5.2.5).
- Pólya: `logCapacity K ≤ ediam K / 2` for compact `K`.
- Cartan's lemma, convex-hull perimeter bound (114's Eremenko–Hayman core
  also needs these — same module).
- This layer is the long pole for both 1046-diameter and 114-`n = 2`; it
  should be built once, as its own development, not inside a problem file.

## What 1046 does NOT share with 1047/114

- The plby proof of the 1046 main/centroid theorems (projection-of-roots
  product bound, `projection_sub_centroid_le_two`) is an *upper* bound
  machine (disc containment, width ≤ 4). The diameter variant needs a *lower*
  bound and does not reuse it. Do not try to force the diameter out of the
  centroid proof.
- The capacity layer is needed by 1046-diameter and 114-(b), but NOT by
  1047 (explicit counterexamples are elementary once component counting exists).

## Suggested build order for the package

1. Layer 0 + Layer 1 (days; all existing Mathlib).
2. Layer 2 component counting (weeks; the hard shared core — unlocks 1047
   fully and the 1046 first lemma).
3. Layer 3 (weeks; unlocks 114's maximizer machinery).
4. Layer 4 capacity (multi-week; unlocks 1046-diameter and 114-(b)).

1046-diameter itself is step 4's first consumer, not a step-1 burner.
