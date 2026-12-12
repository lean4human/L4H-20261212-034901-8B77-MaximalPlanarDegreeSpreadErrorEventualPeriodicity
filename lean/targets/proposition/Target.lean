import Mathlib

def planarSpreadIsPlanar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ (position : Fin n → ℝ × ℝ)
    (arc : {e : Fin n × Fin n // e.1 < e.2 ∧ G.Adj e.1 e.2} → ℝ → ℝ × ℝ),
    Function.Injective position ∧
      (∀ e,
        ContinuousOn (arc e) (Set.Icc (0 : ℝ) 1) ∧
        Set.InjOn (arc e) (Set.Icc (0 : ℝ) 1) ∧
        arc e 0 = position e.val.1 ∧
        arc e 1 = position e.val.2 ∧
        (∀ t ∈ Set.Ioo (0 : ℝ) 1, ∀ v, arc e t ≠ position v)) ∧
      (∀ e f, e ≠ f →
        Disjoint (arc e '' Set.Ioo (0 : ℝ) 1) (arc f '' Set.Ioo (0 : ℝ) 1))

def planarSpreadIsMaximalPlanar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  planarSpreadIsPlanar G ∧
    ∀ H : SimpleGraph (Fin n), G ≤ H → planarSpreadIsPlanar H → H = G

noncomputable def planarSpreadDegree {n : ℕ} (G : SimpleGraph (Fin n))
    (v : Fin n) : ℕ := by
  classical
  exact ((Finset.univ : Finset (Fin n)).filter (G.Adj v)).card

noncomputable def planarSpreadWindowMaximum {n : ℕ} (G : SimpleGraph (Fin n))
    (k : ℕ) : ℕ := by
  -- A window starting at n or above contains no vertex degrees.
  classical
  exact (Finset.range n).sup fun a =>
    ((Finset.univ : Finset (Fin n)).filter fun v =>
      a ≤ planarSpreadDegree G v ∧ planarSpreadDegree G v ≤ a + k).card

def maximalPlanarSpreadValues (n δ k : ℕ) : Set ℕ :=
  {s | ∃ G : SimpleGraph (Fin n),
    planarSpreadIsMaximalPlanar G ∧
    (∀ v, δ ≤ planarSpreadDegree G v) ∧
    (∃ v, planarSpreadDegree G v = δ) ∧
    planarSpreadWindowMaximum G k = s}

-- The source table gives coefficients for minimum degrees 3, 4 and 5.
def maximalPlanarSpreadCoefficient (δ k : ℕ) : ℚ :=
  match δ, k with
  | 3, 0 => 1 / 7
  | 3, 1 => 1 / 4
  | 3, 2 => 1 / 3
  | 3, 3 => 5 / 12
  | 3, 4 => 7 / 15
  | 3, k =>
      if k ≤ 8 then ((k : ℚ) - 2) / ((k : ℚ) + 1)
      else ((k : ℚ) - 4) / ((k : ℚ) - 2)
  | 4, 0 => 1 / 5
  | 4, 1 => 1 / 3
  | 4, 2 => 4 / 9
  | 4, k => ((k : ℚ) - 1) / ((k : ℚ) + 1)
  | 5, 0 => 1 / 3
  | 5, k => (k : ℚ) / ((k : ℚ) + 1)
  | _, _ => 0

def wishpool_target_prop : Prop :=
  ∀ δ k : ℕ, (δ = 3 ∨ δ = 4 ∨ δ = 5) →
    ∃ N p : ℕ, 0 < p ∧ ∀ n : ℕ, N ≤ n →
      ∃ s t : ℕ,
        IsLeast (maximalPlanarSpreadValues n δ k) s ∧
        IsLeast (maximalPlanarSpreadValues (n + p) δ k) t ∧
        (t : ℚ) - maximalPlanarSpreadCoefficient δ k * ((n + p : ℕ) : ℚ) =
          (s : ℚ) - maximalPlanarSpreadCoefficient δ k * (n : ℚ)
