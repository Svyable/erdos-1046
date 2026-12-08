module

/-
  Erdős 1046 — solution skeleton. Sorry-marked TODOs only; nothing ships
  uncertified. Proof architecture (see research/CapacityGap.md):

  (1) elementary topology of the closed lemniscate (closed, compact for
      deg ≥ 1, contains the roots) — provable with existing Mathlib;
  (2) logarithmic capacity: cap = 1 for monic f (Green function (1/n)·log|f|);
  (3) Pólya: cap(E) ≤ ediam(E)/2 for compact E;
  (4) assemble: 2 = 2·cap ≤ ediam.

  Steps (2)–(3) are the missing potential-theory development and the blocker
  for this variant. Step (1) and the connectedness characterization in
  Challenge.lean are the shippable near-term pieces; they feed the shared
  lemniscate package (research/SharedLemniscatePackage.md).
-/

public import Mathlib
public import Challenge

open Polynomial Metric

namespace Erdos1046Scope

/-! ### (1) Elementary topology of the closed lemniscate -/

/-- The closed lemniscate is closed: preimage of `Iic 1` under a continuous map. -/
theorem isClosed_closedLemniscate (f : ℂ[X]) : IsClosed (closedLemniscate f) := by
  have hcont : Continuous fun z : ℂ => ‖f.eval z‖ := by fun_prop
  exact isClosed_le hcont continuous_const

/-- Every root of f lies in the closed lemniscate (f vanishes there). -/
theorem root_mem_closedLemniscate {f : ℂ[X]} (hf : f.Monic) {r : ℂ} (hr : r ∈ f.roots) :
    r ∈ closedLemniscate f := by
  have h0 : f.eval r = 0 := (Polynomial.mem_roots hf.ne_zero).mp hr
  simp [closedLemniscate, h0]

/-- For monic f of degree ≥ 1 the closed lemniscate is bounded: a monic
    polynomial is proper, ‖f(z)‖ → ∞ as ‖z‖ → ∞. (Mathlib name for the
    tendsto lemma TBD — confirm before filling this in.) -/
theorem isBounded_closedLemniscate (f : ℂ[X]) (hf : f.Monic) (hn : 1 ≤ f.natDegree) :
    Bornology.IsBounded (closedLemniscate f) := by
  sorry

/-- Closed + bounded in ℂ, for monic f of degree ≥ 1. -/
theorem isCompact_closedLemniscate (f : ℂ[X]) (hf : f.Monic) (hn : 1 ≤ f.natDegree) :
    IsCompact (closedLemniscate f) := by
  sorry

/-- The closed lemniscate is nonempty for monic f of degree ≥ 1 (it contains
    a root of f; ℂ is algebraically closed). -/
theorem nonempty_closedLemniscate (f : ℂ[X]) (hf : f.Monic) (hn : 1 ≤ f.natDegree) :
    (closedLemniscate f).Nonempty := by
  sorry

/-! ### (2)–(3) Logarithmic capacity (the blocker) -/

/-- Fekete m-diameter: the maximal Vandermonde product over m-tuples in K,
    normalized to a per-pair geometric mean. `δ_m(K) ↓ cap(K)`. -/
noncomputable def feketeDiameter (K : Set ℂ) (m : ℕ) : ℝ :=
  sSup ((fun z : Fin m → ℂ =>
    (∏ p ∈ Finset.univ.filter (fun p : Fin m × Fin m => p.1 < p.2),
      ‖z p.1 - z p.2‖) ^ ((2 : ℝ) / (m * (m - 1)))) '' {z | ∀ i, z i ∈ K})

/-- Logarithmic capacity, as the infimum (= limit, the Fekete diameters
    decrease) of the Fekete diameters. -/
noncomputable def logCapacity (K : Set ℂ) : ℝ :=
  sInf (Set.range fun m => feketeDiameter K (m + 2))

/-- Ransford, Thm 5.2.5: the closed lemniscate of a monic f of degree n ≥ 1
    has logarithmic capacity 1. Proof route: the Green function of ℂ ∖ K
    with pole at ∞ is (1/n)·log|f|; capacity is exp(−lim_{z→∞} (g(z) − log|z|))
    = 1 since f is monic. Alternative elementary route via Fekete/Jensen
    discriminant averaging — see research/CapacityGap.md. -/
theorem logCapacity_closedLemniscate_eq_one (f : ℂ[X]) (hf : f.Monic)
    (hn : 1 ≤ f.natDegree) : logCapacity (closedLemniscate f) = 1 := by
  sorry

/-- Pólya [Po28], cf. BPS02 (1.2): cap(E) ≤ diam(E)/2 for compact E. -/
theorem logCapacity_le_ediam_div_two (K : Set ℂ) (hK : K.Nonempty) (hKc : IsCompact K) :
    logCapacity K ≤ (Metric.ediam K).toReal / 2 := by
  sorry

/-! ### (4) Assembly -/

/-- Assemble the capacity facts: 2 = 2·cap(K) ≤ ediam(K). Connectedness is
    unused — the capacity argument does not need it; the fc statement keeps
    the hypothesis. -/
theorem diameter_ge_two_of_capacity (f : ℂ[X]) (hf : f.Monic) (hn : 1 ≤ f.natDegree) :
    2 ≤ Metric.ediam (closedLemniscate f) := by
  sorry

/-- Glue: the fc statement follows — degree 0 is the degenerate case f = 1,
    where the closed lemniscate is all of ℂ and ediam = ⊤; degree ≥ 1 is the
    capacity route above. -/
theorem erdos_1046_variants_diameter (f : ℂ[X]) (hf : f.Monic)
    (_hconn : IsConnected (closedLemniscate f)) :
    2 ≤ Metric.ediam (closedLemniscate f) := by
  sorry

end Erdos1046Scope
