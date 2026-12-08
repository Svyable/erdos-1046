# Erdős 1046 — diameter variant (Attacker 1046)

## One line

If the closed lemniscate `{z : |f(z)| ≤ 1}` of a monic `f` is connected, its
diameter is at least 2.

## Verdict: SCAFFOLDED, not proved — blocked on logarithmic capacity

- **Status verified firsthand, 2026-12-07:**
  - erdosproblems.com/1046: solved (EHP58; Pommerenke [Po59] disc-radius-2
    containment, centre at the root centroid). Problem page states
    connectedness ⟺ the lemniscate contains all zeros of `f'`.
  - Upstream `FormalConjectures/ErdosProblems/1046.lean` (live, via `gh api`)
    is **byte-identical** to the fc clone's copy at commit `599cfdfc` — upstream
    has not moved on this file. The `diameter` variant is still a `sorry`.
  - Main + centroid variants still carry `formal_proof` links to
    `plby/lean-proofs` commit `8822f7d…` — verified the file exists there
    (14,445 bytes), has **0 sorries**, and proves `erdos_1046` at line 329
    (centroid bound at line 321). **Do not duplicate.**
  - The fc diameter statement matches the problem page (EHP58's question as
    recorded there; the fc docstring notes connectedness is not needed).
- **Novelty: NONE — and none claimed.** This is a formalization of a known
  classical result (EHP58 / Pommerenke / Pólya / Ransford). The shippable
  form is an fc PR replacing the `diameter` sorry with a proof; per fc
  AGENTS.md a `research solved` proof needs a Palomar `formal_proof` link
  first (create a Palomar entry, then link it — no submission without Sven's
  tap).
- **Blocker (honest):** the diameter proof needs logarithmic capacity, which
  does not exist in Mathlib (verified by grep over the fc clone's Mathlib
  checkout and by web search — no Lean formalization of logarithmic
  capacity / transfinite diameter exists). The scan's `(a*)` ranking
  understates the formalization cost: the statement is clean, the proof is
  classical, but the Lean infrastructure is a multi-week potential-theory
  development. See `research/CapacityGap.md` — including a computation
  showing why no fixed-degree elementary shortcut can give the factor 2
  (the `n`-point Fekete bound is `n^{1/(n−1)}`: 2 for `n = 2`, `√3` for
  `n = 3`, `→ 1`).
- **What is shippable near-term:** the elementary topology (`Solution.lean`
  §1) and the connectedness characterization (first lemma in `Challenge.lean`),
  which feed the shared lemniscate package — see
  `research/SharedLemniscatePackage.md`.

## Files

- `Challenge.lean` — exact fc definitions + diameter statement (verbatim)
  and the first lemma (connectedness ⟺ contains all zeros of `f'`), sorry-marked.
- `Solution.lean` — proof architecture as sorry-marked lemmas: §1 elementary
  topology (two lemmas written as genuine proof attempts — see build note),
  §2 Fekete diameter / log capacity / Pólya (the blocker), §3–4 assembly.
- `Erdos1046.lean`, `lakefile.toml`, `lean-toolchain` — Palomar-style package,
  v4.35.0-rc2 (mirrors the 114/1204 scaffolds).
- `research/CapacityGap.md` — why capacity is needed and why no shortcut exists.
- `research/SharedLemniscatePackage.md` — which lemmas 1046/1047/114 share,
  in layers, with a suggested build order.

## Build note

No v4.35.0-rc2 Mathlib build existed on this machine at task start — the fc
clone's prebuilt Mathlib is v4.33.1. During the task a v4.35.0-rc2 Mathlib
build was found under `~/workspace/erdos-cook/erdos-514/.lake/packages/`
(shared `LEAN_PATH` in `/tmp/leanpath.txt`), so the check below targets the
right toolchain after all. **No build is claimed:** the cell is saturated
(load 13–23 on 1.5 shared CPUs; the check's lean process gets ~2% CPU),
so elaboration is still in flight. Two attempts were made:
(1) full `import Mathlib` under the v4.33.1 toolchain — killed after ~10 min
with 9s CPU (starved, wrong toolchain anyway); (2) narrow-import copies in
`/tmp/1046check2/` under v4.35.0-rc2 with the shared `LEAN_PATH` — left
running in background (script `/tmp/lean1046b-check.sh`, log
`/tmp/lean1046b.log`, oleans to `/tmp/1046build2/`). **Written, not
Lean-checked.** CI remains the checker for the target toolchain; a follow-up
only needs to read `/tmp/lean1046b.log`.

- Elaboration check (v4.35.0-rc2, narrow imports): _in flight, not finished._
