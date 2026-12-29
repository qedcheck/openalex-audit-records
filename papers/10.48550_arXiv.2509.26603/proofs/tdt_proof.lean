-- Standalone Lean 4.37.1 certificate: ResearAI TDT 1D Gaussian KDE permutation invariance
-- Passing token discrepancies to 1D KDE produces an order-symmetric sum over values,
-- destroying token position information before pywt.cwt runs.

def kdeSum (k : Int -> Int -> Int) (t x1 x2 : Int) : Int :=
  k t x1 + k t x2

theorem kde_swap_invariant (k : Int -> Int -> Int) (t x1 x2 : Int) :
    kdeSum k t x1 x2 = kdeSum k t x2 x1 := by
  unfold kdeSum
  exact Int.add_comm (k t x1) (k t x2)

theorem phase1_premises_satisfiable :
    ∃ (k : Int -> Int -> Int) (t x1 x2 : Int), x1 ≠ x2 ∧ kdeSum k t x1 x2 = kdeSum k t x2 x1 := by
  refine ⟨fun _ y => y, 0, 1, 5, by decide, ?_⟩
  exact kde_swap_invariant (fun _ y => y) 0 1 5

theorem phase2_claim_incompatible :
    ¬ (∃ (k : Int -> Int -> Int) (t x1 x2 : Int), x1 ≠ x2 ∧ kdeSum k t x1 x2 ≠ kdeSum k t x2 x1) := by
  intro ⟨k, t, x1, x2, _, hne⟩
  exact hne (kde_swap_invariant k t x1 x2)

#print axioms kde_swap_invariant
#print axioms phase1_premises_satisfiable
#print axioms phase2_claim_incompatible
