# A uniform constant at the square-root stopping exponent

Let \(a=\log 2\), \(f(u)=2u+e^{-u}-1\), \(\alpha=f^{-1}(a/2)/a\), \(\gamma=f^{-1}(a)/a\), \(\beta=\gamma/2\). In the conditioned Poisson subsum model of *Random window lengths and coverage frequencies*, the bound \(|R(v)|\le7900v^\alpha\) holds for every \(0<v<1\).

The improvement of the depth count and the value 7900 were proposed by ChatGPT and communicated with the proof by the project initiator. The first computation below was reconstructed independently by the Codex review. Its probabilistic inputs are those of the prior 8400 certificate, which are proved in the paper's numerical appendix. The submitted computation is checked separately below.

Write \(L=\log_2(1/v)\), \(t=2^dv\), \(T=(72/244)^2<1/8\). For \(d\ge9\), use the two frozen bounds for the absolute tail discrepancy

\[
72\,2^{-\alpha d}+51\,2^{-d/2},\qquad
\sqrt t\left(244\,2^{-\alpha d}+229\,2^{-d/2}\right)+\min(274t,273\,2^{-\gamma d}).
\]

Use the second branch for \(t<T\) and the first otherwise. The main terms on this common split cost at most \(5707.186474 v^\alpha\). To see how the integer cutoff is handled, put \(x=L+\log_2 T\), \(n=\lceil x\rceil\), \(u=n-x\). Extend the positive rows to all integer depths. After normalization, the two geometric sums equal \(244^{2\alpha}72^{1-2\alpha}\) times
\[
 2^{(1/2-\alpha)u}/(2^{1/2-\alpha}-1)
       +2^{-\alpha u}/(1-2^{-\alpha}).
\]
The latter function is convex and takes equal values at 0 and 1. This includes an integral split point. The one-sided budget is verified in the preceding numerical certificate.

For \(L\le32\) the earlier all-threshold coefficient gives
\[
 |R(v)|/v^\alpha\le3675\,2^{32(\alpha-\beta)}<7895 .
\]
For \(L\ge32\), only \(d\ge9\) is charged to the shallow fast term. Its number of indices is at most \(L-11\), since \(d<L+\log_2T<L-3\). After division by \(v^\alpha\), its cost is at most \(229(L-11)2^{-bL}\) with \(b=1/2-\alpha\). Write \(b_0=0.06060\); then \(b>b_0\). Using the maximum of \(x e^{-x}\) on \(x\ge0\) bounds this by \(229\,2^{-11 b_0}/(e b_0\log2)\). The other fast branch costs at most \(51(244/72)\,2^{-32b_0}/(1-2^{-1/2})\), summing from \(\lceil L+\log_2T\rceil\).

The far term summed over all integer depths has cost at most
\[
274\big(1+(1-2^{-\gamma})^{-1}\big)v^{\gamma/(1+\gamma)} .
\]
Indeed one may replace 273 by 274, split the two geometric sequences at their intersection and use convexity in the integer rounding as above, with shallow exponent one. The first nine rows and the reference correction cost at most \((274(2^9-1)+7.5)v\). Both normalized powers decrease for \(L\ge32\). Adding the four costs to the main bound gives an outward upper bound below 7889. These two ranges exhaust all real thresholds. This argument makes no optimality assertion.

The verification uses rational bounds for the exponential, the logarithm of two and both root equations. Run the two programs in the verification directory to reproduce the upstream row estimates and the final summation.

## Audit of the submitted joint optimization

The depth restriction is identical in the two proofs. The submitted proof optimizes the two fast contributions jointly: \(51(244/72)/(1-2^{-1/2})<590.089911<591.894978<600\), and \((1/2-\alpha)\log2>0.042\). The displayed submitted coefficient 591.894978 is a valid upper bound. For \(L\ge32\) use \(f(L)=[229(L-11)+600]e^{-0.042L}\). Its maximum is at \(L=1/0.042+11-600/229\) and is below 1410.714133. The four ceilings 5708, 1412, 765 and 1 give 7886. On the other side the certified ceiling is 7894.151736. This verifies the submitted proof on the full open interval, including its interior joining point, and gives the envelope \(\min(639v^{\beta/(1+\beta)},3675v^\beta,7900v^\alpha)\). The source is recorded as a user-transmitted ChatGPT contribution; the independent review and the earlier probability estimates are credited separately.
