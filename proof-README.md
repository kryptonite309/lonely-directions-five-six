# Proof supplement for *Lonely directions among five and six rational plane vectors*

The manuscript treats indexed occurrences of \(p_i\) and \(p_i\pm p_j\) for \(i<j\). The hypotheses are nonzero rational plane vectors, distinct up to sign, spanning the plane. To read the final declarations first, use the following map.

| Manuscript assertion | Declaration | Source |
| --- | --- | --- |
| Theorem 1, five inputs | SmallSweep.five_has_lonely | [Five-vector proof](formal/Small.lean) |
| Theorem 1, six inputs | Six.six_has_lonely | [Six-vector proof](six-sweep/formal/Six.lean) |
| Corollary 2, lower bound | Cardinality.at_least_seven | [Composition with the known cases through four](cardinality/Bounds.lean) |
| Corollary 2, upper bound | Cardinality.twelve | [Integer realization of the published example](height-sat/formal/Height/Seed.lean) |
| Existence and interval for the minimum | Cardinality.least_in_interval | [Definition of Counter and proof of the interval](cardinality/Bounds.lean) |

The [indexed labels](formal/LonelyVectors/Indexed.lean) and [normalization](formal/Small/Normalize.lean) are shared. The three source modules under height-sat are the dependencies of the explicit twelve-vector witness. The supporting modules for four inputs formalize the published baseline. The distribution contains the \(2{,}461\) local Lean source modules in the import closure of Bounds.lean. The [module index](modules.json) gives each logical name, path, SHA256 and immediate local imports. Its entries use the original source file names.

## Independent arithmetic replay

Unpack the supplement. From its root, run the following with Python 3.11 or newer and a C++17 compiler. On Windows the script can also use g++ in WSL. The output directory is outside the extracted source tree.

~~~~sh
python reproduce.py --work ../integer-check
~~~~

The script verifies the payload fingerprints. The five-vector checker reconstructs the event graph and compares all 276 terminal equation sets against the Lean input. The six-vector geometric checker interprets the input clauses. The C++ checker replays all 397,847 additions of the signed-integer Boolean certificate through the final empty clause. A separate calculation groups all 144 labels of the published upper example. Detailed results are in the output directory. The univariate eliminations and modular obstructions are checked when building the Lean sources.

To recount the auxiliary six-vector discovery tree cited in §4.1, run the following separately. The proof of Theorem 1 uses the geometric clauses and their refutation.

~~~~sh
python six-sweep/strict/check_tree.py --rooted --out ../tree-recount.json
~~~~

## Rebuilding the formal proof

Install Lean 4.19.0 (commit 6caaee842e94), Git and Python 3.11 or newer. The complete external dependency lock is [lake-manifest.json](formal/lake-manifest.json). To provision the external libraries in a separate directory, copy formal/lean-toolchain, formal/lakefile.toml and formal/lake-manifest.json into that directory and run the following there with the pinned Lake executable.

~~~~sh
lake exe cache get
~~~~

From the unpacked supplement root run the command below, replacing PACKAGES with the resulting absolute .lake/packages path. The environment variable LVP_LEAN_BIN can point to the pinned executable directory. The script checks each dependency's Git revision and tracked working tree. It scans the local proof sources, builds them by import order with trust level zero and checks the printed axioms of the five declarations above. Initial project object storage must be empty. After an interruption the same command resumes this particular build by checking the source binding and completed-object fingerprints.

~~~~sh
python reproduce.py --kernel --packages PACKAGES --work ../kernel-check --workers 8
~~~~

The four component source builds and their composition have already been carried out. The [five-vector audit](audits/verification/clean-resumed/lean-audit.json), [six-vector audit](audits/six-sweep/verification/final-audit.json) and [combined kernel output](audits/combined/kernel.txt) record their scope. The list of axioms for the main results is propext, Classical.choice and Quot.sound. The clean project builds used compiled external dependencies at their locked revisions. The evidence also includes a [second five-vector extraction and rebuild](audits/verification/academic-extracted/archive-replay.json). Each result is a statement about all rational configurations at the indicated cardinality. The supplement makes no decision for seven through eleven inputs.

