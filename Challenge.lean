module

/-
  Erdős 1046 — diameter variant scope scaffold (expansion scan, 2026-12-07; NOT a repo).

  Problem (erdosproblems.com/1046, [EHP58]): let f be monic, E = {z : |f(z)| < 1}.
  Main + centroid variants are already PROVED upstream in plby — do NOT duplicate
  them. The `diameter` variant is the unlinked sorry and is the target here.

  The diameter bound needs logarithmic capacity, which is NOT in Mathlib — see
  research/CapacityGap.md. Connectedness is NOT needed for the diameter
  (fc docstring); the first lemma below is the connectedness characterization
  stated on the problem page, shared with the 1047/114 lemniscate package.

  Definitions + diameter statement copied verbatim from
  FormalConjectures/ErdosProblems/1046.lean (fc clone, commit 599cfdfc;
  verified byte-identical to upstream google-deepmind/formal-conjectures
  on 2026-12-07). All theorems are sorry-marked TODOs. Nothing proved here.
-/

public import Mathlib

open Polynomial Metric

namespace Erdos1046Scope

/-- The open unit lemniscate E = {z : |f(z)| < 1} of a complex polynomial. -/
def lemniscate (f : ℂ[X]) : Set ℂ := {z | ‖f.eval z‖ < 1}

/-- The closed unit lemniscate {z : |f(z)| ≤ 1} of a complex polynomial. -/
def closedLemniscate (f : ℂ[X]) : Set ℂ := {z | ‖f.eval z‖ ≤ 1}

/-- FIRST LEMMA (EHP58; stated on the problem page): the open lemniscate is
    connected iff it contains every zero of f' (every critical point).
    Proof route: each component of {|f| < 1} contains a zero of f, and two
    components merge exactly at a critical point with |f| < 1 (argument
    principle / Riemann–Hurwitz component count). This is the shared
    component-counting machinery for 1046/1047/114 — see
    research/SharedLemniscatePackage.md. -/
theorem isConnected_lemniscate_iff_forall_deriv_root (f : ℂ[X]) (hf : f.Monic) :
    IsConnected (lemniscate f) ↔ ∀ z : ℂ, f.derivative.eval z = 0 → z ∈ lemniscate f := by
  sorry

/-- TARGET (fc `erdos_1046.variants.diameter`, verbatim statement): if the
    closed lemniscate of a monic f is connected, its diameter is at least 2.
    Connectedness is not needed: for monic f of degree n ≥ 1 the closed
    lemniscate has logarithmic capacity 1 (Ransford, Thm 5.2.5) and Pólya
    [Po28] gives cap(E) ≤ diam(E)/2. The capacity infrastructure does not
    exist in Mathlib — this is the blocker (research/CapacityGap.md). -/
theorem erdos_1046_variants_diameter :
    ∀ f : ℂ[X], f.Monic → IsConnected (closedLemniscate f) →
      2 ≤ Metric.ediam (closedLemniscate f) := by
  sorry

end Erdos1046Scope
