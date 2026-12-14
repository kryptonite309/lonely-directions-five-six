# Lonely directions among five and six rational plane vectors

Jiarui Xu (Zhejiang University). *Lonely directions among five and six rational plane vectors*. HAL preprint, `hal-05904647`.

## Download the proof supplement

Download [`proof-supplement.zip`](https://github.com/kryptonite309/lonely-directions-five-six/releases/download/v1.0/proof-supplement.zip) (282.6 MiB) from **Assets** on the [v1.0 release page](https://github.com/kryptonite309/lonely-directions-five-six/releases/tag/v1.0). GitHub’s **Source code (zip)** and **Source code (tar.gz)** contain the repository snapshot only. Neither includes the full proof supplement.

Before extraction, compare the archive’s SHA-256 with `seal.proof_zip_sha256` in [`verification.json`](verification.json).

```text
8261f7abfd4295e8e45128e070d38af20700a20fb41da50492b3e92314a11859
```

The [verification guide](proof-README.md) gives the checksum command, the locations of the Lean declarations and certificates, and the steps for independent replay and a full kernel rebuild. Run the replay commands from the extracted directory containing `reproduce.py`, `modules.json` and `manifest.json`.

## Statements and evidence

[`PaperReview.lean`](PaperReview.lean) imports `Bounds` from the supplement and gives the two statements below, each with a `#print axioms` command.

- **Theorem 1** (`PaperReview.main`). Every spanning family of five or six nonzero rational plane vectors, pairwise distinct up to sign, has a lonely indexed label.
- **Corollary 2** (`PaperReview.bound`). The least size $m$ of a counterexample satisfies $7 \le m \le 12$. The supplement leaves sizes seven through eleven open.

The archive contains 2,461 local Lean 4.19.0 modules, the computational certificates, independent checkers and historical build audits. The [verification record](verification.json) documents the checks performed on the sealed edition.
