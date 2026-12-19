# Independent review and remaining questions

## Sign peaks and working addenda

Read the [statement index](data/working-notes.json) alongside the [contribution record](CONTRIBUTIONS.md). Two AI review roles each worked in two rounds on the earlier material. Both new window notes were outside those rounds and have only internal AI checks. The paper reviewer previously participated in review and publication preparation. The mathematical results are working notes with written arguments. Human referee acceptance, optimality of the sign bounds and global priority remain unconfirmed.

| Check | Scope and limits |
|---|---|
| [Finite sign tests](verification/sign_peaks.py) | 36,105 pairs, including complex prefixes, 288,840 choices with widths and 22,800 scalar cases. The interlaced example gives 9 versus 5. Finite polynomial inequalities do not prove the limiting R2 bound. |
| [Grid tests](verification/sign_grid.py) | Rational column examples at 160 cuts, 2,038 grouped phase cases, 870 finite shifts and four box crossings. The infinite construction, concentration and uniform error rely on the [proof](proofs/sign-construction.md). |
| [ProfileBound](lean/ProfileBound.lean) | Four local declarations on block estimates, mixed powers, the bracket and endpoint implication. The Fourier and probabilistic construction, R1–R2 and SC-D remain analytical. |
| [EnergyLayer](lean/EnergyLayer.lean) | Eight declarations on scalar clipping, the kernel, integration and tail transfer given hypotheses. The renewal law, prefix tilt and moving-threshold approximation are outside this scope. |
| [ET-N](verification/energy_midpoint.py) | Integer and rational enclosures with the [analytic truncation estimates](proofs/energy-second-order.md). This supplies a coefficient interval, without an effective error threshold. |
| [B1](proofs/poisson-bridge.md) and [S3](proofs/whole-line-attainment.md) | Written deductions with stated inputs. The earlier upstream results keep their original scope. |
| [NC-U and NC-E](proofs/near-critical-window.md) | The group checked the height-dependent conditioning, all-depth convergence and threshold summation. Four [local Lean lemmas](lean/WindowBand.lean) cover geometric tails, subtraction, dominated summation and exponential error. The probability theorem and mean interpretation use written arguments. |
| [Fixed-intensity candidates](proofs/supercritical-window-tail.md) | Awaiting separate review. Lean checks only the algebra of the phase mixture here. [Exact tests](verification/window_band.py) include 5,461 prefixes, 25,668 stopped likelihood checks, 4,374 threshold identities, 3,840 ratio checks and 1,242 ceiling cases. A uniform phase gives 5/8 instead of 1/2 in the negative control. The coupling, phase independence and pole are outside the formal checks. |

Run `python -B tools/verify.py --full` to replay the four new checks and match their JSON receipts. The [Lean receipt](verification/lean.json) now lists **79 declarations in 17 modules**. Its axiom inventories and source hashes are checked separately from the proofs in Markdown.

## Whole-line note · Stages 67–68

The [note](proofs/whole-line.md) proves the transfer from depth comparison, typical parameter behavior and the short-chord estimate. The [selection](data/whole-line.json) gives SHA-256 digests of locally retained originals. A digest locates evidence and cannot establish mathematical correctness. The three long upstream proofs are outside this publication. The moving-step estimate in section 4 is a further input.

| Source | Checked scope |
|---|---|
| [Phase67](lean/Phase67.lean) | 12 local inequalities and implications for propagation and costs |
| [Bridge67](lean/Bridge67.lean) | 4 auxiliary review inequalities |
| [Chord68](lean/Chord68.lean) | 10 reductions including the abstract sequence implications transfer_liminf and gap_liminf with explicit hypotheses |
| [Bridge68](lean/Bridge68.lean) | 6 auxiliary packing, chain and covering statements |

The [finite tests](verification/whole_line.py) check rational instances of the curvature and Markov calculations and the sparse example. The earlier note and paper baseline account for 62 of the 79 declarations. The model, typical event and probabilistic chord input still require paper proofs.

## Baseline

**Freeze.** Stage 56 is the historical baseline. Supplemental review records use R or RC identifiers and identify the archive or release that contains the proof. The first nine have separate English and Chinese reviews with theorem-level predecessor comparisons, gap analysis and boundary tests. A stage record can be a conjecture, rejected attempt, formal lemma or paper claim. The catalogue preserves these distinctions. [Original nine](proofs/original-nine.html) · [中文详报](proofs/original-nine.zh.html) · [Research lines](RESULTS.md)

| Paper | Principal mathematical evidence | Formalization boundary / open point |
|---|---|---|
| Windows | Pathwise set construction, independent marked environments, inverse-moment and conditional crossing estimates, a stopped change of measure and a sum over all depths. The finite-`p` result holds for each fixed real `1<p<∞`; constants may depend on `p`. | Lean covers consequences of specified crossing, transport, integration and summability hypotheses. The construction of the model and the stopped estimates are analytical. A matching pointwise or finite-`p` lower bound is open. |
| Hitting | A common environment gives the joint hitting event and the coefficient at the right of criticality. Repeated targets are allowed. Finite barrier-height approximation has an explicit error bound. | Lean covers subsum continuity, decreasing intersections, and convergence of target-window measures. Positivity and differentiability are analytical. Obtaining the exact numerical value of the derivative is a separate problem. |
| Affine valuations | A volumetric comparison for labelled prime valuations and two local counting constraints. One-sample and two-sample estimates retain different remainders. A finite witness evaluates them exactly. | Lean covers the finite mass lower bound and the stated algebraic and conditioning implications. The general sieve comparison, short-interval asymptotic and complete residual phase remain outside this formal coverage. |
| Energy | The squared density at intensity 2 has an explicit leading tail. The paper evaluates the unit-shift overlap in the same environment and gives two renewal derivations. | Lean covers the ordered tail area and the final renewal implication from specified inputs. The Fourier calculation, Poisson law and renewal-measure inputs use paper proofs. The stage-28 second-order coefficient has separate archived evidence. |

The [compiled declaration list](verification/lean.json) names the source, digest and axioms of every theorem in the selected release modules. The allowed logical foundations are `propext`, `Quot.sound` and `Classical.choice`. The 170 formal-lemma records in the historical graph count a different population. The release receipts do not certify every historical module. [Recompile](tools/verify_lean.py)

The constant 7900 is certified for every real threshold in the model's open unit interval. The thresholds on both sides of 32 were covered and the supplied numerical ceilings were checked with directed rational arithmetic. The prior 8400 proof supplies the conditional row inputs. [Submitted derivation and attribution](proofs/chatgpt-7900.zh.md) · [Independent proof](proofs/constant-7900.md) · [Numerical receipt](verification/verify7900.json)

The publication review obtained a second improvement to 6850 by subtracting fictitious shallow rows, and an energy error coefficient below 6.518 by evaluating the nonpositive part of the renewal measure. Both are separately credited post-freeze corollaries. The window manuscript now identifies the exact Green–Sawhney predecessor for the entrance law, and the affine manuscript explicitly requires at most one retained class for each fixed marking. [Addenda](proofs/publication-addenda.md) · [Rational checks](verification/review_corollaries.json) · [Predecessor, §16.1](https://arxiv.org/pdf/2604.28116#page=89)

The website simulator generates a seeded *ordinary* Poisson process above a positive cutoff. If more than 16 atoms survive it enumerates the largest 16 and reports the count. It calculates the length of an explicitly thickened finite set. Each manuscript states the distinct law for its infinite model. The numerical proof programs use analytic truncation or discrete exhaustiveness where required.

Separate final referee notes examine every manuscript. The arithmetic note also derives two matching lower examples for specific choices of the gates. Those new sharpness arguments have a written derivation and await a second independent review. [Window referee note](proofs/referee-windows.md) · [Hitting and energy referee note](proofs/referee-hitting-energy.md) · [Arithmetic referee note](proofs/referee-arithmetic.md)

The literature comparison is bounded by the identified sources and search terms. The qualitative phase transition, general renewal theorem, conditioned-walk decompositions and sieve precedents are attributed in the respective manuscripts. Global priority, journal acceptance and human expert peer review remain unconfirmed. The research questions here concern subsums, conditional laws and arithmetic comparisons. The Riemann hypothesis remains open.
