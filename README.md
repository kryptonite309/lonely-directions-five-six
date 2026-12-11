# Lonely Directions Among Five and Six Rational Plane Vectors

Formal Lean 4 verification overview and proof supplement release for the paper:

> **Lonely directions among five and six rational plane vectors**  
> Jiarui Xu (Zhejiang University)  
> Preprint: [HAL (hal-05904647)](https://hal.science/view/index/docid/5904647)

## Download the Proof Supplement (`v1.0`)

Because the complete formal proof and Boolean/algebraic certificate archive (`proof-supplement.zip`, 282.6 MB, containing 2,461 Lean 4.19.0 modules, the 151,536-clause CNF/LRAT certificate, `check_rup.cpp`, `reproduce.py`, and kernel audits) exceeds Git's per-file storage limits, the exact byte-frozen archive is distributed as a **GitHub Release asset**:

- **Release page**: https://github.com/kryptonite309/lonely-directions-five-six/releases/tag/v1.0
- **Archive**: `proof-supplement.zip`
- **SHA-256**: `8261f7abfd4295e8e45128e070d38af20700a20fb41da50492b3e92314a11859`

## Repository Contents

- [`PaperReview.lean`](PaperReview.lean): One-page summary of the top-level Lean 4 declarations corresponding to Theorem 1 (`SmallSweep.five_has_lonely`, `Six.six_has_lonely`) and Corollary 2 (`Cardinality.least_in_interval`), together with `#print axioms`.
- [`proof-README.md`](proof-README.md): Complete mapping of manuscript assertions to Lean modules and step-by-step instructions for running `reproduce.py` (arithmetic/C++ replay and full Lean 4.19.0 `--trust=0` kernel rebuild).
- [`verification.json`](verification.json): Recorded replay and kernel-audit verification summary (only `propext`, `Classical.choice`, and `Quot.sound` are used).
