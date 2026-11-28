# Contributions and provenance

The original AI-assisted research project recorded the one-target linear order and the common-environment lower bound for finitely many targets in its thirty-fifth release. The thirty-sixth release recorded the order coupling under an entire-path barrier, the critical conditioned expectation, and its one-sided truncation error. The exact source documents and their byte fingerprints appear in [sources.json](sources.json).

In a separate AI-assisted review, OpenAI Codex reconstructed the barrier proof, removed an unnecessary dependence on intensity derivatives from the energy bound, and checked the finite-to-infinite coupling. The finite insertion tests and the Lean proof of convergence of the target-window measure originate in that review. Codex prepared the English exposition and Chinese reading edition for this release. The archive documents these contributions by tools and research roles. Human authorship and independent human peer review remain unconfirmed.

Arratia introduced the single-target function. Peres, Simon and Solomyak supplied the fixed-intensity density theorem used in the lower bound. The add-one identity and classical log-concavity arguments are credited in the manuscript. Worldwide priority for the finite-target derivative remains unconfirmed.

## Verification

Run the following inside this paper's directory with Python 3.8 or later.

~~~sh
python verify.py
~~~

The test enumerates 592 prefix-constraint systems, 3,798 adjacent pairs of attainable totals and 55,144 integer inequalities. It checks the direction of the two distribution-function bounds. For an optional exact comparison with the original archives, provide the collection ZIP, an individual historical ZIP, or a directory containing both historical ZIPs.

~~~sh
python verify.py --archive "/path/to/collection.zip"
~~~

For kernel checking, use a Lean 4.19.0 mathlib checkout at revision c44e0c8ee63ca166450922a373c7409c5d26b00b with its dependencies built. From that checkout run the command below, replacing the path with the path to the supplied file. The source prints the axioms for each audited declaration. [Lean source](lean/SubsumIntersection.lean) · [Verification receipt](lean/receipt.json)

~~~sh
lake env lean "/path/to/paper/lean/SubsumIntersection.lean"
~~~

The machine-checked part concerns a summable sequence and decreasing configurations, including convergence of the measured target window. The construction of the Poisson laws, the conditioned coupling and the main asymptotic are analytic arguments in [the manuscript](main.tex).
