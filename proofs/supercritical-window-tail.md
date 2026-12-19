# Small windows at fixed supercritical intensity and the first inverse-moment pole

**Candidate supplement · Separate review pending** · 三色堇 (@LorinAvis, project initiator) · [中文](supercritical-window-tail.zh.md) · [Credits](../CONTRIBUTIONS.md)

The Codex research group derived and internally cross-checked this extension of [Theory Cat's uniform approximation](near-critical-window.md). The phase law, quantitative small-value tail, coefficient derivative and meromorphic continuation remain candidates for independent review. The proof of NC-U does not use this supplement.

## 1. Statements

Fix a finite $\Theta>0$ and take $0<\theta\le\Theta$. Set

$$
 a=\ln 2,\quad b=a\theta,\quad q=e^{-b},\quad
 \lambda=\theta/(1-q),\quad \rho=a\lambda,\quad \nu=\rho q=\rho-b\in(0,1).
$$

For intensity $\lambda\,dx/x$ on $(0,1]$, let $K$ be the compact set of subsums and $V=|K\cap[0,1]|$. In time $s=-\log_2 x$ the count $N_s$ has rate $\rho$. Write $D_*=\sup_{s\ge0}(s-N_s)$, $D=\sup_{j\in\mathbb N_0}(j-N_j)$ and $F_\theta(v)=\Pr_\lambda(V\le v)$.

**NC-P and NC-T.** Let $X_{\theta,\infty}$ be the reverse whole-line limit at this intensity. In an independent ordinary environment of dyadic rate $\nu$, let $g_\nu$ be the conditional probability that the fair subsum is at most one. Put $W_\theta=X_{\theta,\infty}g_\nu$. The proposed estimate, uniform over $0<v\le1$, is

$$
 \boxed{\displaystyle F_\theta(v)=v^\theta\{A(\theta)+O_\Theta(\theta v^{1/4})\},
 \qquad A(\theta)=\frac{1-e^{-a\theta}}{a\theta}
                    \mathbb E W_\theta^{-\theta}>0 .}
 \tag{T}
$$

The leading constant is independent of the dyadic phase. The exponent $1/4$ is a convenient power with no optimality claim.

**NC-C.** With $A(0)=1$ and $c=1/2+\mathbb E\log_2 W_0$ from [Paper 1](../papers/poisson-windows/main.tex),

$$
 A'(0+)=-ac,\qquad \mathbb E_\lambda\ln(1/V)=1/\theta-ac+o(1).
 \tag{C}
$$

In $\delta=\lambda-1/a$ coordinates the leading term is $1/(2\delta)$ and the constant is $a/6-ac$. The [main note](near-critical-window.md) derives the mean directly without (T).

**NC-M.** The ordinary window transform $M_\theta(s)=\mathbb E_\lambda V^{-s}$ continues meromorphically from $\Re s<\theta$ to $\Re s<\theta+1/4$. The only pole in this open half-plane is simple at $s=\theta$, with residue $-\theta A(\theta)$. This assertion concerns the ordinary window only. It gives no continuation of the whole-line moment spectrum.

## 2. Reverse nesting and uniform estimates

[Paper 2](../papers/multitarget-hitting/main.tex) gives $\Pr(D_*>t)=e^{-bt}$ after conversion from natural time. Since $D\le D_*\le D+1$ and $D_*$ is continuous, $D=\lfloor D_*\rfloor$ almost surely. Index the layers by $\theta$ here, writing $P_{\theta,d}$ for the law at $D=d$ of mass $(1-q)q^d$. By [the stopped likelihood](near-critical-window.md), the prefix has rate $\nu$ until first reaching deficit $d$, and the independent suffix has rate $\rho$ conditioned on $D=0$. At zero use the critical layer of Paper 1.

Write $X_{\theta,d}=2^d|K|,\ Y_{\theta,d}=2^dV$. Starting at layer zero, prepend independent first descents of rate $\nu$. A descent of length $\tau$ contains $\tau-1$ points. The normalized whole-line length is decreasing, with the correct marginal at every depth. The following estimates hold throughout $0\le\theta\le\Theta$.

**Moments.** In the count argument in §3 of the main note replace the upper rate two by $R_0=\max(2,a\Theta/(1-e^{-a\Theta}))$. The dominator becomes $1+\operatorname{Pois}(R_0)$. The chance of escaping a height $z$ on each visit is at least $p_*/z$, where $p_*=\min_{1\le r\le R_0} r^2e^{-r}/2>0$. The pre-hitting cost multiplier remains at least $2e^{-1/2}$. Thus the expected remaining sum of the costs in $U_d=\sum_{j\ge0}2^{j-N_j-d}$ is bounded by $C_{R_0}$ from every state. Order the $m$ times in a power, allowing ties. Conditioning at the penultimate time and summing the last cost, then iterating, gives $\mathbb E U_d^m\le m! C_{R_0}^m$ for positive integers $m$.

For the same count-dependent cut $J$ the tail estimate uses $(eR_0/(2i))^{2i}$ for large $i$, so $\mathbb E e^{tN_J}$ stays bounded for every fixed $t>0$. Conditional on all counts, the [deterministic pivot bound](../papers/poisson-windows/moments.tex) gives $\mathbb E[Y_{\theta,d}^{-m}\mid(n_i)]\le C_m2^{mN_J}U_d^m$. Cauchy–Schwarz gives uniform inverse moments of every fixed order, using a larger integer for noninteger orders. Positive moments follow from the starting span and reverse monotonicity. Thus $X_{\theta,d}\downarrow X_{\theta,\infty}>0$ almost surely and in mean.

**Comparison.** In the coupling of §4 of the main note, take $j=\lfloor d/2\rfloor$ for $d>0$, with $d=0$ covered by first moments. The ordinary outer process has rate $\nu$ and is independent of the reverse family. After $j$ blocks the inner depth is $\ell=d+N_j-j\ge d-j$. The pair calculation bounds the conditional mean overlap by

$$
 2^{-d} X_{\theta,\ell}^2 a^{-1}\sum_{i<j}2^{i-N_i},
$$

whose mean is $O_\Theta(2^{j-d})$. The stopped drift for one descent likewise gives $\mathbb E|X_{\theta,\ell}-X_{\theta,\infty}|\ll_\Theta2^{-\ell}$ for deterministic $\ell$, then conditionally on the prefix.

To bound clipping, let $\pi_j$ be the conditional fair prefix sum law and set

$$
 L_j^*=\max\big(\{2\}\cup\{2^i/a:1\le i\le j,\ \sum_{r=i}^j2^{1-r}n_r\ge1/2\}\big).
$$

If width $w$ is independent of prefix positions given the counts, then $\mathbb E[\pi_j([1-w,1])\mid(n_r)_{r\le j},w]\le L_j^*w$. For $w\ge1/2$ this is immediate. Otherwise fix the bits. The first selected block must pass the span test for the sum to reach the band. Integrate one selected label there, whose length density is at most $2^i/a$. For every qualifying $i$, $\sum_{r\ge0}2^{-r}n_{i+r}\ge2^{i-2}$. The left side has a uniformly bounded exponential moment at one under the ordinary outer law. Summing $2^i\exp(-2^{i-2})$ gives $\sup_j\mathbb E L_j^*<\infty$.

Given prefix counts and the reverse family, take $w=2^{-j}S'$ with $S'$ the selected inner span. Integrate prefix positions first and use the uniform bound on $\mathbb E[X_{\theta,\ell}S']$ at each deterministic depth. The mean clipping loss is $O_\Theta(2^{-j})$. For the change from the fair prefix probability to $g_\nu$ use the independent ordinary continuation span in place of $S'$. The limiting whole-line factor is independent of that entire outer process. Adding these costs gives $O_\Theta(2^{j-d}+2^{-j})$, hence

$$
 \mathbb E|Y_{\theta,d}-W_\theta|\le C_\Theta 2^{-d/2}.
 \tag{L}
$$

By lower semicontinuity under weak limits, $W_\theta$ has all the same fixed-order moment bounds. Also $W_\theta\Rightarrow W_0$ as $\theta\downarrow0$ by (L) and the fixed-layer limit, taking depth large after the fixed-depth comparison. This gives no power rate in $\theta$. Sections 3–5 use no uniform frequency formula.

## 3. The phase and its independence

At layer $d$ let $U=D_*-d$. Its marginal density is $b e^{-bu}/(1-q)$ for $0<u<1$. Prepending a first descent raises $D_*$ by exactly one. Indeed the continuous deficit during that segment is at most one, and the remaining process starts at deficit one. Thus all reverse layers share $U$. Put

$$
 J_d=\log_2 X_{\theta,d}+U,\qquad J=\log_2 X_{\theta,\infty}+U.
$$

Fix $0<s<1$. An empty prefix of length $s$ raises $D_*$ by $s$ and scales $|K|$ by $2^{-s}$, leaving $\log_2|K|+D_*$ unchanged. A target layer $d\ge1$ comes from that layer or its predecessor, with relative weight $q^{-1}$ for the predecessor. For $A_s=\{U\ge1-s\}$, bounded continuous $f$ and bounded Borel $\phi$ on $[0,1)$, independent increments give

$$
 \mathbb E_{\theta,d}\!\left[\mathbf1_{\{N_s=0\}}f(J_d)\phi(U)\right]
 =e^{-\rho s}\mathbb E\!\left[
  (\mathbf1_{A_s^c}f(J_d)+q^{-1}\mathbf1_{A_s}f(J_{d-1}))
      \phi(\{U+s\})\right].
$$

Braces here denote fractional part. On the left, add a fresh outer descent to layer $d-1$. The new normalized length is at most $X_{\theta,d-1}$ and the mean difference goes to zero. It tends in probability to $X_{\theta,\infty}$, keeping $U$ unchanged. The empty-prefix event sees only the fresh descent, which lasts at least one. It has probability $e^{-\nu s}$ and is independent of the inner layer. Replacing the new length by its positive limit in the bounded continuous factor costs $o(1)$ in mean. Passing to the limit gives

$$
 \mathbb E[f(J)\phi(U)]=
 \mathbb E[e^{-bs+b\lfloor U+s\rfloor}f(J)\phi(\{U+s\})].
$$

Set $\phi(u)=e^{bu}\psi(u)$ and integrate in $s$ from zero to one. Under the normalized weight $e^{bU}$ the phase is uniform and independent of $J$. Undoing a weight depending only on $U$ preserves independence. Under the original law $U$ thus has the stated truncated exponential density independently of $J$. This step makes no finite-layer independence assertion.

## 4. Removing integer rounding

Put $Z=J+\log_2g_\nu$ and $R_*=2^Z$. Then $W_\theta=R_*2^{-U}$ with $R_*$ independent of $U$. For $x=\log_2(1/v)$ the reference sum is

$$
 F_*(v)=(1-q)\sum_{d\ge0}q^d\Pr(W_\theta\le 2^{d-x})
 =\mathbb E q^{\max(0,\lceil x+Z-U\rceil)}.
$$

Condition on $Z$. For $y=x+Z=m+r>0$, with $m$ integral and $0\le r<1$, the conditional mean is $q^m[1-(1-q)\Pr(U<r)]=q^{m+r}$. For $y\le0$ it is one. Consequently

$$
 F_*(v)=\mathbb E q^{(x+Z)_+},\qquad
 A=\mathbb E q^Z=\frac{1-q}{b}\mathbb E W_\theta^{-\theta},
$$

using $\mathbb E e^{bU}=b/(1-q)$. With $R_*\ge W_\theta$ and $e^t-1\le te^t$ for $t\ge0$,

$$
 0\le v^\theta A-F_*(v)
 \le\theta v^\theta\mathbb E[R_*^{-\theta}\ln(v/R_*)\mathbf1_{\{R_*<v\}}]
 \le4\theta v^{\theta+1/4}\mathbb E R_*^{-\theta-1/4}.
$$

This retains the factor $\theta$. A uniform phase would in general give the wrong answer.

## 5. Cost of replacing the actual layers

Take an integer $M\ge2\Theta+2$. Conditional change of variables given $R_*$ and the first and $M$th inverse moments give the density bound

$$
 f_\theta(w)\le C_\Theta w^{-1}\Pr(R_*\le2w)
 \ll_\Theta\min(1,w^{M-1}).
$$

Let $L_d=C_\Theta 2^{-d/2}$ from (L). The absolute difference $E_d(t)$ of the two distribution functions at $t$ is at most $L_d/h+\Pr(|W_\theta-t|\le h)$. For $t\ge1$ take $h=\sqrt{L_d}$. For $0<t\le1$ take $h=\sqrt{L_d/t^{M-1}}$. If $h\le t$, use the density on $[0,2t]$. If $h>t$, both left tails are $O_\Theta(t^M)$ by the inverse moments and $t^{M+1}<L_d$. Thus

$$
 E_d(t)\ll_\Theta 2^{-d/4}\min(1,t^{(M-1)/2}).
$$

Set $t=2^{d-x}$. For $d<x$ the growth of $q^{d-x}$ is absorbed since $(M-1)/2-\theta-1/4\ge1/4$. For $d\ge x$ use the global bound. Hence

$$
 |F_\theta(v)-F_*(v)|\ll_\Theta
 (1-q)q^x 2^{-x/4}\sum_{d\ge0}2^{-|d-x|/4}
 \ll_\Theta\theta v^{\theta+1/4}.
$$

Together with §4 this proves (T) within the candidate argument. The small factor comes from the layer mass $1-q$.

## 6. Mean, derivative and pole

Uniform positive and negative moments imply $\mathbb E\ln W_\theta\to\mathbb E\ln W_0$. Bound the Taylor remainder by $|e^z-1-z|\le |z|^2 e^{|z|}/2$. Then

$$
 A(\theta)=(1-b/2+O(b^2))(1-\theta\mathbb E\ln W_\theta+O(\theta^2))
 =1-a\theta c+o(\theta).
$$

Integrate (T) at $v=e^{-y}$ over $y\ge0$ to get $\mathbb E\ln(1/V)=A(\theta)/\theta+O_\Theta(\theta)$, giving (C).

Set $D_\theta(v)=F_\theta(v)/v^\theta-A(\theta)$. For $\Re s<\theta$, integrate $V^{-s}=1+s\int_V^1 v^{-s-1}\,dv$ using (T) for absolute integrability. This yields

$$
 M_\theta(s)=1+\frac{sA(\theta)}{\theta-s}
       +s\int_0^1v^{\theta-s-1}D_\theta(v)\,dv .
 \tag{M}
$$

The integral converges absolutely and uniformly on compact subsets of $\Re s<\theta+1/4$, even with any fixed power of $|\ln v|$ inserted. Thus it is holomorphic there. The residue is negative and the real transform tends to positive infinity from below the pole. The actual boundary of continuation is undetermined.

**Comparison with NC-U.** Equations (T) and (C) recover the joint small-threshold formula. Away from zero, fixed-layer convergence and the positive moments bound the layer tails uniformly. Conversely NC-U and the expansion of $A$ give $D_\theta(v)/\theta\to-aR(v)$ uniformly on $0<v\le1$. Equation (T) supplies the additional majorant $C_\Theta v^{1/4}$. After subtracting the first two terms in (M), continuing across the removable singularity and dividing by $\theta$, the result converges locally uniformly on $\Re s<1/4$ to

$$
 -a s\int_0^1 v^{-s-1}R(v)\,dv .
$$

This uses no second derivative of $A$. Only this last comparison invokes NC-U.

## 7. Checks and status

The [rational tests](../verification/window_band.py) include 1,242 clipped-ceiling cases and a counterexample to substituting a uniform phase. The [Lean module](../lean/WindowBand.lean) checks the algebra of the phase mixture in phase_mix. Independence, coupling, complex integration and the pole rely on written arguments. This supplement awaits separate review and was outside the two earlier review rounds.
