# How far can a fourth-order peak fall in a sign sequence?

**SC-S2 · Research note** · 三色堇 (@LorinAvis), project initiator · [中文](sign-peaks.zh.md) · [Construction and proof](sign-construction.md) · [Credits](../CONTRIBUTIONS.md)

At length $n$ we inspect lags up to $n^\theta$. Under the scan bound in §2, a peak just outside this range must be small when the inspection range reaches it. How many new signs can this take? The answer depends on whether the height of the peak is fixed across the class of sequences. There are also three different times to keep track of. A fixed fractional drop, the end of the cancelling window and the first inspection of the lag need not coincide.

Use Haar probability on the unit circle and ordinary Laurent coefficients, including repeated indices. Write

$$
 B_h(F)=[z^h]|F|^4,\quad A_F=B_0(F),\quad
 M_F=A_F+2\sum_{1\le j<L}|B_j(F)|.
$$

The factor two accounts for both signs of the lag. For signs $a_j\in\{-1,1\}$, write $P_n=\sum_{j<n}a_j z^j$ with $j\ge0$, and $B_h(n)=B_h(P_n)$. The identities below also apply to complex coefficients.

## 1. Endpoint bounds without a construction

Let $n,k,L\ge1$ be integers. Suppose $P$ has frequencies in $[0,n)$, $U$ in $[0,k)$, and $Q=P+W$ with $W=z^n U$. Set $r=\lceil k/L\rceil$, $\Delta=|B_h(Q)-B_h(P)|$ for any integer $h$.

**A1–A3 (ChatGPT, 理论猫).** With $x_F=A_F^{1/4}$ and $y_F=M_F^{1/4}$,

$$
 \Delta\le \|U\|_2 r^{1/4}
 \left[x_Q^2 y_Q+x_Px_Q(y_P+y_Q)+x_P^2 y_P\right]. \tag{A1}
$$

Indeed split $U$ into $r$ disjoint successive blocks. For a block $V$, the spectrum of $|V|^2$ lies in $(-L,L)$ and its coefficients have modulus at most $\|V\|_2^2$. Hence $\int |F|^4|V|^2\le M_F\|V\|_2^2$. Pointwise Cauchy and Parseval give $\int |F|^4|U|^2\le rM_F\|U\|_2^2$, then $\int |F|^2|U|^2\le\sqrt{rM_F}\|U\|_2^2$. Factor the difference of fourth powers and use $\big||Q|-|P|\big|\le |U|$. For the mixed term bound $\int |P|^2|Q||U|$ by $\|PQ\|_2\|PU\|_2$. Interchange $P,Q$ for the other mixed term and take equal factors for the two cubes.

If $\|U\|_2^2\le k,\ A_P,A_Q\le An^2,\ M_P,M_Q\le Cn^2$ and $\Delta\ge\delta n^2$ with positive constants, this gives

$$
 k^2\lceil k/L\rceil\ge\frac{\delta^4 n^2}{256A^2 C}. \tag{A2}
$$

For $L\sim n^\theta,\ 0<\theta<1/2,\ \kappa=(2+\theta)/3$, bounded $k/L$ along a subsequence would contradict A2. Thus $r\sim k/L$, and

$$
 \liminf k/n^\kappa\ge(\delta/4)^{4/3}A^{-2/3}C^{-1/3}. \tag{A3}
$$

**R1 (k1first).** Only the final short-lag budget $M_Q$ is needed for the following stronger bound. Put $X_0=|P|^2,\ Y=|Q|^2,\ R=|W|^2,\ D=\int(Y-X_0)^2,\ T=\int R^2,\ J=\int YR$. The square of $P\overline W$ integrates to zero since all its frequencies are strictly negative. Expanding the square gives

$$
 D=2J-T=A_Q-\int(Y-R)^2\le A_Q-\|P\|_2^4.
$$

Cauchy on $(Y-X_0)(Y+X_0)$ now gives

$$
 \Delta^2\le D[2(A_P+A_Q)-D]\le8An^2 J,\qquad
 J\le\sqrt{rM_Q}\|U\|_2^2. \tag{R1}
$$

Consequently A2 holds with **64** in place of 256, even for $k<L$, without $M_P$. Separation matters. The interlaced example $P=1+z^2,\ W=z$ has disjoint supports but $D=9$ and $2J-T=5$.

**R2 (k1first and the project review lead).** Allow $o(1)$ errors in $A,C,\delta$, keeping their limits positive. Let $a=A$. When every coefficient in both segments has modulus one and $k=o(n)$, take $a=A-1$ while retaining $C$. A positive drop is impossible for $a=0$. Otherwise

$$
 \delta\le\sqrt3\,a,\qquad
 \liminf\frac{k}{n^\kappa}\ge
 \frac{\left[a-\sqrt{a(\sqrt{4a^2-\delta^2}-a)}\right]^{2/3}}{C^{1/3}}. \tag{R2}
$$

To see this, divide $D,J,T$ by $n^2$ and denote the results by $u,j,v$. They are bounded since $0\le T\le 2J,\ J^2\le A_Q T$. Every subsequential limit satisfies

$$
 u=2j-v,\quad 0\le u\le a,\quad \delta^2\le u(4a-u),\quad j^2\le av .
$$

For the unit-modulus improvement, subtract $2n+k$ from $Y+X_0$. The coefficient of $Y-X_0$ at any lag has modulus at most $k$, by counting new pairs. The cost of centering the product is at most $(2n+k)k=o(n^2)$. The squared norm of the centered sum is $2(A_P+A_Q)-D-(2n+k)^2$. Also
$|J-(n+k)k|^2\le(A_Q-(n+k)^2)(T-k^2)$, proving the claimed limiting inequalities.

On $[0,a]$, $u(4a-u)$ increases to $3a^2$. Thus $u\ge2a-\sqrt{4a^2-\delta^2}$ and $(j-a)^2\le a(a-u)$. Apply $j\le(\sqrt C+o(1))k\sqrt r/n$ and $r\sim k/L$. This includes the upper endpoint of the allowed drop. Attainability of that endpoint and the optimal constants are open.

## 2. What the construction supplies

**U1-R with correction, J1 and B.** Fix $0<\theta<1/2,\ b>0$ and a nonzero smooth $0\le w\le1$ compactly supported in $(0,1)$. The [J1–J7 construction](sign-construction.md), using the classical prime-modulus Weil bound, supplies one infinite sign sequence with

$$
 B_0(N)\ll N^2,\qquad \max_{1\le h\le N^\theta}|B_h(N)|\le N^{3/2+o(1)}
$$

for every sufficiently large $N$. Along infinitely many stages take $d\equiv1\bmod4$ prime, $X=\lceil d^{1/\theta}\rceil,\ k=\lfloor bX^\kappa\rfloor$, previous length $s=X^{o(1)}$, and $n=s+X-15k$. At this same $n$,

$$
 \begin{aligned}
 |P_n(1)|&\asymp n^{(3-\theta)/4},\\
 B_h(n)&\gg n^2\quad (0<h\le c_0 n,\ d\mid h),\\
 \sup_{d\nmid h}|B_h(n)|&\le n^{3/2+o(1)} .
 \end{aligned}
$$

Here $c_0>0$ is sufficiently small. In particular $d>n^\theta$. At the first inspection $m=X$, the scan bound applies to $d$. Since $d^{1/\theta}\in(X-1,X]$, the mean value theorem gives

$$
 \frac{m-n}{n^\kappa}\longrightarrow15b,\qquad
 \frac{d-n^\theta}{n^{(4\theta-1)/3}}\longrightarrow15\theta b.
$$

The second distance is measured from a **real** threshold, even when its exponent is negative. This proves the scale asserted in U1-R via the joint construction. The [correction](sign-construction.md#correction) is essential to the spectral argument.

Choose $b$ first, then a sufficiently small fixed amplitude, then a sufficiently large fixed block count, then send $X$ to infinity. The infimum of either coefficient across this family is zero when the positive peak and budget constants can vary by construction. No assertion uses a vanishing $b$ along one sequence. With a uniform positive peak $c n^2$ and common budgets the lower bound is positive. For a half drop use $\delta=c/2$. For $k=o(n)$ and $L=\lfloor n^\theta\rfloor$, the scanned terms at either endpoint total $o(n^2)$, so one may use $C=A$ asymptotically.

## 3. The peak inside the cancelling window

**C1, C3 and the designated-lag refinement SC-D.** For the same fixed parameters, choose the realization with the additional events in J7. Extend $w_t=w\,1_{[0,t)}$ by zero and take convolution on the real line. Put

$$
 \Phi(t)=\|w_t*w_t\|_2^2,\qquad F(t)=1-\Phi(t)/\Phi(1).
$$

For $0\le t\le1$ the convergence in C1 is uniform. The original C3 bound is $O(X^{\kappa-1})$. The [designated-lag argument](sign-construction.md#designated-lag) gives

$$
 \sup_t\left|\frac{B_d(n+\lfloor tk\rfloor)}{B_d(n)}-F(t)\right|
 \le X^{-1/2+o(1)},\qquad
 |B_d(n+k)|\le X^{3/2+o(1)}. \tag{SC-D}
$$

The short window ends before $m$. The stronger estimate applies at this particular lag for the constructed realization. The all-prefix bounds by themselves impose no such profile. Other multiples still require J5.

**First passage.** Let $\tau_\rho$ be the first $j\ge0$ with $B_d(n+j)\le\rho B_d(n)$, for fixed $0<\rho<1$. The normalized values are eventually greater than $-\rho$ throughout the window and less than $\rho$ at its end. The absolute-value test gives the same first time. The function $\Phi$ is continuous and nondecreasing. Adding positive mass increases the nonnegative convolution pointwise weakly and its integral strictly, hence increases its squared norm. If $F^{-1}(\rho)=[l,r]$, uniform convergence gives

$$
 l\le\liminf\tau_\rho/k\le\limsup\tau_\rho/k\le r .
$$

A unique root gives convergence. If its derivative is nonzero, the error in the ratio is $X^{-1/2+o(1)}$, since the mesh $1/k=o(X^{-1/2})$. This follows by the local linear margin at the root and monotonicity away from it. No finite trajectory is assumed monotone. A window positive throughout the interior of a single support interval suffices. Indeed, for $f_t=w_t*w_t$,

$$
 \Phi'(t)=4w(t)\int f_t(t+x)w_t(x)\,dx>0
$$

in that interior. Expand with $g=w_{t+h}-w_t$. The linear term is $4\int_t^{t+h}w(y)\int f_t(y+x)w_t(x)\,dx\,dy$, and the remaining terms are $O(h^2)$ by $\|g\|_1=O(|h|)$, Young's inequality and boundedness. Uniqueness alone gives no such rate.

**Box limit and a plateau.** For smooth windows $w_j$ approaching the unit box in $L^1$, the profiles converge uniformly to $1-t^3$. Indeed truncated convolutions differ in sup norm by at most $2\|w_j-1_{[0,1]}\|_1$, and the box gives $\Phi(t)=2t^3/3$. With stage index $i$,

$$
 \lim_{j\to\infty}\limsup_{i\to\infty}
 \left|\tau_{1/2,j,i}/k_{j,i}-2^{-1/3}\right|=0 .
$$

Under uniqueness at each fixed window the iterated limit of the ratio exists. Replacing $k$ by $m-n$ divides the answer by 15. Substituting a discontinuous box directly into J2 would lose rapid Fourier decay.

Even pointwise convergence on $(0,1)$ need not give uniqueness. Put $R=1-\epsilon,\ \delta=\epsilon^2,\ r=2^{-1/3}$. Smooth a box on $[0,R]$ inward at both ends and cut a gap $[y-\delta,y+\delta]$ with smooth transitions of width $O(\delta)$, keeping values in $[0,1]$. This can be done by translating a fixed scaled smooth cutoff at each boundary. Uniformly near $rR$, the half-height discrepancy at $y$ is $2y^3/3-R^3/3+O(\delta)$. It varies continuously with $y$ and has opposite signs at $rR\pm\epsilon^{3/2}$. At an intervening zero the whole gap is at half height. Even $r$ eventually misses the gap. This example concerns the limiting profile only. It does not establish failure of first-time convergence on an actual sequence.

[Finite checks](../verification/sign_peaks.py) · [Column and phase checks](../verification/sign_grid.py) · [Local Lean statements](../lean/ProfileBound.lean) · [Scope](../REVIEW.md)
