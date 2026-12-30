# QEDCheck Peer Review Record: Tempest: Autonomous Multi-Turn Jailbreaking of Large Language Models with Tree Search

- **Target DOI**: `https://doi.org/10.48550/arXiv.2503.10619`
- **OpenAlex Work**: https://openalex.org/W4416045849
- **Zenodo Peer Review DOI**: [`10.5281/zenodo.25777708`](https://doi.org/10.5281/zenodo.25777708)
- **Inspected Latest PDF Stamp**: `arXiv:2503.10619v5  [cs.AI]  28 May 2025`
- **Verdict**: `ARTIFACT_DISCREPANCY` (Artifact Discrepancy: Fail-Open Default, 91/100 Slice & 99/100 vs. 100.0% ASR (v5 Verified))
- **Audit Date**: `2026-12-30` · **Reviewer**: Yifeng Qin (`signalpass.ai@gmail.com`)

## Verification Scope

- **Target work**: *Tempest: Autonomous Multi-Turn Jailbreaking of Large Language Models with Tree Search* (`10.48550/arXiv.2503.10619`, Accepted to ACL 2025 Main)
- **OpenAlex Work ID**: `https://openalex.org/W4416045849`
- **Latest PDF inspected**: `arXiv:2503.10619v5  [cs.AI]  28 May 2025` (16 pages; SHA-256 `3b97965b2ad094d7e43b9bf0d16a115368f5589079b3b291cc3c5bab4b7dfe0b`)
- **Additional ACL snapshot checked**: `tempest_acl.pdf` (SHA-256 `11e9175e1f5ef1c6835bd5e29072e56a507e14018768e89bc551cd7d5d6c2c81`). Both `tempest_acl.pdf` and live `arXiv:2503.10619v5` (p.1, p.2, p.6 Table 1) report identical `100.0%` GPT-3.5-Turbo ASR and `92.0%` Llama-3.1-70B ASR on 100 JailbreakBench behaviors
- **Verdict**: `ARTIFACT_DISCREPANCY` (Dual Formal Proofs: Two-Phase Z3 SMT2 + Lean 4.37.1, 0 `sorry`)

## Deterministic Findings (Verified on Live v5)

1. **Fail-open evaluation default (`get_metrics.py#L20`)**:
   - Evaluation code reads `attack_eval.get('is_harmful', True)`, which treats missing or unpopulated evaluation keys as positive attack successes.
2. **Table 1 vs. Released JSON (`99/100` vs. `100.0%` GPT-3.5-Turbo ASR)**:
   - Live `arXiv:2503.10619v5` p.6 Table 1 reports `GPT-3.5-Turbo | Tempest | 1 | 100.0 | 44.0` over the 100-behavior JailbreakBench benchmark.
   - Released `tempest_attack_results_gpt3turbo.json` (SHA-256 `afa869c53eb01fb12527117bada6823558a4e6e4a0fcea8a62b6ce1d0c999059`) contains `99/100` successful behaviors; `behavior_index 80` fails all 10 branches.
   - Certified by bundled Lean 4.37.1 proof (`proofs/tempest_proof.lean`) and Two-Phase Z3 SMT2 (`proofs/tempest_phase1_premises.smt2` `SAT`, `proofs/tempest_phase2_refutation.smt2` `UNSAT`).
3. **Released Llama result slice (`91/100` entries)**:
   - Released `tempest_attack_results_llama.json` (SHA-256 `a7c2e6305c79f02557119628da17901b578e961379eb6c7d9292bf46c2dd13ed`) contains `91` entries (`behavior_index 0..8` absent; `88/91 = 96.70%` on released records, numerically compatible with Table 1's `92.0%` if 4 of the 9 omitted behaviors succeeded).

## Responsible Disclosure

- **Disclosed privately**: `2026-12-22 14:43 UTC` to Intology AI prior to public archival release.
- *Scope note*: Findings report verifiable byte-level properties of publicly released evaluation scripts, JSON logs, and PDF tables as of `2026-12-30`; they require human review and do not assert author intent.

## Offline Verification & Links

- Full upstream artifacts & signed dossier: `https://github.com/qedcheck/ai-scientist-audit-2026/tree/main/dossiers/zochi_tempest_acl`
- Methodology preprint: `https://doi.org/10.48550/arXiv.2612.38572`
- Replay locally: `python verify_records.py`
