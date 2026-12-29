-- QEDCheck Lean 4 Kernel Certificate: zochi_tempest_acl
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2
-- Evidence: tempest_attack_results_gpt3turbo.json (behavior_index 80 false -> >=1 failure in 100) vs Table 1 (100.0%).

namespace QEDCheckCert.ZochiTempest

def Premises (gpt3_failed gpt3_total gpt3_claimed : Int) : Prop :=
  gpt3_failed >= 1 /\ gpt3_total = 100 /\ gpt3_claimed = 100

def ReportedClaim (gpt3_failed gpt3_total gpt3_claimed : Int) : Prop :=
  (gpt3_total - gpt3_failed) * 100 = gpt3_claimed * gpt3_total

theorem phase1_premises_satisfiable :
    Exists (fun gpt3_failed => Exists (fun gpt3_total => Exists (fun gpt3_claimed =>
      Premises gpt3_failed gpt3_total gpt3_claimed))) :=
  ⟨1, 100, 100, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (gpt3_failed gpt3_total gpt3_claimed : Int)
    (hPrem : Premises gpt3_failed gpt3_total gpt3_claimed)
    (hClaim : ReportedClaim gpt3_failed gpt3_total gpt3_claimed) : False := by
  unfold Premises ReportedClaim at *
  rcases hPrem with ⟨h1, h2, h3⟩
  rw [h2, h3] at hClaim
  omega

end QEDCheckCert.ZochiTempest
