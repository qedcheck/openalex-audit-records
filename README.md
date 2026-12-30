# QEDCheck OpenAlex Audit Records

One public folder per inspected paper, keyed by target DOI, structured for OpenAlex work-page linking.

- **Preprint**: [arXiv:2612.38572](https://arxiv.org/abs/2612.38572) (`10.48550/arXiv.2612.38572`)
- **Open-Source Linter (`MIT`)**: [qedcheck/qedcheck](https://github.com/qedcheck/qedcheck) (`pip install qedcheck`)
- **Browser Pre-Flight**: [qed.signalpassai.com](https://qed.signalpassai.com)
- **Full Wave-1 Proof Archive**: [qedcheck/ai-scientist-audit-2026](https://github.com/qedcheck/ai-scientist-audit-2026)

## Layout

1. **One folder per paper, keyed by DOI**: Each entry lives under `papers/<doi_slug>/` with a structured `record.json`, a short `README.md`, and bundled Lean 4 / Z3 proof files where applicable.
2. **Checked against the latest PDF**: Every record reads the PDF directly rather than XML-only tables, and saves the page-1 arXiv version stamp (`vN`) and SHA-256 checked on `2026-12-30`.
3. **Balanced Wave 1 batch**: Includes 3 positive or faithful-transcription checks (`AlphaEvolve`, `ACORN`, `Analemma FARS`) alongside 2 machine-checked code/log findings (`DeepScientist`, confirmed by authors; `TEMPEST`, re-verified on live `v5`).

## Wave 1 Records (`5` Papers)

| Target DOI | OpenAlex | Zenodo Peer Review DOI | Paper Title | Latest PDF | Verdict | Record |
| :--- | :---: | :--- | :--- | :---: | :--- | :---: |
| [`10.48550/arXiv.2506.13131`](papers/10.48550_arXiv.2506.13131/README.md) | [W4415108068](https://openalex.org/W4415108068) | [`10.5281/zenodo.25777666`](https://doi.org/10.5281/zenodo.25777666) | AlphaEvolve: A coding agent for scientific and algorithmic discovery | `v1` | `CORROBORATED` | [`record.json`](papers/10.48550_arXiv.2506.13131/record.json) |
| [`10.48550/arXiv.2609.25657`](papers/10.48550_arXiv.2609.25657/README.md) | [W7214245995](https://openalex.org/W7214245995) | [`10.5281/zenodo.25777668`](https://doi.org/10.5281/zenodo.25777668) | Targeted Review for AI-Assisted Biodiversity Surveys: Active Continuous-Score Occupancy Modeling | `v2` | `CORROBORATED` | [`record.json`](papers/10.48550_arXiv.2609.25657/record.json) |
| [`10.48550/arXiv.2606.31651`](papers/10.48550_arXiv.2606.31651/README.md) | [W7166889523](https://openalex.org/W7166889523) | [`10.5281/zenodo.25777683`](https://doi.org/10.5281/zenodo.25777683) | FARS: A Fully Automated Research System Deployed at Scale | `v2` | `CORROBORATED_TRANSCRIPTION` | [`record.json`](papers/10.48550_arXiv.2606.31651/record.json) |
| [`10.48550/arXiv.2509.26603`](papers/10.48550_arXiv.2509.26603/README.md) | [W7084099156](https://openalex.org/W7084099156) | [`10.5281/zenodo.25777692`](https://doi.org/10.5281/zenodo.25777692) | DeepScientist: Advancing Frontier-Pushing Scientific Findings Progressively | `ICLR 2026 publishedVersion (57pp) + arXiv v1 (19pp)` | `ARTIFACT_DISCREPANCY_AUTHOR_CONFIRMED` | [`record.json`](papers/10.48550_arXiv.2509.26603/record.json) |
| [`10.48550/arXiv.2503.10619`](papers/10.48550_arXiv.2503.10619/README.md) | [W4416045849](https://openalex.org/W4416045849) | [`10.5281/zenodo.25777708`](https://doi.org/10.5281/zenodo.25777708) | Tempest: Autonomous Multi-Turn Jailbreaking of Large Language Models with Tree Search | `v5` | `ARTIFACT_DISCREPANCY` | [`record.json`](papers/10.48550_arXiv.2503.10619/record.json) |

## Offline Verification

```bash
python verify_records.py
```

*Scope note: All records document deterministic artifact-level properties against publicly released files as of the stated audit date and PDF version stamp. They require human review and do not assert author intent.*
