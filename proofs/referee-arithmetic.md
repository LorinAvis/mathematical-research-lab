# Referee note on prime valuations and two counting constraints

This is an independent, AI-assisted proof check of the public manuscript *Prime valuations of affine forms and signed averages with counting constraints*. The labelled valuation comparison, the two-sample estimate, the change-of-acceptance bound on one sample and its periodic extension all follow with the stated fixed parameters. A condition needed for the weighted application has been made explicit in the manuscript. Sections 3 and 4 of this note give two matching lower bounds obtained during this review. The second gives an asymptotic equivalent for a genuine interval of the shortest allowed length. Full signed cancellation at that length remains open. [Manuscript](../papers/affine-prime-gates/main.tex) · [Research and review contributions](../papers/affine-prime-gates/credits.md)

## 1. The uniform comparison and its quantifiers

Fix \(k\), then take \(y,U\to\infty\) along any sequence with \(U\log U=o(\log y)\). Each interval has at least \(\lfloor y^U\rfloor\) integers. Primitive coefficients and the interval location may vary with both parameters. The error in Theorem 2.1 is a supremum over these instances. A single Haar input \(T_p\) supplies **all** labels at \(p\). Taking independent inputs for the labels would already give the wrong answer for repeated forms.

At depth \(e\), the capped vector changes on at most \(k\) classes modulo \(p^e\). Even merged roots cause one simultaneous increment per class, with signed measure norm at most two. A primitive form with \(p\mid a_i\) has no root there. With \(Y_0=\exp(6U\log U)\), capping has error \(O_k(Y_0^{-1/2}+y/J)\). For \(p\le\sqrt{Y_0}\), each next root modulus exceeds \(Y_0\). For \(p>\sqrt{Y_0}\), the sum of the square-hit probabilities suffices. The \(1/J\) boundary cost is paid per root, regardless of the size of its modulus.

In the product expansion, stop at the first \(m+1\) chosen primes and leave every later point mass intact. Their convolution norm is one. This yields the elementary symmetric majorant of degree \(m+1\) in the nonnegative local coefficient norms. The same CRT discrepancy bound transfers the signed polynomial **and its positive error majorant** to the interval. The low layer costs \(O_k(U^2\log U)\) in the logarithm of the numerator. In the high layers the coefficient of \(\log y\) is bounded by \(\sum_{j\ge0}(r+j+1)\rho^{-j}=(1+o(1))r\), where \(r=\lfloor(1-\epsilon)U\rfloor\), \(\rho=\max(2,\log(r+2))\). The overhead \(O_k((r+N)N+U)\) for \(N=O(1+\log\log y)\) layers is \(o(U\log y)\), even for slow \(U\). The cardinality of roots and the coefficient count enter different steps. No bound on the height of the forms is needed.

For the lower bound, projection onto \(A_1(t)=t\), \(1\le t\le\lfloor y^U\rfloor\), suffices. More than \(U/\alpha\) distinct primes in \((y^\alpha,y]\) cannot divide \(t\). Weighted draws in the model collide with probability \(O_\alpha(U^2/y^\alpha)\), giving the matching logarithmic constant on sending \(\alpha\uparrow1\). The lower bound need not hold for any one chosen affine family. For instance, \(A_i(t)=(\prod_{p\le y}p)(t+i)+1\) gives zero distance. Also, \(k\) cannot grow freely. The first \(k\) consecutive shifts identify the input modulo \(\prod_{p\le k}p\). Both examples respect primitivity.

For reduction to shifts, fix the caps before making a separate CRT shift for each label. Mask the primes dividing its slope. These operations recover the labelled capped law in both ensembles. Only after this step may the caps tend to infinity. This establishes equality of suprema at fixed \(y,J,k\). It supplies no single bounded shift vector valid for every cap.

## 2. Conditioning, the gates and the modulus

For the signed statements, \(k,K,D_0,T_0,c\) and the comparison constants for \(s\asymp R/\log R\) are fixed. Coefficients can move subject to the nonzero slopes and determinants and the exceptional-prime height \(\log E\le cL\). Tags, thresholds and complex phases are fixed within each sample, and phases at ordinary primes in the two live bands have the prescribed form. Allowing an observer to select a different threshold after seeing each \(t\) would change the averaging problem.

At an ordinary \(p\) the \(k\) roots are distinct, each of mass \(1/p\) and with next-power mass \(1/p^2\). Replacing their common-input vector by \(k\) independent Poisson counts costs \(O_k(p^{-2})\). On the event of one or zero hits the label, exponent, phase and count all agree. Summation above \(B\) costs \(O_k(B^{-1})\). The surviving low and high means are of orders \(M\) and \(R\). After fixing all other counts and exceptional states, the remaining permitted count is an integer interval in each band. Zero factors in a product make its constraint constant in that coordinate. They cause no extra boundary. Summation by parts on each Poisson mass function gives two separate factors of the reciprocal square root of its mean.

For an upper-root class modulo \(d\) one needs \((d,\prod_{q\le z}q)=1\) and \(d\le y^{1-\delta}\), \(\delta=R^{-1/2}\). Reparametrizing \(t=r+dn\) preserves Haar input at every \(q\le z\); the extracted content of a primitive form can have prime divisors only in \(d\). The interval in \(n\) has length at least \(\lfloor J'/d\rfloor\), enough to transfer the entire lower marginal with error \(O_D(R^{-D})\). This argument handles one upper prime or a pair. Applying it to every pair all the way to \(y\) would exceed the permitted modulus.

The two high-count predicates are respectively increasing and decreasing. Their truth values may be inspected separately along the path adding \(b\) to one coordinate at a time. This covers a change at any intervening vector \(N^0\le N\le N^0+b\mathbf1\), even if the combined acceptance at both endpoints happens to be false. Each constituent predicate contributes at most \(kb\) boundary levels, counted across the \(k\) one-dimensional tests. The first two conditional moments on \((z,y^{1/3}]\) and the first moment on \((y^{1/3},y^{1-\delta}]\) suffice. Two primes in the first band have product at most \(y^{2/3}\). The reciprocal mass of the second band is bounded. Its \(O(\log R)\) dyadic scales each cost \(O(R^{-1/2})\). The omitted top band costs \(O(\delta+1/\log y)\), including the class-endpoint errors. A change in an upper tag or a shared-hit test requires a primitive hit at a prime dividing \(E\), at total cost \(O_{k,c}(L/z+L/J')\). Existing conflicts of contents force failure in both readings. These facts establish Theorem 4.1 for the actual gates.

The periodic corollary permits shared primes between \(Q\) and the small-prime ranges. It uses the modulus condition \(Q\le J'/(2y)\) to retain enough inputs in **every** quotient class and \(\log Q=O(L)\) to retain the exceptional-prime budget. Re-extracting content is essential. Its factors above the partial phase cutoff contribute a deterministic unit which must be removed to recover the original partial phase.

In Proposition 5.1, fix \(\alpha,m\) and an assignment of the primes of \(m\) to labels. At most **one** residue class modulo \(Pm\) can be retained for that assignment. The final text states this explicitly. Allowing all lifts while keeping a single label would give \(p\) classes when \(k=1,\ m=p\nmid P\); the claimed one-marking count would fail. With uniqueness, the assumed uniform exceptional-prime budget on each quotient class, and \(\sum\pi_\alpha\le1\), the bound follows from the actual weight \(PJ'/J\le2/m\) and the rough squarefree Euler product. It applies to the chosen **complete** classes with \(m\le D_C\). It supplies neither a bound for arbitrary subsets of points in a class nor any estimate for the discarded shorter classes.

## 3. The two-band smoothing scale is attained

Take \(k=1,\ A_1(t)=t,\ g_1=E=1\) and no tags. For fixed upper array \(h=0\) and a chosen split \(Y\), let \(\mu_L=\sum_{B<p\le H}1/p\), \(\mu_H=\sum_{H<p\le Y}1/p\). Take \(\ell=1\). By setting both lower and upper thresholds equal to the corresponding integer part, require the two counts to be exactly \(\lfloor\mu_L\rfloor,\lfloor\mu_H\rfloor\). The lower count is eventually positive. Set all phases to one at \(p\le B\), and to \(-1\) afterwards. These are admissible parameters with \(\tau_1=0\).

After the \(O(B^{-1})\) replacement, the two counts are independent Poisson variables of the two displayed means. The phase on the accepted event is the fixed sign \((-1)^{\lfloor\mu_L\rfloor+\lfloor\mu_H\rfloor}\). The probability of any square in the two live bands has already been charged to the error. Stirling's formula gives

\[
 \big|\mathbb E_* F_Y(D_Y^*,0)\big|
 =\frac{1+o(1)}{2\pi\sqrt{\mu_L\mu_H}}.
\]

The same equivalent holds for the **real frozen-upper marginal** in either strict split of Theorem 3.2 because its valuation-array transfer error is \(o((MR)^{-1/2})\). Thus the uniform order of the fixed-upper smoothing bound is exact even for one label. More cancellation could hold for particular thresholds, or after further averaging over the upper array.

## 4. The change-of-gates bound is sharp at \(J'=\lceil y\rceil\)

Use the same single positive form on \(1\le t\le\lceil y\rceil\). Set \(\ell=m_1=1\), take \(C_H=C_L=\pi(y)+1\) so both upper caps are inactive, and put
\[
 \mu=\sum_{H<p\le z}\frac1p=K\log M-\log s-\log R+o(1)\sim KR,\qquad
 m_0=\lfloor\mu\rfloor .
\]
The low gate requires at least one low prime and no repeated low prime. It is the same for \(G\) and \(G^0\). The remaining high gate is the single lower threshold \(n\ge m_0\). All thresholds are deterministic.

For sufficiently large \(R\) choose
\[
 V=\frac{\log R}{\sqrt{\log\log R}},\qquad Y=y^{1/V},\qquad
 \lambda=\sum_{z<p\le Y}\frac1p=\log(R/V)+o(1)\sim\log R .
\]
Let \(N_0,N_1,N_2\) be the distinct prime counts of \(t\) in \((H,z],(z,Y],(Y,y]\). On this particular interval the product of the \(N_2\) distinct divisors is at most \(t\). Hence \(N_2\le\log\lceil y\rceil/\log Y\le V+1\). Put \(b=\lceil V+1\rceil=o(\log R)\). If \(L_0\) denotes low-gate passage, then
\[
 \{L_0,\,N_0<m_0\le N_0+N_1\}
 \ \subseteq\ \{G\ne G^0\}\
 \subseteq\ \{N_0<m_0\le N_0+N_1+b\}.
\]
Both bounding events only use primes through \(Y\). Theorem 2.1 transfers them to the independent-prime model with cost \(o(R^{-D})\) for every fixed \(D\), since \(\log J'\ge V\log Y,\ V\log V/\log R\to\infty,\ V\log V=o(\log Y)\). The Poisson replacement costs \(O(B^{-1})\). The resulting \(N_0,N_1\) are independent Poisson variables of means \(\mu,\lambda\). The independent low band passes with probability \(1-o(1)\) in this replacement because its mean tends to infinity.

For an upper bound condition on \(N_1\). At most \(N_1+b\) values of \(N_0\) satisfy the inequality. The maximal Poisson mass at mean \(\mu\) is \((1+o(1))/\sqrt{2\pi\mu}\). For a lower bound take \(w=\lfloor\lambda-\lambda^{2/3}\rfloor\); Chebyshev's inequality gives \(\Pr(N_1\ge w)=1-o(1)\). Each of the \(w\) central values \(N_0=m_0-j,\ 1\le j\le w\), has mass \((1+o(1))/\sqrt{2\pi\mu}\), uniformly. Indeed the factorial ratios relative to the mode have logarithm \(O((w+1)^2/\mu)=o(1)\). The upper and lower bounds agree, proving the genuine one-sample equivalent
\[
 \boxed{\displaystyle \Pr_{[1,\lceil y\rceil]}(G\ne G^0)
          \sim \frac{\lambda}{\sqrt{2\pi\mu}}
          \sim \frac{\log R}{\sqrt{2\pi K R}}.}
\]
This establishes the sharp uniform order of the **probability of a change**. It does not give a lower bound on a signed mean. The deterministic product bound used for the upper equivalent depends on the location and on \(A_1(t)=t\).

## 5. Residual arithmetic, finite and formal evidence

At the enlarged split, without strict slack \(W=R/(2\log R)\), the impossible-product event in Theorem 2.1 has model probability at least \(\exp(-R/2+(\log2+o(1))W)\). To see the second term, take \(\alpha=1-1/\log W\). Then \(h\log h=W\log W+W+o(W)\), the \(+h\) in Stirling's expansion cancels that \(W\), and \(\log W+\log\log W=\log R-\log2+o(1)\). Thus plain total variation already exceeds \((MR)^{-1/2}\) at this endpoint. The endpoint estimate for the **particular signed observables** is unresolved by this test.

For the physical full phase, the bilinear covariance of the retained phase with the erased primitive phase remains. The two-sample remainder also changes which upper states determine acceptance. A direct enumeration independent of the bundled checker gave the following exact rational numbers. Each row used the actual two affine values for acceptance; the mixed mean was computed by testing every ordered pair of lower and upper samples.

| Interval | Accepted | Actual partial mean at 13 | Full mean | Mixed mean at 13 | Full minus mixed |
|---|---:|---:|---:|---:|---:|
| 29–449 | 57 | \(13/421\) | \(13/421\) | \(3066/177241\) | \(2407/177241\) |
| 738–798 | 10 | \(0\) | \(-4/61\) | \(-14/3721\) | \(-230/3721\) |

Only \(t=750,768,774,798\) switch sign in the second row when restoring all phases above 13. This disproves the finite implication from a vanishing partial mean. It is compatible with asymptotic cancellation of a full mean. The four published Lean statements concern finite collision mass, finite-support overlap, monotone box boundaries and a finite weighted moment bound. The CRT and Poisson estimates, and both matching-order arguments in this note, have paper proofs. [Finite certificate](../papers/affine-prime-gates/certificate.json) · [Lean source](../papers/affine-prime-gates/lean/AffinePrimeGates.lean) · [Compilation receipt](../papers/affine-prime-gates/lean/receipt.json)

Tenenbaum's Theorem 1 and Lemma 7 cover the unshifted one-integer array through an injective encoding, with finer asymptotics in its ranges. Gorodetsky's Theorem 2.3 concerns the valuations of one sieve variable; Corollary 2.5 compares the prime-by-prime divisibility of a fixed polynomial beyond an initial segment. Multiplying the affine forms merges their labels, including the identity of the root that was hit. Ford's Theorem 1 concerns counts of one integer in disjoint prime sets. These are substantive antecedents for the comparison and Poisson steps. The full uniform labelled result and the two signed-observation statements remain appropriate subjects for human priority review. [Tenenbaum, corrected paper](https://tenenb.perso.math.cnrs.fr/PPP/EK.pdf) · [Gorodetsky, Theorem 2.3 and Corollary 2.5](https://arxiv.org/html/2608.14190v1#S2) · [Ford, Theorem 1](https://arxiv.org/pdf/2006.12650)

The contribution specific to this final review is the explicit sharpness analysis in Sections 3–4 and the check of the uniqueness hypothesis for marked classes. The earlier research project and prior independent reviews are credited in the manuscript's contribution record. Human peer review and worldwide priority are unconfirmed.

