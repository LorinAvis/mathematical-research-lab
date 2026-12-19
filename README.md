# Discrete Probability & Arithmetic

Project initiator **三色堇 (@LorinAvis)** · Repository `LorinAvis/mathematical-research-lab` · [License scope](LICENSE.md) · [AI contributions](CONTRIBUTIONS.md)

Four AI-assisted working papers, frozen at research stage 56 with separately dated independent-review additions. Paper baseline **v0.1.0-rc.2**. [Bilingual research site](index.html) · [中文说明](README.zh.md)

## Added working notes

[Fourth-order peaks in sign sequences](proofs/sign-peaks.md) · [Construction, correction and designated-lag proof](proofs/sign-construction.md) · [中文](proofs/sign-peaks.zh.md)

A fixed peak drop with uniform budgets forces a positive gap coefficient. The infimum can vanish across constructions with different peak constants. The sharper profile estimate concerns one designated lag.

[From window frequencies to simultaneous hitting](proofs/poisson-bridge.md) connects Papers 1 and 2. [One-sided energy tail and second term](proofs/energy-second-order.md) supplements Paper 4. [Two-sequence attainment](proofs/whole-line-attainment.md) gives a conditional implication for the earlier whole-line note. The underlying manuscripts retain their original statements.

[Near-critical windows](proofs/near-critical-window.md) gives Theory Cat’s all-threshold formula and both first-order corrections, with the group’s interpretation of the frequency constant as a difference of means. A [separate candidate](proofs/supercritical-window-tail.md) treats fixed supercritical intensities and the first inverse-moment pole. Both notes have internal checks only.

[Dependencies and source fingerprints](data/working-notes.json) · [Check coverage](REVIEW.md) · [AI contributions](CONTRIBUTIONS.md)

## Whole-line subsum lengths · Stages 67–68

[Read the derivation](proofs/whole-line.md) · [中文推导](proofs/whole-line.zh.md) · [17 selected records from stages 57–68](data/whole-line.json) · [Proof scope](REVIEW.md)

The normalized slope and gap have lower limits **3/2** and **9/8** under the stated inputs. Uniform convergence at every parameter remains open. The note identifies the three model inputs separately and derives both lower limits. Use `node tools/build_readers.cjs --notes` with Marked 17 to regenerate the two offline readers.

## Four working papers

| Manuscript | English | Chinese | Evidence |
|---|---|---|---|
| Small values and threshold frequencies for conditioned Poisson subsum sets | [PDF](papers/poisson-windows/paper.pdf) · [LaTeX](papers/poisson-windows/main.tex) | [Reader](papers/poisson-windows/zh.html) · [PDF](papers/poisson-windows/zh.pdf) | [Sources](papers/poisson-windows/sources.json) |
| Near-critical simultaneous hitting for scale-invariant Poisson subsums | [PDF](papers/multitarget-hitting/paper.pdf) · [LaTeX](papers/multitarget-hitting/main.tex) | [Reader](papers/multitarget-hitting/zh.html) · [PDF](papers/multitarget-hitting/zh.pdf) | [Sources](papers/multitarget-hitting/sources.json) |
| Prime valuations of affine forms and signed averages with counting constraints | [PDF](papers/affine-prime-gates/paper.pdf) · [LaTeX](papers/affine-prime-gates/main.tex) | [Reader](papers/affine-prime-gates/zh.html) · [PDF](papers/affine-prime-gates/zh.pdf) | [Sources](papers/affine-prime-gates/sources.json) |
| The quadratic energy of a Poisson Bernoulli convolution | [PDF](papers/energy-tail/paper.pdf) · [LaTeX](papers/energy-tail/main.tex) | [Reader](papers/energy-tail/zh.html) · [PDF](papers/energy-tail/zh.pdf) | [Sources](papers/energy-tail/sources.json) |

The [results catalogue](RESULTS.md) connects the 20 historically registered candidates and later research to proof members and direct dependencies. The [review](REVIEW.md) explains the reach of pencil-and-paper derivations, rational certificates, Lean declarations and the finite simulator. [Contributions](CONTRIBUTIONS.md) · [Citation](CITATION.md) · [Provenance](data/provenance.json)

Two release-review corollaries improve the pointwise window coefficient to 6850 and the energy error coefficient to less than 6.518. The original 7900 derivation is credited separately to ChatGPT. [Post-freeze addenda](proofs/publication-addenda.md) · [Cross-review of the window manuscript](proofs/referee-windows.md) · [Cross-review of the hitting and energy manuscripts](proofs/referee-hitting-energy.md)

## Reproduce the local release

Open `index.html` directly in a modern browser. The bilingual site, formula fonts and the Chinese readers run offline. To serve a local HTTP preview, run `python -m http.server 8000 --bind 127.0.0.1` in the repository root and open the local address it prints.

With Python 3.11 or newer and Node.js 18 or newer, run the following from the repository root. The numerical checks use Python's standard library. Full numerical verification recomputes the Fourier grid and signed counts.

```sh
python -B tools/verify.py --full
node tools/test_simulation.cjs
python -B tools/build_site.py --out _site
```

With the pinned Lean toolchain and mathlib checkout, run these commands. They check every published theorem in the selected modules and its axioms.

```sh
cd lean
lake update
lake exe cache get
lake env python -B ../tools/verify_lean.py
```

To rebuild the PDFs, download the pinned Source Han build fonts into a directory outside the repository with `python tools/fetch_source_han.py ../publication-fonts`. For English, use XeLaTeX or Tectonic and run `python tools/build_papers.py --font-dir ../publication-fonts`. For Chinese, install Marked 17 and Playwright, then use `node tools/build_readers.cjs --font-dir ../publication-fonts` with Chrome. Use `--modules /path/to/node_modules` to resolve build tools installed outside the repository. `--html-only --reports` builds report readers without the full Source Han fonts. Rendering engines may change PDF bytes. Rebuild in a separate checkout. [Font sources and notices](THIRD_PARTY_NOTICES.md)

The [archive checker](tools/check_archives.py) accepts private archive files as optional arguments. The tracked [file manifest](verification/files.json) authenticates the local release contents. The source archives remain with their custodian. [Publication and Pages workflow](PUBLICATION.md)
