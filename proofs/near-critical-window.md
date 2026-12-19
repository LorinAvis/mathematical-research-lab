# From critical coverage frequencies to a supercritical window law

**NC-U and NC-E · Working note** · 三色堇 (@LorinAvis, project initiator) · [中文](near-critical-window.zh.md) · [Credits](../CONTRIBUTIONS.md)

ChatGPT (Theory Cat, 理论猫) proposed the uniform formula, the two first-order corrections and their proof. The Codex group checked the argument internally, clarified the height and endpoint issues and derived the mean interpretation below. Independent review is pending. Section 8 describes the limited formal checks.

[Paper 1](../papers/poisson-windows/main.tex) counts critical layers on which a window is longer than $v$. [Paper 2](../papers/multitarget-hitting/main.tex) studies hitting probabilities under the ordinary Poisson law. [B1](poisson-bridge.md) integrates the critical frequency to get a one-target derivative. Keeping the entire frequency curve gives a relative approximation to a distribution, even at thresholds that are extremely small compared with the distance to criticality.

## 1. One uniform formula and two normalizations

Put $a=\ln 2$, $\lambda_c=1/a$ and $\lambda=\lambda_c+\delta$, with $\delta>0$. For a Poisson process of intensity $\lambda\,dx/x$ on $(0,1]$, write $K$ for the compact set of all subsums and $V=|K\cap[0,1]|$ for its Lebesgue window length. Define

$$
\lambda=\frac{\theta}{1-e^{-a\theta}},\qquad
\theta>0,\qquad q=e^{-a\theta},\qquad b=-\ln q=a\theta .
$$

The right hand side of the first equation increases strictly from $1/a$ to infinity. Use the critical layer laws $P_d$ and threshold theorem of Paper 1,

$$
 H(v)=\sum_{d\ge0}P_d(V>v)=x+c+R(v),\qquad
 x=\log_2(1/v),\qquad R(v)=O(v^\alpha)\quad(\alpha>0).
$$

Write $X$ for the limiting normalized whole-line length from critical reverse nesting. In an independent ordinary critical environment, include each point with probability one half independently, and let $g$ be the conditional probability given that environment that the resulting sum is at most one. Then $W=Xg$ and $c=1/2+\mathbb E\log_2 W$.

**NC-U.** As $\delta\downarrow0$,

$$
\boxed{\displaystyle
\sup_{0<v<1}\frac1b\left|
 \frac{\Pr_\lambda(V\le v)}{q^{H(v)}}-1\right|\longrightarrow0 .}
\tag{1}
$$

Equivalently, $\sup_{0<v<1}|-\ln\Pr_\lambda(V\le v)/b-H(v)|\to0$. The exact root matters because $x$ is unbounded.

**NC-E.** For fixed $0<v<1$, $\Pr_\lambda(V>v)/\delta\to2a H(v)$. Along every joint path $\delta\downarrow0,\ v\downarrow0$ we have $\Pr_\lambda(V\le v)=v^\theta(1-a\theta c+o(\theta))$. Thus for each fixed $t>0$,

$$
 \Pr_\lambda(\theta\ln(1/V)\ge t)
 =e^{-t}\big(1-a\theta c+o(\theta)\big).
 \tag{2}
$$

Using $2\delta$ in the normalization gives

$$
 \Pr_\lambda(2\delta\ln(1/V)\ge t)
 =e^{-t}\big[1+a\delta(t/3-2c)+o(\delta)\big].
 \tag{3}
$$

Neither correction can simply be evaluated at $t=0$. The proof first controls the distributions at arbitrary depths and then sums around a moving threshold.

## 2. Exact layers and two rates

Use time $s=-\log_2 x$ for a point of length $x$. The count $N_s$ has rate $\rho=a\lambda>1$. Set $D=\sup_{j\in\mathbb N_0}(j-N_j)$ and $\tau_d=\inf\{j\in\mathbb N_0:j-N_j=d\}$. Natural time in Paper 2 equals $as$. Its barrier of height $a$ corresponds to $D=0$, since first contact with level one in dyadic time can occur only at an integer.

We have $q=\exp[-\rho(1-q)]$ and $\nu=\rho q=b/(e^b-1)<1$. The likelihood of rate $\nu$ relative to rate $\rho$ up to integer time $j$ is $q^{N_j-j}$. It is $q^{-d}$ on $\{\tau_d=j\}$. Under rate $\nu$ the hitting time is finite almost surely. Summing over finite hitting times gives

$$
 \Pr_\lambda(D\ge d)=q^d,\qquad
 \Pr_\lambda(D=d)=(1-q)q^d.
$$

Let $P_{\delta,d}$ denote the conditional law at $D=d$. The stopped prefix has rate $\nu$ up to $\tau_d$, followed by an independent rate-$\rho$ suffix conditioned on $D=0$. This follows from the constant stopped likelihood and the strong Markov property. The prefix consists of $d$ independent identically distributed first descents. At $\delta=0$ take rate one before stopping and the critical conditioned law $Q_1$ afterwards, as in Paper 1. Thus $P_{0,d}=P_d$. On these layers put

$$
 T=|K|,\qquad X_{\delta,d}=2^dT,\qquad Y_{\delta,d}=2^d V .
$$

## 3. Uniform moments over all layers

For now take $0\le\delta\le\delta_0$ so that $\rho\le2$. Write $n_i=N_i-N_{i-1}$. All conditioning on block counts leaves the labelled times independent and uniform in their respective unit blocks. Assign labels independently of positions.

**Counts and positive moments.** At height $z\ge1$ above killing in the suffix, the next count $k$ has Poisson mass of rate $\rho$ multiplied by $h(z+k-1)/h(z)$, where $h(z)=1-q^z$ and at criticality $h(z)=z$. Relative to $1+\operatorname{Pois}(\rho)$, the ratio on $k\ge1$ is proportional to $h(z+k-1)/k$. Concavity and the nonnegative value of the numerator at $k=0$ make this ratio decreasing. Allowing the extra mass at zero gives stochastic domination by the shifted Poisson law. The prefix obeys the same domination. Successive quantile coupling bounds counts by independent copies of $1+\operatorname{Pois}(2)$, so the span bounded by $\sum_i2^{1-i}n_i$ has every fixed positive moment uniformly bounded.

Prepending a first descent of length $\tau$ with $\tau-1$ points makes a union of $2^{\tau-1}$ translates scaled by $2^{-\tau}$. Normalizing the next layer makes the total before overlaps equal to the previous normalized length. Reverse nesting therefore bounds $X_{\delta,d}$ and $Y_{\delta,d}$ by the original suffix span.

**Occupation.** Put $U_d=\sum_{j\ge0}2^{j-N_j-d}$. At a pre-stopping height $y=d+N_j-j>0$ the next conditional mean of the cost $2^{-y}$ is $2e^{-\nu/2}2^{-y}$. The multiplier is at least $2e^{-1/2}>1$. Telescoping until hitting zero or a finite cutoff bounds the expected pre-stopping sum by $(2e^{-1/2}-1)^{-1}$ from every height.

The suffix starts at height one. At a later height $z=1+d+N_j-j$ the relevant comparison law in Paper 2 has barrier $az$ and critical law $Q_z$. In particular the next block may be empty at $z>1$, which is impossible under $Q_1$. Here is a direct bound avoiding the comparison. From $z+1$ the conditioned probability of returning to $z$ is $q h(z)/h(z+1)$ by first hitting and survival. On each visit to $z$ the chance of a two-point block and no further return is

$$
 \frac{\rho^2e^{-\rho}}2\frac{h(z+1)-qh(z)}{h(z)}
 \ge \frac{1}{2ez}.
$$

Use $q=1$ with $h(z)=z$ at criticality. The expected number of visits to $z$ is at most $2ez$. The remaining mean cost in the suffix is at most $\sum_{z\ge1}2^{1-z}2ez=8e$ from every initial state. Thus $\sup_{\delta,d}\mathbb E U_d^2<\infty$ by ordering two times and conditioning at the earlier one, including ties.

**A count-dependent cut.** Put $J=\max(\{5\}\cup\{i\ge6:n_i>2i\})$. Poisson tails yield $\Pr(J\ge j)\le C\exp(-c_0j\ln j)$ with $c_0>0$. Hence $\mathbb E4^{N_J}$ is uniformly bounded by summing $(\mathbb E16^{N_j})^{1/2}\Pr(J=j)^{1/2}$, whose first factor grows at most exponentially. The length of all points after the cut is at most $\sum_{i\ge6}2^{1-i}(2i)=7/8$. For the suffix whole-line length $T^{(J)}$ in its own scale this gives $V\ge2^{-J}T^{(J)}$.

Condition on **all block counts**. The cut is fixed, the count is infinite and the dominating span finite almost surely. The deterministic-count [occupation and pivot lemma](../papers/poisson-windows/moments.tex) gives

$$
 \mathbb E[Y_{\delta,d}^{-1}\mid(n_i)]
 \le C2^{J-d}\sum_{r\ge0}2^{r-(N_{J+r}-N_J)}
 \le C 2^{N_J}U_d.
$$

Cauchy–Schwarz proves $\sup_{\delta,d}\mathbb E Y_{\delta,d}^{-1}<\infty$. This argument requires no stopping-time property of $J$.

## 4. A joint limit with no prescribed relation between the parameters

Along every $\delta\to0,\ d\to\infty$, allowing $\delta=0$, we claim

$$
 X_{\delta,d}\Rightarrow X,\qquad Y_{\delta,d}\Rightarrow W=Xg .
 \tag{4}
$$

**Fixed layers.** For fixed $d$ the density of the stopped prefix relative to its critical counterpart is $e^{(1-\nu)\tau_d}\nu^{\tau_d-d}$. It converges pointwise to one and has total integral one, giving total variation convergence by Scheffé's lemma. Replace the prefix by a common critical prefix at this cost. On a positive sequence $\delta\downarrow0$, the barrier coupling of Paper 2 gives decreasing suffix point sets with intersection of law $Q_1$. The largest configuration is summable. In its compact bit space each prescribed sum common to all subsum sets has nested nonempty closed representation sets, by requiring deleted positions to have bit zero. Their intersection is nonempty. The subsum sets thus decrease exactly to the limiting subsum set. Continuity from above gives convergence of $T,V$. The subsequence criterion handles general sequences tending to zero.

**Whole line.** As in the [reverse construction](../papers/poisson-windows/phase.tex), prepend independent rate-$\nu$ descents. Exchangeability gives the correct marginal at each depth. In one descent of length $\tau$, put $M_j=2^{j-N_j}$. Fix the inner layer of depth $k$. For two different prefix words, use the first block $j+1$ where they differ and integrate out one differing label chosen without inspecting positions. Its length has density at most $2^{j+1}/a$. For an inner set $A$, $\int|A\cap(A+u)|\,du=|A|^2$ by Tonelli. Two independent words agree on the first $j$ blocks with probability $2^{-N_j}$. The union loss is bounded by the sum over unordered pairs of overlaps. The scaled inner length is $2^{-\tau-k}X_{\delta,k}$ and there are $2^{\tau-1}$ words. Multiplying by the new normalization gives

$$
 \mathbb E[X_{\delta,k}-X_{\delta,k+1}\mid\text{inner layer}]
 \le C2^{-k} X_{\delta,k}^2\, \mathbb E_\nu\sum_{j<\tau} M_j .
$$

Here $M_{\tau\wedge n}\le2$, with pre-stopping multiplier $2e^{-\nu/2}>1$ and initial value one. Telescoping bounds the last expectation by $(2e^{-\nu/2}-1)^{-1}$. The second moment and summation give $\sup_{0\le\delta\le\delta_0,\ d\ge k}\mathbb E|X_{\delta,d}-X_{\delta,k}|\le C2^{-k}$ in reverse coupling. First take the fixed-$k$ limit and then $k\to\infty$.

**Actual window.** Fix $j<d$. The first $j$ blocks have ordinary rate $\nu$ since depth $d$ cannot yet be reached. The remaining depth is $\ell=d+N_j-j\ge d-j$. Let $\rho_j$ be the fair subsum law conditional on the prefix and $g_j=\rho_j([0,1])$. Take a whole reverse family independent of the prefix. Use its layer $\ell$, with normalized length $X'=X_{\delta,\ell}$ and span $S'$ in its own scale. The index $\ell$ depends on the prefix. Before overlaps and clipping, words of prefix sum at most one have combined normalized length $X'g_j$. Two losses bound the difference from $Y_{\delta,d}$.

1. Given prefix counts and inner configuration, the preceding pair estimate bounds the mean overlap by $C2^{-d}(X')^2\sum_{i<j}2^{i-N_i}$. Indeed the scale factor is $2^{d+2N_j-2j-2\ell}=2^{-d}$. Its expectation is $O(2^{j-d})$.
2. Clipping costs at most $X'\rho_j([1-2^{-j}S',1])$. On $S'>2^{j/2}$ the expected contribution is $O(2^{-j/2})$ by the second moments. Else enlarge to $[1-2^{-j/2},1]$ and use the uniform conditional mean bound for $X'$. For fixed $j$ take $\delta\to0$ in the distribution of the prefix. Next let $j\to\infty$. The critical fair prefix sum converges almost surely, and the complete fair sum has no atom at one. Given counts and bits, a selected label has a continuous position independent of the rest. With no selected point the sum is zero.

For fixed $j$, conditional on the prefix, the inner law depends only on $\ell\ge d-j$. The whole-line limit holds uniformly over these remaining depths by the sequential result just proved. Thus $(X',g_j)$ tends jointly to independent critical $X$ and critical $g_j$. Equivalently one can first truncate the tight count $N_j$ and remove the truncation. Finally $g_j\downarrow g$ in the same ordinary critical environment and both losses vanish. This gives (4).

## 5. Thresholds and endpoints

Write $F_{\delta,d}(u)=P_{\delta,d}(Y_{\delta,d}\le u)$. By the independent uniform phase of Paper 1, $W$ has a continuous distribution. Hence the two distribution functions for $\delta$ and zero converge uniformly to the same limit along every deep sequence in (4). At fixed depths possible jumps require attention.

No critical layer has an atom at $V=v$ for $0<v<1$. The [empty-prefix identity](../papers/poisson-windows/phase.tex) for $\mathcal U=\sum_dP_d$ is $\mathcal U|_{\{N_s=0\}}=e^{-s}(\mathcal T_s)_*\mathcal U$, where $\mathcal T_s$ prepends empty time $s$. For a fixed configuration the locally absolutely continuous function

$$
 f(s)=V(\mathcal T_s\omega)=2^{-s}|K\cap[0,2^s]|,\qquad
 f'(s)=a\big(\mathbf1_K(2^s)-f(s)\big)\quad\text{a.e.}
$$

has derivative zero almost everywhere on any fixed level set. At an interior level the displayed formula precludes zero derivative there, so that level set is null. Tonelli and the identity give $\int_0^1\mathcal U(V=v,N_s=0)\,ds=0$. Almost every path starts with a positive gap, proving the assertion.

The inverse moment excludes zero. Even if there is an atom at one, after the prefix replacement the finite-layer coupling decreases to the limit with $V\le1$. The indicators of $V=1$ converge too. Subtract that atom and apply uniform convergence of distribution functions with continuous limit to the remaining finite measures, then restore the atom and allow for the total variation cost. Rescaling by $2^d$ preserves the uniform distance. Every depth sequence has a constant or diverging subsequence. Consequently

$$
 \epsilon_\delta=\sup_{d\ge0,\ u>0}|F_{\delta,d}(u)-F_{0,d}(u)|\longrightarrow0.
 \tag{5}
$$

Only deep layers in the moving band are needed for (2) and (3) alone.

## 6. Summation at a moving threshold

Put $r=\lceil x\rceil$ and

$$
 e_{\delta,d}(x)=P_{\delta,d}(V>2^{-x})-\mathbf1_{\{d<x\}}.
$$

Markov's inequality with the first positive and inverse moments gives $|e_{\delta,d}(x)|\le C 2^{-|d-x|}$. At criticality $\sum_d e_{0,d}(x)=H(2^{-x})-r$. The exact layer weights give

$$
 \Pr_\lambda(V\le2^{-x})=q^r\left[1-(1-q)
 \sum_{d\ge0}q^{d-r} e_{\delta,d}(x)\right].
$$

For $b<a/2$ the weighted summands are bounded by $C e^{-a|d-x|/2}$. On $|d-x|\le J$ for fixed $J$, (5) bounds the probability differences by $\epsilon_\delta$ and $q^{d-r}\to1$ uniformly. Both tails outside this band are $O(e^{-aJ/2})$. Let $\delta\to0$ first and then $J\to\infty$. Uniformly in all $x>0$,

$$
 \sum_{d\ge0}q^{d-r} e_{\delta,d}(x)=H(2^{-x})-r+o(1).
$$

Since $H-r$ is bounded and $1-q=b+O(b^2)$, the bracket is $q^{H-r}+o(b)$. This leading factor is bounded away from zero. Division gives (1) without expanding the unbounded product $bx$.

## 7. The correction and the mean

For $Z=\ln(1/V)$, (1) at $v=e^{-L}$ and boundedness of $R$ give, uniformly for $L>0$,

$$
 \Pr_\lambda(Z\ge L)=e^{-\theta L}
 \big[1-a\theta\{c+R(e^{-L})\}+o(\theta)\big].
$$

Take $L=t/\theta$ for (2) whenever $t/\theta\to\infty$. At $t=0$ the boundary term matters, since $H(1)=0$ gives $c+R(1)=0$. From $\delta=\theta/2+a\theta^2/12+O(\theta^4)$ we get $\theta=2\delta-(2a/3)\delta^2+O(\delta^3)$. Substitution of $L=t/(2\delta)$ gives (3) for fixed positive $t$. For $t=\delta^{-1/2}$ the exponential expansion adds $a^2\delta/18+o(\delta)$ inside the bracket. The approximate root loses uniform first-order accuracy.

The group observed that $\int_0^\infty|R(e^{-L})|\,dL<\infty$ by Paper 1. The integrated relative remainder against $e^{-\theta L}$ is $o(1)$. Integrating the last display yields

$$
 \boxed{\displaystyle c=\frac1{\ln 2}
 \lim_{\theta\downarrow0}\left(\frac1\theta-\mathbb E_\lambda\ln(1/V)\right).}
$$

Here $1/\theta$ is the mean maximal deficit in natural time by Paper 2. This identifies a limiting difference of means and leaves the sign of $c$ open.

## 8. Proof inputs and scope

- [Counts and pivots](../papers/poisson-windows/moments.tex), [reverse nesting and phase](../papers/poisson-windows/phase.tex), [overlaps and clipping](../papers/poisson-windows/coupling.tex) and [barrier coupling](../papers/multitarget-hitting/main.tex) are the upstream proofs. Their sources are unchanged since [4df7b94](https://github.com/LorinAvis/mathematical-research-lab/tree/4df7b94c650be7d0ef00eb948d263a26a5bb59ee).
- [Rational checks](../verification/window_band.py) cover examples of the stopped likelihood, counts, cut and threshold identities. Four [Lean lemmas](../lean/WindowBand.lean) check a geometric tail, layer subtraction, dominated moving summation and an exponential remainder. The stochastic model, moments, convergence, atom arguments and final theorems rely on the mathematical proof.
- The fifth lemma checks a mixing identity in the separate [fixed-intensity candidate](supercritical-window-tail.md). No fixed-intensity tail or inverse-moment continuation is used above.
