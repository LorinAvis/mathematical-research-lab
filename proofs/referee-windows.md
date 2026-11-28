# Independent referee report on the conditioned Poisson window paper

**Verdict.** The small-value expansion, the independent uniform phase, the pointwise bound, the absolute-mean endpoint and the intermediate band estimates follow for the model defined in the manuscript. The two numerical routes to the coefficient 7900 apply to every real \(0<v<1\). I found an exact antecedent for the integer entrance measures in Green and Sawhney, beyond the comparison with their permutation theorem. Retaining the true lower limit of a geometric series also gives the independent corollary \(\lvert R(v)\rvert\le6850v^\alpha\) throughout the same interval. Neither argument gives a matching lower bound for the remainder.

I checked the eight TeX sources of *Small values and threshold frequencies for conditioned Poisson subsum sets*, retraced the probabilistic estimates, read the original comparison theorems and reran the full rational verification. The reviewed versions of **phase.tex**, **numeric-8400.tex**, **numeric-inputs.tex** and **constant-status.tex** have SHA-256 prefixes df79e58187a061c6, aa165935f3b51bd2, 1c8f6109476739cf and aedb9882bdc4ca59, respectively. The result concerns the actual Lebesgue measure of a union of infinite subsums in \([0,1]\). The auxiliary fair-coin probability on a separate, ordinary environment is \(g\).

## 1. The model, uniform inverse moments and small values

Let \(a=\log 2\), \(\xi_j=N_j-j\), \(Q_z\) be the positive Doob transform of the count walk started at \(z\), and \(P_d\) be the ordinary process through its first descent to \(-d\), followed by \(Q_1\). The prefix density for \(Q_z\) is the surviving height divided by \(z\). The next count under \(Q_z\) is the sum of independent \({\rm Pois}(1)\) and \({\rm Bernoulli}(1/z)\) variables. This gives a common exponential-moment bound for the total span under all the \(P_d\). Conditional locations stay independent and uniform within their prescribed unit time blocks. In particular, an exchangeable point label inside a block must be assigned before observing the locations.

* **Positive volume.** With current ordinary height \(y\), the mean sum of \(2^{-y}\) through killing, excluding the killing time, is \((1-2^{-y})/(2e^{-1/2}-1)\). With conditioned height \(b\), the expected number of visits to that height is at most \(2eb\). The latter bound uses a jump to \(b+1\) followed by avoidance of \(b\). Summing the two parts gives the potential bound 27 uniformly over starting states and stages. The ordered-time moment bound, allowing repeated times, is \(m!27^m\).
* **Conditional rank argument.** Take \(m\) independent pairs of fair labellings of the *same* point configuration. A new column stays in a fixed \(k\)-dimensional subspace with probability at most \(2^{-(m-k)}\), since \(k\) coordinates determine the rest. Multiplying these failure probabilities until the prescribed pivots \(s_1<\cdots<s_m\) costs at most \(2^{m(m+1)/2-\sum s_i}\). After fixing labels and nonpivot positions, the integer pivot matrix has absolute determinant at least one. Integrating the \(m\) remaining independent locations gives the factor \((4\delta/a)^m\prod_i 2^{j(s_i)}\). The sum over pivots is bounded by the elementary symmetric sum. Conditional on positions, the same-cell collision probability is \((\sum p_k^2)^m\). Cauchy–Schwarz on occupied cells and Fatou on shrinking neighborhoods of the compact support prove the inverse-volume estimate. These steps give \(I_m=2^{m(m+1)/2}(108/a)^m\) for \(2^dT_d\). The proof also covers deterministic count sequences for which its right-hand side is finite.
* **Cuts and large moments.** At a deterministic cut the exact identity \(zQ_z=\sum_{k=0}^{z-1}P_k\) follows by following the least height attained on the prefix. When a prefix has already switched, its suffix law is the current \(Q_z\). The positive mixture cancels the factor \(z\) in the prefix likelihood. The cap construction drops the restrictions *after* a last excess before using this deterministic-cut estimate. Tilting by \(u^{N_j}\), \(u=2^q\), changes the ordinary mean to \(u\). For \(b=2(1-1/q)\) the cap sum costs \(qu+O(u\log q)\) in the logarithm. The conditional rank bound contributes only \(O(q^2)\) there.
* **Reverse inequality, including \(d=0\).** Restrict the first count to be at least \(j\). In the following \(j\)-block prefix every admissible word uses at most \(2^j\) points and there are at most \((N_j+1)^{2^j}\) such words. For \(d\ge1\) the prefix has stayed ordinary. For \(d=0\), the component \(P_{z-1}\) of the suffix has weight \(1/z\), exactly cancelling the prefix factor \(z=1+N_j-j\). With \(j=\lfloor q-3\log_2(q+1)\rfloor\), Jensen and the uniform first positive moment of \(X_\ell\) give the reverse bound. The large-\(q\) assertion is uniform over all \(Y_d\), \(g\) and \(W=Xg\).
* **Strict and weak small-value thresholds.** Markov's inequality with \(q=(\log t-\log\log t)/a\) gives one side. For the other side prescribe \(n=\lceil(t+t/(\log t)^2)/a\rceil\) arrivals in \(j=\lfloor(\log t-4\log\log t)/a\rfloor\) blocks. Conditional on \(n\), the first-block binomial count exceeds \(j\) with probability tending to one. The number of admissible words and the chosen bounded suffix leave a strict margin below \(e^{-t}\). The logarithmic event cost is bounded above by \(n\log(n/j)-n+j+O(\log n)\). Since \(n/j\sim t/\log t\), this supplies the \(-1\) inside the parentheses of the expansion with the stated \(O(\log\log t/\log t)\) error. Uniformity does not require any atom-free hypothesis about \(Y_d\) or \(g\).

## 2. Entrance law, phase and comparison variable

The ordinary deficit walk is recurrent in the sense needed for downward first crossings. Under the killed-height transform of mass \(x\), reaching a lower positive height \(x-b\) has probability \((x-b)/x\) upon normalization. Neighboring barriers remove the possible distinction between an attained supremum and a left limit at a jump. Applying this calculation again to a suffix gives \(M_x|_{\{D_*<b\}}=M_b\), with \(D_*=\sup_{s\ge0}(s-N_s)\). Thus \(\sum_dP_d\) sends \(D_*\) to Lebesgue measure. Since \(D\le D_*\le D+1\), the discrete depth is \(\lfloor D_*\rfloor\) almost everywhere.

At a fixed time \(s<x\), the prefix is ordinary with suffix measure \(M_{x+N_s-s}\). Monotonicity of these measures allows passage to the sigma-finite limit for each suffix section. Prepending a complete first-descent segment increases \(D_*\) by exactly one. Its copies of the inner set have normalized total length equal to the previous \(X_d\), so \(X_d\) decreases to \(X\), and the uniform inverse bound gives \(X>0\). Inserting an empty interval of length \(s<1\) preserves \(\log_2 T+D_*\). One cannot assume that the corresponding prefix event is independent of \(X_d\). The independent extra outer descent segment in the proof gives the required replacement because its loss in \(L^1\) is exactly \(\mathbb E X_{d-1}-\mathbb E X_d\to0\). The empty-prefix event reads just that independent segment. Integrating the resulting rotation identity shows that \(J=\log_2 X+D_*-d\) and \(U=D_*-d\) are independent, with \(U\) uniform. Hence \(X=2^{J-1}2^{1-U}\). This uses a genuinely independent ordinary environment for \(g\).

For strict exceedance the reference count on nonnegative integer depths is \(\mathbb E(\lceil L+\log_2W\rceil)_+\), \(L=\log_2(1/v)\). Uniform phase gives the untruncated expectation \(L+\tfrac12+\mathbb E\log_2W\). Truncation costs at most \(v\mathbb EW^{-1}\), by summing the missing negative depths. This establishes the sign and the half-unit correction even when \(L\) is an integer.

## 3. Coupling and the three types of threshold estimate

At \(h=\inf\{j:2j-N_j\ge d\}\), the overshoot \(O\) is 0 or 1 and \(\ell=h-O\) is the remaining ordinary depth. Attach \(\widehat\omega_\ell\) from the independent reverse family. The reference uses the limiting \(X\) from that same family and an ordinary continuation of the outer process. Both windows lie below \(Z=X_\ell g_h\). With \(A=\mathbb E[(2Z-Y-W)/Z\mid\mathcal C]\), the clipping strip uses one prefix location chosen by label. The overlap uses two words on the same inner set and \(\int |K'\cap(K'+x)|\,dx=|K'|^2\). The unordered-pair factor \(1/2\) and the Jacobian \(2^{j+1}/a\) give \(2^{-d}X_\ell^2\sum_{j<h}2^{j-N_j}(1-2^{-n_{j+1}})/a\). Both factors matter in the numerical appendix.

Tilting through \(h\) costs \(2^{-z(r)d}\lambda^O\), where \(\lambda=e^{-\theta_r}\) and \(2\theta_r+\lambda-1=ra\). Beyond \(h\), every continuation uses its original conditional law. The reversed ratio sum has a moment of order \(b>r\), since its geometric factor \(2^{-b}\exp(\lambda(2^b-1))\) is strictly below 1 at \(b=r\). With \(u=\theta_r+\lambda-1\in(0,a)\), its logarithm at \(r\) is \(e^u-1-2u<0\). This strict margin pays for correlated count and inverse moments by Hölder. The conditional last-excess argument for \(Y^{-1}\) fixes all counts before applying the pivot estimate. For inverse-weighted clipping and overlap, deletion of a chosen point gives \(Y/2\le Y^-\le Y\) because every length is nonnegative. This allows density integration independently of the removed location and restores the inverse weight with a bounded factor. The outcome includes \(\mathbb E|Y^{-p}-W^{-p}|\ll_p2^{-\gamma d}\) for every fixed \(p>0\).

| Regime | Check and scope |
|---|---|
| \(p=1\) | The crossing log-length in \([t,2t]\) is bounded by both \(|Y-W|/t\) and \(2t|Y^{-1}-W^{-1}|\). Splitting at \(2^dv=1\) gives \(O(v^\gamma)\) after summing the absolute tail difference for each depth. |
| \(1<p<\infty\) | Given the stopped counts, on near crossings the integral of the crossing probability is at most \(2A\). The uniform phase bounds its supremum by \(C_m A^{1/2}\min(1,t^{m/2}B_m^{1/2})\) with \(B_m=1+\mathbb E(W^{-m}\mid\mathcal C)\). Interpolate conditionally, then tilt at \(r=(1+1/p)/2\). This gives \(z(r)\) using the strict reverse moment margin. The far-crossing exponent \(j\gamma/(j+\gamma)\) exceeds \(z(r)\) for some finite \(j\), for each fixed \(p>1\). The constants can depend on \(p\). |
| \(p=\infty\) | The same conditional-density bound applies at each specified threshold, so the endpoint is pointwise. It gives \(z(1/2)=\alpha\) on \(0<v<1\). The interior exponent exceeds the chord between the two endpoints by strict concavity of \(z\). Sharpness would require a lower bound. |

## 4. Finite numerical reductions and the 7900 claim

I reran the paper's full verifier including all signed-count and Fourier-grid cells, as well as the separate 7900 verifier. The former bounds the three multiple-disagreement costs from the squared one-block characteristic function and an ordinary Poisson Fourier damping factor. Actual future points can be obtained by adding points to an ordinary process and each fair-difference factor \((1+\cos tx)/2\) is nonnegative. In the one-disagreement row, seven blocks are integrated explicitly, with a \(15/16\) cutoff and a Chebyshev allowance for the remaining tail. For reproducibility, the enumeration discards any rounded positive or negative *length total* reaching 6 in the retained configurations. Missing safe mass only enlarges the claimed upper bound.

The Gaussian regularization in the energy argument is valid because the two conditional fair labellings are independent given the environment. The Gaussian Fourier multipliers increase to one and their products with the squared characteristic function are nonnegative. For the ordinary span, Poisson splitting gives the *annealed* complement identity \(\mathbb E(2g-1)_+=(\mathbb Eg)^2\). For deletion at level \(b\), the mixed-Poisson description is a marginal identity, obtained for each \(j\) from the independent recentered tail after the \(j\)-th arrival. It need not hold conditionally on the original span. The first four span cumulants suffice for the Hermite majorant and its interpolation error has the required sign on \(s\ge0\).

The replay gave \(3.069075,\,2.436013,\,273.954084\) as outward upper bounds for \(\mathbb EX^{-1},\mathbb Eg^{-1},\sup_d\mathbb EY_d^{-1}\), respectively. The four per-depth coefficients before rounding were at most \(243.392084,71.278074,227.782388,50.444162\). The estimate \(273\,2^{-\gamma d}\) for the mean relative loss includes \(d\le8\) by its trivial upper bound 2. For \(d\ge9\), the clipping and overlap estimates retain the \(1-2^{-n}\) disagreement factor and use an early/late split. In the early part the likelihood is inverted *before* extending the range of the sum. In the late part the walk restarts with a positive residual threshold, which allows the uniform \(5.4\) reverse bound.

For \(t=2^dv\) the two valid rows for \(d\ge9\) are

\[
 \Delta_d(t)\le72\,2^{-\alpha d}+51\,2^{-d/2},\qquad
 \Delta_d(t)\le\sqrt t(244\,2^{-\alpha d}+229\,2^{-d/2})
                  +\min(274t,273\,2^{-\gamma d}).
\]

At \(T=(72/244)^2\) the two main terms agree. With the physical row on \(t<T\), the full integer main sum divided by \(v^\alpha\) is at most \(5707.186474\), by convexity in the fractional rounding offset. For \(L\le32\), \(3675v^{\gamma/2}\) gives an upper normalized value \(7894.151736\). For \(L\ge32\), the first submitted optimization gives \(7880.850566\) before its adoption of the integer budget 7886. The separate-maxima calculation gives \(7887.511990\). Equal thresholds and the shared endpoint \(L=32\) are included. These are bounds on a continuum of thresholds; the independent variables used in the numerical grids only certify the auxiliary integrals.

### A corollary from the unused shallow terms

For \(L\ge25\) put \(b=1/2-\alpha\), so \(0.06060<b<0.06061\). Since \(T>1/16\), all integer depths \(d\le8\) are on the physical side of the extended main sum. The actual main sum starts at 9. Subtracting the exact extension on \(d\le8\) saves

\[
 v^{-\alpha}\sum_{d=-\infty}^8 244\sqrt v\,2^{bd}
       =244\frac{2^{9b}}{2^b-1}\,2^{-bL}
       >8000\,2^{-bL}.
\]

Keep the actual first-nine-row bound separately. There are at most \(L-11\) shallow fast rows since \(d\ge9\) and \(d<L+\log_2T<L-3\). The geometric deep-fast coefficient is at most \(51(244/72)/(1-2^{-1/2})<600\). Consequently the *combined* fast contribution minus the extension, normalized by \(v^\alpha\), is at most

\[
 [229L-9919]_+e^{-0.042L}
 \le\frac{229}{0.042e}\exp\!\left(-\frac{0.042\cdot9919}{229}\right)
 <325.252702.
\]

The positive part is needed when replacing \(b\log2\) by its lower bound \(0.042\). The far and initial terms decrease for \(L\ge25\). At 25 their normalized costs are at most \(792.841276\) and \(8.457838\), using \(\alpha<0.43940,\ \gamma>0.80986\). The large-\(L\) total is below \(6833.738290\). For \(0<L\le25\) the old exponent gives \(3675\,2^{25(0.43940-0.80986/2)}<6678.361784\). Thus the rounded coefficient 6850 works on the full claimed domain. This improvement uses the published row inequalities without changing the estimates of the random variables.

The following check uses rationals and the package's elementary exponential enclosures. It runs from the release root.

~~~python
from fractions import Fraction as Q
from runpy import run_path

f = run_path("verification/verify7900.py")
pow2, exp, ln2 = (f[name] for name in ("pow_two", "exp_bounds", "ln_two"))
alpha, gamma = Q(".43940"), Q(".80986")
lo, hi, c = Q(".06060"), Q(".06061"), Q(".042")
assert lo * ln2()[0] > c
assert Q(1, 16) < Q(72, 244)**2 < Q(1, 8)
assert 244 * pow2(9 * lo)[0] / (pow2(hi)[1] - 1) > 8000
assert 51 * Q(244, 72) / (1 - pow2(Q(-1, 2))[1]) < 600
fast = 229 * exp(-c * Q(9919, 229))[1] / (c * exp(Q(1))[0])
gap = gamma / (1 + gamma) - alpha
far = 274 * (1 + 1 / (1 - pow2(-gamma)[1])) * pow2(-25 * gap)[1]
initial = (274 * 511 + Q("7.5")) * pow2(-25 * (1-alpha))[1]
old = 3675 * pow2(25 * (alpha - gamma/2))[1]
assert Q("5707.186474") + fast + far + initial < Q("6833.738290")
assert old < Q("6678.361784") < 6850
~~~

## 5. Source comparison and scope of verification

* **Exact Poisson entrance precedent.** Green and Sawhney, Definition 16.1, Lemmas 16.2–16.3 and (16.2), pp. 89–90, give a measure \(\nu_m\) on arrival-time sequences. In the present notation \(\nu_m=\sqrt{2/\pi}\,M_{m+1}\) for each integer \(m\ge0\). Indeed, at arrival \(s_j\) the ordinary density is \(e^{-s_j}\) on its ordered simplex. Survival requires \(s_i<m+i\), and the terminal height multiplier is \(m+1+j-s_j\). Their equation has exactly these factors and the displayed normalization. Their (16.3) even restricts to paths attaining the specified minimum. Their Definition 7.1, (7.1), pp. 23–24, uses finite-prefix representation multiplicities near 1, and Theorem 1.1 concerns an invariant-set probability with periodic leading coefficient. I found no identification of this observable with the present true union volume or of their torus distribution with this paper's independent phase. The shared entrance kernel warrants an explicit attribution. [Green and Sawhney, §16.1](https://arxiv.org/pdf/2604.28116#page=89) · [Definition 7.1](https://arxiv.org/pdf/2604.28116#page=23)
* **Ordinary critical environment.** Peres, Simon and Solomyak, Proposition 1.2(c), covers \(\theta=1/\log2\) for ordinary intensity \(\theta\,dx/x\) and gives zero Lebesgue measure almost surely. Each \(P_d\) assigns mass one to a finite minimum-depth event that has ordinary probability zero. The positive conditioned volumes and their tail estimates consequently need the separate proof above. [Peres, Simon and Solomyak, Proposition 1.2](https://arxiv.org/pdf/math/0502200#page=3)
* **Regulator distribution.** Najnudel and Nikeghbali, Theorem 2.4 and Proposition 2.9 of their 2009 preprint, give the universal sigma-finite measure and the image law of the terminal increasing process \(A_\infty\). With initial value zero and ordinary \(A_\infty=\infty\) almost surely, its image is Lebesgue measure. The extra independence of uniform \(U\) and the compensated log-volume \(J\) requires the empty-prefix identity and reverse-limit argument. [Najnudel and Nikeghbali, Proposition 2.9](https://arxiv.org/pdf/0906.1782#page=14)
* **Occupation and threshold smoothing.** Fitzsimmons and Pitman give \(n!\) times the iterated Green-operator expression for moments of an additive functional up to Markov killing. Avikainen's Theorem 3.4(i), p. 5 of the preprint, bounds crossing probabilities at a specified threshold in terms of the bounded density of one variable and the \(L^q\) distance of a coupling, with exponent \(q/(q+1)\). The square-root smoothing and ordered-time methods have these antecedents. The present exponents \(z((1+1/p)/2)\) additionally use conditional interpolation, stopped tilting and summation over the depth. [Fitzsimmons and Pitman, published paper](https://www.stat.berkeley.edu/~pitman/kac.pdf) · [Avikainen, Theorem 3.4](https://arxiv.org/pdf/0712.3635#page=5)

The arithmetic reruns validate the finite enclosures. The probability kernels, disintegrations, almost-sure limits and exchanges of expectation above were checked by mathematical argument. A full proof-assistant verification of these steps and an exhaustive external priority determination remain unconfirmed. No lower estimate of order \(v^\alpha\), interior exponent optimality or optimal global coefficient follows from this audit.
