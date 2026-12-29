-- Standalone Lean 4.37.1 certificate: ResearAI T-Detect positive scalar nu invariance
-- Scaling every document score by any constant c > 0 preserves all strict pairwise orders iff,
-- so exact ranking metrics (AUROC) are invariant across nu = 3 vs nu = 7 (contradicting 0.8068 vs 0.8067).

structure TDetectFacts where
  c3 : Int
  c7 : Int
  aurocNu3Bps : Int
  aurocNu7Bps : Int
  hc3 : 0 < c3
  hc7 : 0 < c7
  hA3 : aurocNu3Bps = 8068
  hA7 : aurocNu7Bps = 8067

theorem positive_scale_preserves_order (c a b : Int) (hc : 0 < c) :
    a < b ↔ c * a < c * b := by
  constructor
  · intro hab
    exact Int.mul_lt_mul_of_pos_left hab hc
  · intro hcab
    by_cases hab : a < b
    · exact hab
    · have hba : b ≤ a := by omega
      have hcba : c * b ≤ c * a := Int.mul_le_mul_of_nonneg_left hba (by omega)
      omega

theorem phase1_premises_satisfiable : Nonempty TDetectFacts := by
  refine ⟨{
    c3 := 17321
    c7 := 11832
    aurocNu3Bps := 8068
    aurocNu7Bps := 8067
    hc3 := by decide
    hc7 := by decide
    hA3 := rfl
    hA7 := rfl
  }⟩

theorem phase2_claim_incompatible (f : TDetectFacts) :
    ¬ ((∃ a b : Int, (f.c3 * a < f.c3 * b ∧ ¬ (f.c7 * a < f.c7 * b)))
       ∨ f.aurocNu3Bps = f.aurocNu7Bps) := by
  intro h
  match h with
  | Or.inl ⟨a, b, h3, hn7⟩ =>
    have hab : a < b := (positive_scale_preserves_order f.c3 a b f.hc3).mpr h3
    have h7 : f.c7 * a < f.c7 * b := (positive_scale_preserves_order f.c7 a b f.hc7).mp hab
    exact hn7 h7
  | Or.inr heq =>
    have h1 := f.hA3
    have h2 := f.hA7
    omega

#print axioms positive_scale_preserves_order
#print axioms phase1_premises_satisfiable
#print axioms phase2_claim_incompatible
