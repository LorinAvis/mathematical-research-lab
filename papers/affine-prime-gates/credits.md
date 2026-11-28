# Contributions, sources and verification

The original AI-assisted research project developed the common-input model for labelled affine forms, the two-band counting constraints, the sharpened total variation comparison in its parameter family, and the two-sample decomposition on complete congruence classes. It also recorded a same-sample estimate with the primitive phase erased above the first split and the example on 29–449. The source manuscripts and their byte fingerprints are identified in [sources.json](sources.json).

In a separate AI-assisted review, OpenAI Codex reconstructed the arguments and supplied the height-free slow-growth version of the comparison, its reduction to arbitrary shifts, the fixed-ratio separation, and the conditional one- and two-prime argument for the sharper constraint bound. That argument permits a longer segment of the actual phase on a single sample. The review also enlarged the split compatible with summing the original class weights and found the finite counterexample on 738–798. The present exposition states the required hypotheses directly and gives the proofs in an independent notation. Codex prepared the English manuscript, Chinese reading edition, exact finite calculations and the four supplementary Lean lemmas. Named human authorship, independent human peer review and worldwide priority for the combination of statements remain unconfirmed.

The classical single-integer comparison is due to Kubilius, with a substantially more precise asymptotic due to Tenenbaum. Kubilius also studied labelled hits on fixed distinct shifts. Gorodetsky's polynomial divisibility estimates, Ford's results on disjoint prime sets, and Tenenbaum's joint prime-count estimates are compared in the introduction. The Uždavinis paper is identified through Gorodetsky's bibliography. We do not attribute a specific theorem statement to an independently inspected copy of that older paper. [Tenenbaum](https://tenenb.perso.math.cnrs.fr/PPP/EK.pdf) · [Kubilius](https://doi.org/10.1090/mmono/011) · [Gorodetsky](https://arxiv.org/abs/2608.14190) · [Ford](https://arxiv.org/abs/2006.12650) · [Tenenbaum on joint prime counts](https://doi.org/10.1016/j.jnt.2018.01.005)

## Numerical checks

From this paper's directory, run the following with Python 3.8 or later. The program uses only the standard library and reads the supplied certificate.

~~~sh
python verify.py
~~~

For both arithmetic intervals the program rebuilds every prime exponent, both actual count constraints, all tag restrictions, and both independently resampled marginals. The certificate gives the ten retained samples in the counterexample, including the prime and coordinate of each sign change. The program also counts first and second moments on an actual constraint boundary by two methods. A third calculation compares the complete joint valuation array with three projections using exact rational probabilities of congruence classes. [Portable verifier](verify.py) · [Finite certificate](certificate.json)

The following options print a freshly calculated certificate or verify an archive already in your possession against the member names and SHA-256 digests. An archive is optional for the finite mathematical checks.

~~~sh
python verify.py --emit
python verify.py --archive "/path/to/source.zip"
~~~

## Lean coverage

The supplied module has four checked theorems. Each addresses a finite step in the paper.

| Declaration | Meaning |
|---|---|
| distinctMass_lower | Lower bound for the summed weight of ordered draws with distinct indices, used in the lower-bound witness |
| finiteSupportOverlap | Total variation overlap identity when the empirical law has finite support and the model may have further atoms |
| monotoneBoxBoundary | A change of acceptance between two comparable counts forces one of the two monotone constraints to change across an enclosing box |
| weightedJointTailFromCells | A weighted moment inequality on the actual bad samples, summing bounds over the one- or two-prime congruence cells |

The Lean source prints the axioms of all four declarations. The receipt records a successful Lean 4.19.0 check against mathlib revision c44e0c8ee63ca166450922a373c7409c5d26b00b. The complete CRT truncation, estimates using prime reciprocals, Poisson approximation, and asymptotic theorems are proved analytically in the manuscript. [Lean source](lean/AffinePrimeGates.lean) · [Kernel receipt](lean/receipt.json)

With Lean and Lake available, the following commands in the paper's lean subdirectory fetch the pinned dependencies and check the module. If the same mathlib revision is already installed with its dependencies built, run its Lake environment on the supplied source directly.

~~~sh
lake update
lake exe cache get
lake env lean AffinePrimeGates.lean
~~~
