# QEDCheck Peer Review Record: FARS: A Fully Automated Research System Deployed at Scale

- **Target DOI**: `https://doi.org/10.48550/arXiv.2606.31651`
- **OpenAlex Work**: https://openalex.org/W7166889523
- **Zenodo Peer Review DOI**: [`10.5281/zenodo.25777683`](https://doi.org/10.5281/zenodo.25777683)
- **Inspected Latest PDF Stamp**: `arXiv:2606.31651v2  [cs.AI]  13 Jul 2026`
- **Verdict**: `CORROBORATED_TRANSCRIPTION` (Specificity Contrast: Zero Sealed Numeric/Manifest Fabrications (185 Repos))
- **Audit Date**: `2026-12-30` · **Reviewer**: Yifeng Qin (`signalpass.ai@gmail.com`)

## Verification Scope

- **Target work**: *FARS: A Fully Automated Research System Deployed at Scale* (`10.48550/arXiv.2606.31651`)
- **OpenAlex Work ID**: `https://openalex.org/W7166889523`
- **Latest PDF inspected**: `arXiv:2606.31651v2  [cs.AI]  13 Jul 2026` (20 pages; SHA-256 `a05a021aada5ade821a96cd6d3fed3638651b9c035fd6d9a8ab7c3bcf51a8925`)
- **Cohort audited**: `185` public FARS repositories (`33` Stage-2 deep-reviewed: `3` high-signal + `30` stratified sample)
- **Verdict**: `CORROBORATED_TRANSCRIPTION` (Faithful-Transcription Specificity Contrast)

## Deterministic Findings & Honest Denominators

1. **Zero sealed numeric or manifest fabrications**: Across the audited FARS bundles, `0` SHA-256 manifest mismatches and `0` sealed table-vs.-log contradictions were found; `18` numerically paired studies were corroborated directly against raw logs (`3` minor bibliographic/metadata notes, including `analemma.bib:L66`).
2. **Offline execution denominator (kept separate from fabrication)**:
   - `110 / 185` repositories are `NOT_APPLICABLE` (no standalone offline verify entrypoint).
   - Among the `75 / 185` eligible repositories, `3 / 75` (`4.00%`) passed strict offline sandbox execution.
3. **Human review context**: Across `276` human expert blind reviews reported for FARS outputs, average merit score is `3.20 / 6` with `21.7%` human integrity flags. Together with the `0` sealed numeric fabrications, this confirms that deterministic cross-artifact checking distinguishes faithful transcription from scientific novelty or experimental depth.
4. **Author communication**: A courtesy summary notice was sent to the FARS team on `2026-12-22`.

## Reproduction & Links

- Parent signed archive: `https://github.com/qedcheck/ai-scientist-audit-2026`
- Preprint: `https://doi.org/10.48550/arXiv.2612.38572`
- Live explorer: `https://qed.signalpassai.com/?ref=openalex_w1_fars`
