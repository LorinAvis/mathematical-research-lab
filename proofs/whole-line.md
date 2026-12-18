# Exact lower limits for whole-line subsum lengths

**Research note · Stages 67–68** · 三色堇 (@LorinAvis), project initiator · [中文](whole-line.zh.md) · [Evidence](../data/whole-line.json)

The slope of the negative-moment deficit and the gap between small deviations and negative moments have lower limits **3/2** and **9/8**. A typical-parameter result gives simultaneous attainment. A separate short-chord estimate prevents downward excursions. Whether there are exceptional upward excursions remains open.

This note proves the implication from three stated model inputs. Their long probabilistic proofs are outside this excerpt. The claims concern the whole-line factor. Applying them to a conditioned window requires a further argument.

## 1. Model and normalization

Write $a=\ln 2$. Start at integer depth $d\ge0$. Before block $r\ge0$ let $C_r$ count earlier points and let the height be $d+C_r-r$. Until the first visit to zero, use fresh Poisson counts of mean one. From that visit on, at height $u$, use a fresh Poisson count of mean one plus an independent Bernoulli of parameter $1/(1+u)$ given the past. Conditional on the counts, sample all points independently with density $1/(ax)$ on their respective blocks $(2^{-r-1},2^{-r}]$.

Let $X_d$ be $2^d$ times the Lebesgue measure of the set of all subsums of the points with coefficients zero or one. Include the limiting depth $X_\infty$ under the reverse coupling. We take positivity, existence of this limit and finiteness of all positive-order inverse moments as model prerequisites.

For real $p>1$ set $N=p\ln p$, $H=\sqrt{N/a}$ and $B=aH$. In particular $HB=N$. Use $h=3/2$, $k=h^2/2=9/8$. Write

$$
D_j(p)=ap^2/2-\ln \mathbb E X_j^{-p},\qquad
Q_i^\triangleleft(p)=-\ln \Pr(X_i\triangleleft 2^{-p})-ap^2/2.
$$

$$
S_j=D_j'/B,\qquad g_{ij}^\triangleleft=(Q_i^\triangleleft-D_j)/N.
$$

Each index ranges independently over the nonnegative integers and infinity. Differentiate at fixed depth before selecting it. Both strict and weak lower tails are allowed, $\triangleleft\in\{<,\le\}$.

## 2. Inputs and claim

1. **Depth comparison (S60-D and reverse coupling).** Uniformly in $j$, $|D_j-D_\infty|=O(\ln p)$.
2. **Typical attainment (S67-PH).** For an integer sampled uniformly in $[n,2n]$, the sum $\sup_j|S_j-h|+\sup_{i,j,\triangleleft}|g_{ij}^\triangleleft-k|$ tends to zero in probability over the parameter. This special case suffices here.
3. **Short chord (S68-T1).** For each fixed $0<t<1/100$,

$$
\liminf_{p\to\infty}
\frac{D_\infty(p)-D_\infty(p-tH(p))}{N(p)}
\ge ht-t^2/2.
$$

**Claim (S68-P1).** Over either real parameters or integers, taking the extrema over all indicated choices,

$$
\liminf_{p\to\infty}\inf S=\liminf_{p\to\infty}\sup S=3/2,
$$

$$
\liminf_{p\to\infty}\inf g=\liminf_{p\to\infty}\sup g=9/8.
$$

## 3. Proof

Under the probability tilted by $X_j^{-p}/\mathbb E X_j^{-p}$,

$$
D_j''(p)=a-\operatorname{Var}_{j,p}(\ln X_j)\le a.
$$

Nearby inverse moments dominate two logarithmic derivatives on $X_j<1$. On $X_j\ge1$ the logarithmic factors times a fixed negative power are bounded.

Fix $t$ as above. Solve $P-tH(P)=p$ on the increasing tail, which exists since $H'=o(1)$. Then $\delta=P-p\sim tH(p)$ and $N(P)\sim N(p)$. Apply the chord input at $P$ and compare depths at both ends. The loss $O(\ln P)$ is negligible against $N$. Uniformly in $j$,

$$
(ht-t^2/2-o(1))N(p)\le D_j(P)-D_j(p)
\le \delta D_j'(p)+a\delta^2/2.
$$

Divide by $\delta B(p)>0$ before passing to the lower limit. This gives $\liminf\inf S\ge h-t$. Now let $t$ decrease to zero.

For any fixed $v>0$, integrate this uniform lower bound at fixed depth from $p$ to $p+vH(p)$. The scale $B$ varies there by a relative $o(1)$. Hence the increment in $D_i$ is at least $(hv-o(1))N$. Markov's inequality at order $q=p+vH$ gives, for either endpoint convention,

$$
Q_i^\triangleleft(p)\ge D_i(q)-a(q-p)^2/2
=D_i(q)-v^2N/2.
$$

Compare $D_i(p)$ with $D_j(p)$ and set $v=h$. This gives $\liminf\inf g\ge h^2/2$. Finally the typical input supplies a sequence of integers on which both suprema of absolute errors vanish. This proves attainment for the two upper envelopes as well, over integers and therefore over the reals. An arbitrary sparse subsequence inherits only the lower bounds.

## 4. What the estimates leave open

The rate in S68-Q1 uses an extra moving-step estimate. Put $L=\ln P$. At $t=1/L$, assume the normalized chord is at least $ht-O(\ln L/L^2)$. The same division costs a factor of order $L$, and the curvature correction is $O(1/L)$. Since $H(P)/H(p)=1+O((P-p)/p)$, integration and Markov give both one-sided errors of order $O(\ln\ln p/\ln p)$. A fixed-step liminf alone does not justify this substitution.

For a simple warning, modify a constant sequence by adding one on powers of two. It still converges in probability on uniform integer windows $[n,2n]$ and has the same lower limit, yet the upper limit increases by one. This example concerns the logical gap only. The whole-line upper limits remain open.

[Selected inputs and source hashes](../data/whole-line.json) · [Lean coverage](../verification/lean.json) · [Finite arithmetic checks](../verification/whole_line.py) · [AI contributions](../CONTRIBUTIONS.md)

The Lean excerpts cover individual reductions. The finite tests check exact examples. Neither certifies the three model inputs. This is an AI-assisted working note with no claim of external peer review or priority.
