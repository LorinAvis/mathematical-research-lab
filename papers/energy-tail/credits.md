# Contributions and provenance

The original AI-assisted research project established the leading energy tail constant in its twenty-sixth release. Its argument used the largest point, the same-environment overlap at unit shift, and implicit renewal. The same release recorded a second proof via exponential record heights and a bound of \(29(1+\log t)/t^2\) for the finite-threshold error. The exact archived source locations and their SHA-256 digests appear in [sources.json](sources.json).

In a separate AI-assisted review, OpenAI Codex reconstructed the proof, evaluated the unit-shift overlap by a triangular Fourier cutoff, derived fractional moment estimates from the iterated energy series, and formalized the ordered tail integral and the final renewal limit in Lean. For this edition Codex wrote the English and Chinese texts, used the energy series to shorten the stopped first-moment estimate, and retained the signs of the two renewal errors to give coefficient 18. The optimal rate and the optimal finite-threshold coefficient are outside this paper's conclusions. Human authorship and independent human peer review remain unconfirmed.

The pre-existing density theorem belongs to Peres, Simon and Solomyak. The general implicit renewal method belongs to the researchers cited in the manuscript, including Goldie and Jelenković–Olvera-Cravioto. The numerical coefficient in the leading tail comes from evaluating their inputs in this particular model. Worldwide priority for the model-specific constant remains unconfirmed.

## Verification

Inside this paper's directory run the following with Python 3.8 or later.

~~~sh
python verify.py
~~~

The certificate uses fractions for the atanh expansion of \(\log2\), Machin's formula for \(\pi\), the alternating exponential series, and the signed Euler–Maclaurin bounds on \(\gamma\). It encloses the leading constant and checks every numerical threshold used in the error estimate. For an optional byte comparison, supply the collection ZIP, the twenty-sixth historical ZIP, or its containing directory.

~~~sh
python verify.py --archive "/path/to/collection.zip"
~~~

The supplied Lean file was checked with Lean 4.19.0 and mathlib revision c44e0c8ee63ca166450922a373c7409c5d26b00b. In a built mathlib checkout of that revision run the following with the path to the file. [Lean source](lean/EnergyTail.lean) · [Verification receipt](lean/receipt.json)

~~~sh
lake env lean "/path/to/paper/lean/EnergyTail.lean"
~~~

The checked declarations cover the integrated ordered tail defect, its specialization to the energy recursion, and convergence of a specified renewal representation. The construction of the environment, the Fourier evaluation, the tilted renewal measure and the explicit error bound are proved in [the manuscript](main.tex).
