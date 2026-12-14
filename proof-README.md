# Proof supplement for *Lonely directions among five and six rational plane vectors*

The [repository overview](README.md) gives the paper citation. [`PaperReview.lean`](PaperReview.lean) states Theorem 1 and Corollary 2, and [`verification.json`](verification.json) records the results for the sealed edition.

## Download and verify v1.0

1. Download [`proof-supplement.zip`](https://github.com/kryptonite309/lonely-directions-five-six/releases/download/v1.0/proof-supplement.zip) under **Assets** on the [v1.0 release page](https://github.com/kryptonite309/lonely-directions-five-six/releases/tag/v1.0). GitHub’s **Source code (zip)** and **Source code (tar.gz)** omit the proof supplement.
2. In the download directory, compute the archive’s SHA-256 with Python 3.11 or later.

   ```sh
   python -c "import hashlib; print(hashlib.file_digest(open('proof-supplement.zip', 'rb'), 'sha256').hexdigest())"
   ```

3. Check that the output matches `seal.proof_zip_sha256` in [`verification.json`](verification.json) exactly.

   ```text
   8261f7abfd4295e8e45128e070d38af20700a20fb41da50492b3e92314a11859
   ```

4. Extract the verified ZIP into a fresh directory. The **supplement root** contains `reproduce.py`, `modules.json`, `manifest.json` and the archive’s own `README.md` side by side. The ZIP has no enclosing directory.

All archive paths below are relative to the supplement root. Run every Python replay command there. Keep the output directories outside the extracted tree. The Lake setup command runs in a separate directory, as described below.

## From the paper to Lean

The inputs are nonzero vectors in $\mathbb{Q}^2$ that span the plane and are pairwise distinct up to sign. The labels index the occurrences of $p_i$ and of $p_i \pm p_j$ for $i < j$. A label is lonely if no other label has a parallel value.

| Paper result | Lean declaration | File declaring the theorem | Proof or witness |
| --- | --- | --- | --- |
| Theorem 1, five vectors | `SmallSweep.five_has_lonely` | `formal/Small.lean` | `formal/Small/Assembly.lean` and `formal/Small/EventFinite.lean` |
| Theorem 1, six vectors | `Six.six_has_lonely` | `six-sweep/formal/Six.lean` | `six-sweep/formal/Six/Base/All.lean`, `six-sweep/formal/Six/Replay/Unsat.lean` and `six-sweep/formal/Six/Terminals.lean` |
| Corollary 2, lower bound | `Cardinality.at_least_seven` | `cardinality/Bounds.lean` | The cases through four in `cardinality/formal/Four.lean` and both parts of Theorem 1 |
| Corollary 2, upper bound | `Cardinality.twelve` | `cardinality/Bounds.lean` | `Height.seed` and its properties in `height-sat/formal/Height/Seed.lean` |
| Corollary 2, existence and bounds for the minimum | `Cardinality.least_in_interval` | `cardinality/Bounds.lean` | `Cardinality.Counter`, `Cardinality.at_least_seven` and `Cardinality.twelve` in the same file |

The shared definitions and normalization appear in `formal/LonelyVectors/Indexed.lean` and `formal/Small/Normalize.lean`. The index `modules.json` lists the logical name, source path, SHA-256 and immediate local imports of each of the 2,461 modules in the import closure of `Bounds`. Both modes of `reproduce.py` first check the files listed in `manifest.json`.

## Independent arithmetic and Boolean replay

Use Python 3.11 or later and a C++17 compiler. On Windows, the script can use `g++` in WSL if it finds neither `c++` nor `g++` on the Windows path.

```sh
python reproduce.py --work ../integer-check
```

| Check | Checker | Evidence in the archive |
| --- | --- | --- |
| Five-vector event graph | `verification/check_five.py` | The checker reconstructs 552 complete paths and compares the 276 distinct terminal equation sets with `formal/Certificates/LeafRows.lean`. |
| Six-vector input clauses | `six-sweep/strict/check_global.py` | `six-sweep/order/strong-core/witnesses.jsonl.gz` gives the geometric witnesses for `six-sweep/order/strong-core/core.cnf`. |
| Boolean refutation | `six-sweep/strict/check_rup.cpp` | The checker reads the same CNF and replays `six-sweep/order/strong-core/core.lrat`. |
| Twelve-vector witness | `six-sweep/strict/check_upper.py` | For the example of Blanco, Criado and Santos, the checker groups all 144 labels by direction. |

Compare `../integer-check/replay.json` with `sealed_replay.integer` in [`verification.json`](verification.json). The refutation starts with 151,536 input clauses and adds 397,847 clauses, ending with the empty clause numbered 549,383. The Lean build checks the univariate eliminations and modular obstructions.

### Auxiliary search tree

To reproduce the discovery-tree counts in Section 4.1, run the following command separately.

```sh
python six-sweep/strict/check_tree.py --rooted --out ../tree-recount.json
```

The checker reads `six-sweep/strict/rooted/strict-cuts.txt.gz` and `six-sweep/strict/rooted/terminals.txt`. Compare the counts with `supplementary_tree` in the verification record. The 136 terminal paths form 12 dihedral classes. The proof of Theorem 1 uses the geometric clauses and their refutation independently of this recount.

## Full Lean kernel rebuild

Install Python 3.11 or later, Git and Lean 4.19.0 (commit `6caaee842e94`). Use the matching Lake executable. Put the Lean binaries on `PATH` or set `LVP_LEAN_BIN` to their directory for `reproduce.py`.

**Prepare the external dependencies.** Copy `formal/lean-toolchain`, `formal/lakefile.toml` and `formal/lake-manifest.json` into a separate, empty directory. Run this command in that directory.

```sh
lake exe cache get
```

**Build the local sources.** Return to the supplement root. Replace `PACKAGES` with the absolute path to the resulting `.lake/packages` directory, quoting the path if it contains spaces. Use a fresh work directory for the first run.

```sh
python reproduce.py --kernel --packages PACKAGES --work ../kernel-check --workers 8
```

The script checks the pinned Git revisions and tracked files of the external dependencies. It scans the local sources, compiles all 2,461 modules in import order with `--trust=0` and checks the axioms of the five declarations in the table. The initial object and completion directories must be empty. To resume an interrupted build, repeat the same command. The script verifies the manifest, compiler version, dependency revisions and hashes of completed objects and logs.

Inspect `../kernel-check/kernel.json` and `../kernel-check/axioms.txt`. The rebuild targets `Bounds` and its imports. The repository’s [`PaperReview.lean`](PaperReview.lean) is a separate two-statement check.

## What the recorded checks establish

**Historical builds.** The four component builds used compiled external dependencies at locked revisions. The archive preserves the following records.

| Audit | Path in the supplement |
| --- | --- |
| Cases through four | `audits/cardinality/verification-merge-four/audit.json` |
| Five-vector source build | `audits/verification/clean-resumed/lean-audit.json` |
| Second five-vector extraction and rebuild | `audits/verification/academic-extracted/archive-replay.json` |
| Five-vector build used in the composition | `audits/cardinality/verification-five/audit.json` |
| Six-vector source build | `audits/six-sweep/verification/final-audit.json` |
| Height component supplying the twelve-vector witness | `audits/height-sat/verification/audit.json` |
| Composition | `audits/combined/audit.json` and `audits/combined/kernel.txt` |

**Sealed edition.** The `sealed_replay` section of [`verification.json`](verification.json) records the independent checks on the extracted supplement. The kernel check matched all 2,461 local sources to audited sources and recompiled only `Deletion`, `Bounds` and `PaperReview` against authenticated component objects. It reported `propext`, `Classical.choice` and `Quot.sound` for both `PaperReview.main` and `PaperReview.bound`. The full source rebuild above is a separate procedure available to reviewers.

The field `assessment_lean_sha256` refers to the sealed copy of `PaperReview.lean` with CRLF line endings. Git stores the same text with LF line endings. For the ZIP itself, always hash the downloaded bytes.

The results apply to all rational configurations satisfying the stated hypotheses at the indicated sizes. The supplement leaves the cases of seven through eleven vectors open.
