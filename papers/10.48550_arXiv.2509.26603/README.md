# QEDCheck Peer Review Record: DeepScientist: Advancing Frontier-Pushing Scientific Findings Progressively

- **Target DOI**: `https://doi.org/10.48550/arXiv.2509.26603`
- **OpenAlex Work**: https://openalex.org/W7084099156
- **Zenodo Peer Review DOI**: [`10.5281/zenodo.25777692`](https://doi.org/10.5281/zenodo.25777692)
- **Inspected Latest PDF Stamp**: `ICLR 2026 publishedVersion (57pp) & arXiv:2509.26603v1 [cs.CL] 30 Sep 2025 (19pp)`
- **Verdict**: `ARTIFACT_DISCREPANCY_AUTHOR_CONFIRMED` (Artifact Discrepancy: Lean 4 & Z3 Proved (Confirmed by Authors 2026-12-23))
- **Audit Date**: `2026-12-30` · **Reviewer**: Yifeng Qin (`signalpass.ai@gmail.com`)

## Verification Scope

- **Target work**: *DeepScientist: Advancing Frontier-Pushing Scientific Findings Progressively* (`10.48550/arXiv.2509.26603`, published at ICLR 2026)
- **OpenAlex Work ID**: `https://openalex.org/W7084099156`
- **Published ICLR 2026 PDF inspected (primary source of Table 6 & TDT Sec. 3.1)**:
  - URL: `https://proceedings.iclr.cc/paper_files/paper/2026/file/4f64494ecc3442f1c9261baa036378bc-Paper-Conference.pdf`
  - Pages: `57` · SHA-256: `d58fe89290c918a71656971099b313bcd6420181665482c85184980868783372`
  - Exact cited locations: **p.42** (`T-Detect` Table 4 Student-t normalization ablation & Table 6 `nu` hyperparameter sensitivity `0.8068` vs. `0.8067`) and **p.50** (`TDT` Sec. 3.1 Gaussian KDE step before Sec. 3.2 CWT)
- **arXiv preprint PDF also inspected**: `arXiv:2509.26603v1  [cs.CL]  30 Sep 2025` (19 pages; SHA-256 `76c3805b2344c32f3245f0500bcfd8ae129cd221f821da509817121c1485cae8`, highlighting `T-Detect` and `TDT` on pages 1 and 4)
- **Audited upstream finding repositories**:
  - `https://github.com/ResearAI/T-Detect` (last pushed `2025-12-01`)
  - `https://github.com/ResearAI/TDT-Text-Detect` (last pushed `2025-10-14`)
- **Verdict**: `ARTIFACT_DISCREPANCY_AUTHOR_CONFIRMED` (Dual Formal Proofs: Two-Phase Z3 SMT2 + Lean 4.37.1, 0 `sorry`)

## Deterministic Findings (Machine-Checked)

1. **`T-Detect` (ICLR 2026 PDF p.42, Tables 4 & 6; `scripts/detectors/t_detect.py#L63-64`): Uniform positive scaling preserves ranking & AUROC**:
   - The implementation multiplies every document score by the same positive scalar `sqrt(nu / (nu - 2))` for `nu > 2`.
   - Bundled Lean 4.37.1 proof (`proofs/t_detect_proof.lean`) and Two-Phase Z3 SMT2 (`proofs/t_detect_phase1_premises.smt2` `SAT`, `proofs/t_detect_phase2_refutation.smt2` `UNSAT`) verify that any global positive scaling leaves all pairwise orderings and exact AUROC invariant across `nu > 2`.
   - The reported Table 6 `nu`-ablation differences on ICLR 2026 PDF p.42 (`nu = 3..6: 0.8068` vs. `nu = 7: 0.8067`) cannot arise from the `sqrt(nu / (nu - 2))` scaling; the actual code difference relative to `Fast-DetectGPT` is an undocumented `L1` vs. `L2` norm length scaling.
2. **`TDT` (ICLR 2026 PDF p.50, Sec. 3.1–3.2; `scripts/detectors/tdt.py#L35-39`): Permutation-invariant 1D KDE erases token order before CWT**:
   - On ICLR 2026 PDF p.50 (Sec. 3.1–3.2, and companion `DS_TDT.pdf` pp. 2–3), TDT claims Gaussian KDE + continuous wavelet transform (CWT) preserves positional token order to locate anomalies in text.
   - In code, 1D discrepancy scores are first passed through `scipy.stats.gaussian_kde` before `pywt.cwt`.
   - Bundled Lean 4.37.1 proof (`proofs/tdt_proof.lean`, theorem `kde_swap_invariant`) and Two-Phase Z3 proofs confirm that 1D KDE is strictly invariant under input permutations, removing 100% of positional sequence order prior to wavelet analysis.

## Responsible Disclosure & Author Response

- **Disclosed privately**: `2026-12-22` to the WestlakeNLP / ResearAI authors.
- **Author response (`2026-12-23`)**: Co-author Yixuan Weng (WestlakeNLP) confirmed these observations as interesting real failure modes of autonomous research agents, noting that DeepScientist intentionally used May 2025 SoTA code models optimizing strictly for empirical performance metrics with minimal human intervention.
- *Scope note*: Findings document deterministic code-vs.-claim mathematical properties of the autonomous system's outputs; they do not assert human author misconduct.

## Offline Verification & Links

- Full upstream files & signed dossiers: `https://github.com/qedcheck/ai-scientist-audit-2026/tree/main/dossiers/researai_ds_t_detect` and `.../dossiers/researai_ds_tdt`
- Methodology preprint: `https://doi.org/10.48550/arXiv.2612.38572`
- Replay locally: `python verify_records.py` (verifies SHA-256, Ed25519 root signature, and Two-Phase Z3 `SAT -> UNSAT` proofs)
