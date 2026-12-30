# QEDCheck Peer Review Record: Targeted Review for AI-Assisted Biodiversity Surveys: Active Continuous-Score Occupancy Modeling

- **Target DOI**: `https://doi.org/10.48550/arXiv.2609.25657`
- **OpenAlex Work**: https://openalex.org/W7214245995
- **Zenodo Peer Review DOI**: [`10.5281/zenodo.25777668`](https://doi.org/10.5281/zenodo.25777668)
- **Inspected Latest PDF Stamp**: `arXiv:2609.25657v2  [cs.LG]  1 Dec 2026`
- **Verdict**: `CORROBORATED` (Positive Control: Corroborated (Clean AST & Table Parity))
- **Audit Date**: `2026-12-30` · **Reviewer**: Yifeng Qin (`signalpass.ai@gmail.com`)

## Verification Scope

- **Target work**: *Targeted Review for AI-Assisted Biodiversity Surveys: Active Continuous-Score Occupancy Modeling (ACORN)* (`10.48550/arXiv.2609.25657`, NeurIPS 2026 Main Best Paper)
- **OpenAlex Work ID**: `https://openalex.org/W7214245995`
- **Latest PDF inspected**: `arXiv:2609.25657v2  [cs.LG]  1 Dec 2026` (28 pages; SHA-256 `45b66b42f90866a49ac7596c728a847a4093e0e0fe6b33cd571b4741858d9ca3`)
- **Upstream code repository**: `https://github.com/timmh/acorn` (last pushed `2026-12-05`)
- **Verdict**: `CORROBORATED` (Positive Control)

## Deterministic Findings

1. **Zero evaluation or table-parity contradictions**: Automated checks across the manuscript and `timmh/acorn` found no fail-open metric defaults, no statistical-reporting inconsistencies, and no numerical table-vs.-code contradictions.
2. **Explicit false-positive adjudication**: A single Stage-1 AST alert at `analyze_results.py:2386` was inspected and cleared as a benign plotting helper with no effect on evaluation scoring or reported metrics.
3. **Version parity**: Checked against the latest arXiv `v2` PDF (`1 Dec 2026`) and the current `timmh/acorn` default branch (`5 Dec 2026`).

## Reproduction & Links

- One-click browser re-scan: `https://qed.signalpassai.com/?scan=timmh/acorn&ref=openalex_w1_acorn`
- Open-source linter (`MIT`): `https://github.com/qedcheck/qedcheck` (`pip install qedcheck`)
