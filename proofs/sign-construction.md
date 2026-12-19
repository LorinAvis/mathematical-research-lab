# Two windows, rounding and the designated lag

**SC-S2 · Proof of the construction** · 三色堇 (@LorinAvis), project initiator · [中文](sign-construction.zh.md) · [Statements and first passage](sign-peaks.md) · [Credits](../CONTRIBUTIONS.md)

## J1. A single sequence

We prove the assertions in §§2–3 of the [research note](sign-peaks.md). Write $e(x)=\exp(2\pi i x)$. Integrals on the circle have mass one. Subscripts on a spectrum denote ordinary Fourier coefficients. Products of spectra correspond to discrete convolutions of their coefficient arrays. Fixed powers of $\log(2X)$ may be suppressed in $O_*$. Constants may depend on the fixed window, scan exponent and scale.

Take $0<\theta<1/2,\ \kappa=(2+\theta)/3,\ b>0$ and $0\le w\le1$ nonzero in $C_c^\infty((0,1))$. At one stage choose a large prime $d\equiv1\bmod4$. Arbitrarily large such primes exist by considering odd prime factors of one plus the square of twice the product of any finite list. Put

$$
 \begin{gathered}
 X=\lceil d^{1/\theta}\rceil,\quad k=\lfloor bX^\kappa\rfloor,\quad
 p=\lfloor X/100\rfloor,\quad T=X^3,\\
 b_L=X-6p,\quad b_S=X-15k,\quad t_0=X-10k .
 \end{gathered}
$$

The observation starts at local length $b_S$, and the second window ends at $b_S+k<t_0$. We will control the zero coefficient and all inspected positive lags at each length, all lags at $b_S$, and lag $d$ at every cut of the second window. In particular $k^3/d\sim b^3 X^2,\ d=o(k),\ k=o(p)$.

## J2. The two means

Write $\eta(0)=1$, $\eta(r)=\chi(r)$ otherwise, with $\chi$ the Legendre symbol modulo $d$. Put $u_j=d^{-1/2}\sum_r\eta(r)e(-jr/d)$. The sum ranges over residues. Evenness and the quadratic Gauss sum give real $u_j=d^{-1/2}+\epsilon\chi(j)$ with $\epsilon=\pm1$. Indeed the squared Gauss modulus is $\sum_{t\ne0}\chi(t)\sum_{s\ne0}e((t-1)s/d)=d$.

For $l\ne0\bmod d$ the solutions of $y^2=r(r+l)$ are parametrized by $v=2r+l-2y\ne0,\ r=(v+l^2/v-2l)/4$. Thus

$$
 \sum_r\eta(r)\eta(r+l)=-1+2\chi(l),\qquad
 \left|\sum_r\eta(r)\eta(r+l)e(-hr/d)\right|\le2\sqrt d+2\quad(d\nmid h).
$$

For the first identity count $d-1$ solutions, subtract $d$ and correct both zeros. For the second, the constant vanishes and the parameters of the Kloosterman sum are $-h/4,-hl^2/4$, both nonzero. We use [Weil's bound, Harcos, Theorem 1](https://www.renyi.hu/~gharcos/weil.pdf). For $l=0$ the untwisted and twisted sums are $d,0$.

Define polynomials by their real coefficients

$$
 L_j=a_L w((j-b_L)/p)u_j,\qquad
 Q_j=(-1)^j w((j-b_S)/k)u_j,\qquad a_L=(d/p)^{1/4}.
$$

The supports are disjoint. The mean polynomial is $M=\lambda(L+c_X Q)$. For a length $q$ and relative cut $t$ put $W_{q,t}(z)=\sum_{0\le j<\lfloor tq\rfloor} w(j/q) z^j$. A group with length $q$, start $b_i$ and amplitude $A_i$ has centers $c_{i,r}=r/d+i/2$ for $i=0,1$ respectively. At $x=c_{i,r}+v$, that center contributes exactly

$$
 \eta(r)\lambda A_i d^{-1/2}e(b_i v)W_{q,t}(e(v)),
 \qquad (q,A_i)=(p,a_L),(k,c_X).
$$

Its size is $O(V/(1+q\|v\|))$ with $V=\lambda A_i q/\sqrt d$ by bounded variation. At a full window, repeated finite differences allow every fixed power in the denominator. Complete centers have fourth mass comparable to $V^4/q$ by coherence within a small multiple of $1/q$, and first absolute spatial moment $O(V^4/q^2)$.

Since $q/d$ grows by a power of $X$, complete peaks can be restricted to distance $1/(5d)$ from their centers with errors smaller than any prescribed power of $X^{-1}$. Thus in a complete group ordinary coefficients away from $d\mathbb Z$ are negligible by center orthogonality. At $h=d$ the two groups have opposite signs since $d$ is odd, and the relative translation error is $O(d/q)$. Before multiplying by $\lambda,c_X$, their fourth coefficients have sizes $\asymp p^2,\asymp k^3/d$. Calibrate exactly by

$$
 c_X=(B_d(L)/(-B_d(Q)))^{1/4}\asymp_b 1 .
$$

Mixed terms between complete groups are rapidly small by separation. Hence for $\alpha=|M|^2,\ \beta=|M|^4$, projecting coefficients onto $d\mathbb Z$ (a hat below) loses rapidly small $\ell^1$ mass, since there are $O(X)$ terms. Both $\widehat\beta_d$ and $(\widehat\alpha*\widehat\alpha)_d$ are rapidly small. Also $\alpha_0\ll_b\lambda^2(\sqrt{dp}+k)\ll_b\lambda^2 k,\ \|\beta\|_{\ell^\infty}\ll_b\lambda^4 X^2$.

At $b_S$ the complete long group alone gives positive fourth coefficients $\gg\lambda^4 p^2$ at every positive multiple of $d$ below $c_1p$, choosing small $c_1$ by the first moment bound. The center at zero gives mean sum $\asymp\lambda p^{3/4}d^{-1/4}$.

## J3. Truncated spectra

For any prefix $M_N$ write $\alpha^{(N)}=|M_N|^2$. When $d\nmid h$, the periodic sequence $u_j u_{j-h}$ has mean zero and unnormalized Fourier coefficients $O(\sqrt d)$ by the twisted sum in J2 and finite inversion. Multiplication by $(-1)^j$ shifts frequencies by a half and still gives no constant since $d$ is odd. The reciprocals of the nonzero frequency distances sum to $O(d\log(2d))$ in either grid. Geometric summation and bounded variation of the truncated weight products give

$$
 \sup_{d\nmid h}|\alpha^{(N)}_h|\ll_b\lambda^2\sqrt d\log(2d).
$$

Each pair of windows has differences in an interval of length $O(q_i+q_j)$ and correlation bounded by $O(\lambda^2 A_i A_j\min(q_i,q_j))$. Consequently the sum of absolute correlations on multiples is $O_b(\lambda^2(pa_L+kc_X)^2/d)=O_b(\lambda^2 X^{3/2}/\sqrt d)$. In the convolution at a nonmultiple, either one argument is a multiple or both are nonmultiples. The resulting bound is $O_{*,b}(\lambda^4(X^{3/2}+Xd))$. The zero coefficient is $O_b(\lambda^4 X^2)$. Indeed within each group the nearest peaks have total fourth mass $O(dV^4/q)$ and the rest have sup norm $O_*(Vd/q)$, which is affordable since $q/d$ grows by a power. Use the triangle inequality across groups.

## Correction

**U1-R and U1-C.** The original equal-length template used two consecutive windows of length $k$, starting at $X-4k,X-3k$, with amplitudes $\lambda,\lambda$ and the same two carriers. Its assertion on the order of the gap follows also from J1–J7 here. Two details of the earlier spectral estimate require explicit correction.

* In a cell of the $2d$-grid write $f$ for its own peak, $g$ for all other peaks and $V=\lambda k/\sqrt d$. The crude quadratic error scale $V^2d^2/k^2$ is $\lambda^2d$. A proposed $O_*(d^2/k)$ absolute error bound fails. The nonmultiple estimate above keeps the phases.
* In the quartic expansion the terms containing at least two outside peaks cost $O(\int |f|^2\|g\|_\infty^2+\|g\|_\infty^4)$, using the piecewise $f$ over all cells. Since $\int|f|^2\ll dV^2/k$, one gets

$$
 O_*\left(\frac{dV^2}{k}\frac{V^2d^2}{k^2}+\frac{V^4d^4}{k^4}\right)
 =O_*(\lambda^4(kd+d^2))=O_*(\lambda^4kd).
$$

Replacing the first factor by $k$ loses two powers of the amplitude. In the equal-length case the pieces with just one outside peak at a nonmultiple cost $O_*(\sqrt d\, V^4 d/k^2)=O_*(\lambda^4 k^2/\sqrt d)$. Indeed for a fixed center difference the translated kernel is common, the twisted sum costs $O(\sqrt d)$, the cubic integral is $O(V^3/k)$ and the outside peak at cell distance $j$ is $O(Vd/(kj))$. The isolated fourth powers sum to zero at nonmultiples by phase orthogonality.

**Counterexample to the absolute bound.** Cut only the first group just after $m=\lfloor k\xi\rfloor$, where $w(\xi)>0$. For $1/(3d)\le u\le2/(3d)$, all $r/d+u$ lie in the empty group's cells, so the whole sum there is $g$. With $z=e(u),\ w_j=w(j/k)$,

$$
 (1-z)\sum_{j=0}^m w_j z^j=-w_m z^{m+1}+\sum_{j=1}^m(w_j-w_{j-1})z^j .
$$

The last sum is $O(d/k)$ by a second summation by parts. Thus the unsigned single-center contribution $A_0$ has modulus $\gg\lambda\sqrt d$. Denote its translates at $u-l/d$ by $A_l$, retaining the time phases. Their absolute sum is $O(\lambda\sqrt d\log(2d))$. The untwisted identity in J2 gives

$$
 \sum_r\left|\sum_l\eta(r+l)A_l\right|^2
 \ge d|A_0|^2-3\left(\sum_l|A_l|\right)^2\gg\lambda^2d^2.
$$

The $d$ translated intervals are disjoint. Integration in $u$ gives $\int|g|^2\gg\lambda^2 d$, contradicting the smaller absolute bound for fixed $\lambda>0$. This is a zero-frequency obstruction only.

## J4. Rounding the columns

Fix sufficiently small $\lambda>0$, then sufficiently large integer $J$, then let $X$ increase. Partition $[0,t_0)$ into $J$ consecutive blocks of nearly equal length. In block $r=1,\ldots,J$ use separate columns modulo $D_r=2rd$, all columns and blocks independent. Within each column group successive sites in fours. Independently round the cumulative expected number of plus signs at each complete group boundary to neighboring integers without bias, starting from zero. Successive differences $j$ are the group counts. With the individual probabilities $(1+M_i)/2$ sufficiently close to $1/2$, the differences lie in $[0,4]$. Their means are close to 2 and variances at most $1/2$, so $w_0=\Pr(1\le j\le3)\ge1/2$.

Let $\delta_i$ denote each of the four probabilities minus their average. At interior counts give a uniform $j$-subset $I$ relative weight

$$
 1+\frac{12}{j(4-j)w_0}\sum_{i\in I}\delta_i .
$$

For small amplitude this is nonnegative with mean one. The single and double inclusion probabilities of a uniform subset give the new conditional inclusion probability $j/4+\delta_i/w_0$, hence the prescribed unconditional mean after including the two extreme cases. Use fresh seeds for the subset draws and independent individual draws for incomplete terminal groups.

At length $N$, let $e_N=P_N-M_N$ in local coordinates and $C_N=\mathbb E|e_N|^2=N+U^{(N)}$. Before $t_0$, the correction at lag zero is $U^{(N)}_0=-\alpha^{(N)}_0$. The only other possible lags are $aD_r,\ 1\le|a|\le7$. Only neighboring groups share a rounding seed. Each covariance row has bounded absolute sum, so $\|C_N\|_{\ell^1}\ll N$. Each nonzero distance comes from at most seven blocks and has coefficient $O(X/J)$ with absolute implied constant.

For these draws and the independent pairs of J5, uniformly in $h$,

$$
 \mathbb E B_h(P_N)=[z^h]\left((\alpha^{(N)})^2+4\alpha^{(N)}C_N+2C_N^2\right)+O_J(N^{3/2}). \tag{1}
$$

Indeed a site uses boundedly many independent seeds and a seed affects boundedly many sites. Terms with three centered factors have a connected triple, and the shift fixes the fourth index. Four centered factors after subtraction of all three covariance pairings leave only connected quadruples. Both counts are $O(N)$, including repeated indices. For a prescribed index sum, there are $O_J(1)$ potentially correlated pairs by the finite list of column distances and the distinct pair sums in J5. Thus $\|\mathbb E e_N^2\|_2\ll_J\sqrt N$. The same-sign pairings contribute $O_J(N)$ and the corresponding mixed terms $O_J(\sqrt N\|M_N\|_4^2)$. The remaining pairings give (1).

The zero mode is $O_J(N^2)$, since a nonzero template requires $N\asymp X$ before $t_0$. At nonmultiples, J3 and the covariance support give $O_{*,J}(N^{3/2})$ (zero main terms before the means start). The scan has yet to reach $d$ even with the earlier history $s=o(k)$. At $b_S$ the mixed term is $O_b(kX)=o(X^2)$, while the pure noise term at nonzero lags is $O(X^2/J)$. Take $1/J$ sufficiently small compared with the fixed positive peak coefficient.

## J5. Scheduling later multiples

Write $U=U^{(t_0)},\ E=\widehat\alpha+U$, so $E_0=0$. Use $t_0\le t\le T,\ H=t^\theta,\ R=H/d$ and a cutoff $\psi$ equal to 1 through 1.1, linear to 0 at 1.5, then zero. Seek a real symmetric array with $v_0=0$, supported on $d\mathbb Z$ inside $[-1.5H,1.5H]$, satisfying for nonzero multiples

$$
 v_h(t)=\psi(|h|/H)\left(\frac{\widehat\beta_h}{4t}-E_h
             -\frac{((E+v)*(E+v))_h}{2t}\right). \tag{2}
$$

Set $A_*=k+X/J,\ B_*=(\lambda^4+1/J)X^2,\ a(t)=A_*+B_*/t$. On each fixed band $|h|\le cH$ the absolute coefficient sum of $E$ is $O_{b,c}(RA_*)$. Globally $\|E\|_{\ell^2}^2\ll_b B_*$ by Parseval for the template and J4 for $U$, bounding the zero correction separately. Constants here can be taken independent of $J$.

The right side at zero input has norm at most $C R a(t)$ in $\ell^1$, using the **global** square norm for each coefficient of $E*E$. On the ball of twice this radius, the Lipschitz constant is $O_b(Ra(t)/t)$ since terms involving a difference only see $E$ within $3H$. Uniformly this is $O_b(k/X+1/J+\lambda^4)$. Thus the map is a contraction into the ball. Comparing $t\le t'\le2t$, enlarge the band for $E$ to $6H$. The cutoff and the relative denominator changes cost $O((t'-t)/t)$. The same absolute sums and absorption of the contraction term give

$$
 \|v(t')-v(t)\|_1\ll_b Ra(t)(t'-t)/t\le(t'-t)/300.
$$

The parameter choices can enforce this bound simultaneously with J4.

At $t_0$ only $\pm d$ are active. At $d$ the terms $U_d,(U*U)_d,(v*v)_d$ vanish, the complete fourth and projected quadratic-square terms are rapidly small, and $|(\widehat\alpha*U)_d|\ll_b\lambda^2 kX$. The mixed linear term uses only $E_0,E_{2d}$, with the latter $O_b(A_*)$. Absorbing it after division by $t_0$ gives $\|v(t_0)\|_1\ll_b\lambda^2k$. Use the schedule

$$
 \widetilde v(t)=v(t)-(1-(t-t_0)/(8k))_+v(t_0).
$$

It starts from zero, has speed at most $1/100$, and equals $v$ by $X-2k$. During this adjustment all inspected positive lags are below $d$ and the schedule is supported on multiples.

From left endpoint $l=t_0$ use successive blocks of length $s_l=\lceil\sqrt l\rceil$ up to $T$. For each positive lag round the change of $\widetilde v_h$ across a full block to the nearest integer. Realize each signed unit by a fresh fair sign paired with its signed copy at that distance. There are at most $s_l/100+O(l^\theta)$ pairs with distances $O(l^\theta)=o(s_l)$. Each earlier pair in the block forbids at most four starts by overlap and one by repeated endpoint sum. Greedy placement works. Different blocks have disjoint sum ranges. Fill unused sites and a final incomplete block independently and fairly.

At local length $N$ the covariance is $N+U+\widetilde v(N)+\rho$, with $\rho_0=0$, $\|\rho\|_\infty\ll\sqrt N$ and support within $3N^\theta$, by $O(\sqrt N)$ completed blocks and at most one partial block. After the adjustment, (1) has main spectrum $2(\alpha+C_N)^2-\beta$. Without rounding errors or negligible tails its nonzero scanned coefficients are

$$
 4N(E_h+v_h)+2((E+v)*(E+v))_h-\widehat\beta_h=0
$$

by (2) for $|h|\le1.1N^\theta$. The errors cost $O(N^{3/2})$ using the local absolute sums $O(N)$, $\|\rho\|_1\ll N^\theta\sqrt N$, and $N\le X^3$. Before adjustment ends the same bound holds at nonmultiples by support. The zero bound follows from the covariance row bound.

At $T$, apply (2) coefficientwise. The terms involving $v$ cost $O((RA_*+\|v\|_1)/T)\|v\|_\infty$, with a multiplier tending to zero. The other terms cost $O_b(A_*+X^2/T)$, hence $\|v(T)\|_\infty=O_b(X)$. After $T$ an independent fair extension leaves $C_N-N$ fixed with coefficient supremum $O(\sqrt T)$ and absolute sum $O(T)$. Together with $\|\alpha\|_{\ell^\infty}=O_b(k),\ \|\alpha\|_{\ell^2}^2\ll_b X^2$, (1) now bounds all nonzero expected coefficients by $O_J(N^{3/2})$.

## J6. Simultaneous fluctuations

For a real function $F$ of the independent seeds set $V_F=\sum_i\mathbb E'_i|F-F^{(i)}|^2$, replacing seed $i$ independently. At dyadic orders $q\ge2$,
$\|F-\mathbb EF\|_q\ll q\|\sqrt{V_F}\|_q$.
Indeed, writing $Y=F-\mathbb EF$, variance tensorization applied to $Y^l$, exchangeability of a resampled pair, the power difference inequality and Hölder give

$$
 \|Y\|_{2l}^{2l}\le\|Y\|_l^{2l}
   +C l^2\|Y\|_{2l}^{2l-2}\|V_F\|_l .
$$

Divide by the power on the right when nonzero and iterate from variance. Take the least dyadic $q\ge12\log(2N)$. For either component of $e_N$ at a fixed point $V_F=O(N)$. A grid of $N^3$ points and derivative bound $O(N^2)$ therefore give
$\|\|e_N\|_\infty\|_{4q}\ll\sqrt N\log(2N)$.

The real gradient of $B_h$ at the template is twice the sum of coefficients of $f=|M_N|^2 M_N$ at $j\pm h$. When a column seed is resampled, changes preserving the sum lie in at most two neighboring groups. The linear variation uses boundedly many gradient differences at step $D_r$, each used boundedly often. This step annihilates both grids. Summing the single-peak decay bounds after multiplication by $1-z^{D_r}$ gives
$\|(1-z^{D_r})M_N\|_\infty\ll_{*,J}\sum_i V_i d/q_i\ll_{*,J}\sqrt d$.
Parseval bounds this part of the sum of squared variations by $O_{*,J}(d X^2)$.

A cut or a terminal rounding can change the sum. Include the last $O(D_r)$ sites of **every** completed block as well as the active one. On any interval $I$ of $D_r$ consecutive frequencies,

$$
 \sum_{j\in I}|[z^j]f|^2\ll D_r\sum_a L_a^2,\qquad
 L_a=\int_{\|x-a/D_r\|\le1/(2D_r)} |f(e(x))|\,dx .
$$

Absorb the initial frequency into $f$, write $x=a/D_r+u$ and expand $e(-ju)$ for $0\le j<D_r$. Discrete Parseval bounds the vector norm of term $l$ by $\sqrt{D_r}\pi^l(\sum L_a^2)^{1/2}/l!$. Summing proves the estimate independently of the translate. Each cell costs $O_{*,J}(\sum_i V_i^3/q_i)$ by integrating the nearest peak and bounding the others by their suprema. The cut contribution is

$$
 O_{*,J}\left(\sum_i d^2 V_i^6/q_i^2\right)
 = O_{*,J}(p^{5/2}\sqrt d+k^4/d)=o(X^3).
$$

For later seeds with $N\le X^{3/2}$, the required shifts are $O(X^{3\theta/2}+d)=o(k)$. In each complete group the cubic frequencies lie between $b_i-q_i$ and $b_i+2q_i$, strictly before $t_0$ even after translation. Mixed cubic terms are rapidly small. For $N>X^{3/2}$ use the whole gradient bound $O(\|M\|_\infty^2\int|M|^4)\ll X^4\ll N^3$.

Put $Y_*=\|e_N\|_\infty$. The gradient difference between the actual and mean polynomials has Euclidean norm

$$
 \ll\|M_N\|_4^2 Y_*+\|M_N\|_2Y_*^2+Y_*^3
$$

by Parseval. Bounded incidence of sites and seeds gives the same bound for the square root of its variation sum. Higher variations cost $O(1+\int|P_N|^2)=O(N)$ per resampling since the polynomial change is uniformly bounded. Thus $\|B_h(P_N)-\mathbb E B_h(P_N)\|_q\ll_{*,J}N^{3/2}$. Taking $e$ times the bound gives failure probability at most $(2N)^{-12}$. The sum at $b_S$ has fluctuations $O(\sqrt N\log(2N))$ by the same seed inequality.

## J7. Joining stages

Independently generate local strings of lengths $T_i=X_i^3$ with $X_{i+1}\ge X_i^{i+10}$. Set $N_i=\lfloor X_i^{\theta/2}\rfloor,\ s_i=\sum_{j<i}T_j$. For stage $i$ require the estimates for $N_i\le N\le T_i+N_{i+1}$. The extension is the next stage's initial run in distinct columns of its first block. Those means are zero and these sites have independent fair marginals jointly, before any success event is imposed. They are independent of stage $i$.

Include every cut with lag $d$ in the short window, as well as all the lags at $b_S$. There are $O(N)$ events at each length. Failure probabilities over all sufficiently late stages sum to at most $C_J\sum_{i\ge i_0} N_i^{-10}<1$. This uses no independence between success events. The covered global intervals meet, $s_i=N^{o(1)}$ uniformly since $s_i\le2X_i^{3/(i+9)}$ eventually, and the actual scan is bounded by $1.1N^\theta$. It first reaches $d_i$ at global length $X_i$, after the adjustment in J5.

Adding the history changes each fourth coefficient by $O(s_iN^{3/2}+s_i^4)$ by the local fourth norm and the sup bound $s_i$ for the earlier polynomial. Its effect on the sum is at most $s_i$. Since $(3-\theta)/4>1/2$, this proves the simultaneous endpoint claims of the note with sufficiently small $c_0$.

## Designated lag

We now use exactly the short-window events added in J7. Write $N=b_S+\lfloor tk\rfloor,\ \alpha=|M_N|^2,\ C=C_N$ here only. The total count of plus signs in all complete groups of one column telescopes to the last rounded value. In signs the error is at most 2, plus at most 6 from a partial group or terminal sites. By independence across columns,

$$
 0\le C(1)=\operatorname{Var}P_N(1)\le64\sum_{r=1}^J2rd=O_J(d).
$$

This value differs from the constant coefficient $C_0=N-\alpha_0$. At every covariance lag $v\in2d\mathbb Z,\ |v|\le14Jd$, both carriers are unchanged by translation. Bounded variation of the two zero-extended envelopes gives $\sum_j|M_N(j+v)-M_N(j)|\ll_b |v|$ for the time coefficients, hence $|\alpha_{h-v}-\alpha_h|\ll_b|v|$. We subtract before taking absolute values.

$$
 |(\alpha*C)_h|\le\alpha_0 C(1)+\sum_v|C_v||\alpha_{h-v}-\alpha_h|
 \ll_{b,J}kd+Xd=o(X^{3/2}).
$$

Also $(C*C)_d=0$. Equation (1) now costs $O_J(X^{3/2})$ at $d$, even including the same-sign pairings.

**The single-window term.** With $w_t,f_t,\Phi$ as in the note, $f_t=w_t*w_t$ is uniformly Lipschitz by the $L^1$ translation bound for functions of bounded variation. Inner Riemann summation gives $[z^j]W_{q,t}^2=qf_t(j/q)+O(1)$, including the rounded cutoff. In the outer sum use

$$
 \int f_t(x+d/q)f_t(x)\,dx=\Phi(t)-\tfrac12\|f_t(\cdot+d/q)-f_t\|_2^2.
$$

This gives $B_d(W_{q,t})=q^3\Phi(t)+O(q^2+qd^2)$ uniformly, including the empty window. The two groups contribute with factors $(-1)^i\lambda^4 A_i^4/d$. Extending their individual cell integrals to the full circle costs $O_b(d^2)$ in total by integrating the fourth power of the $1/\|v\|$ tail from $1/(4d)$. The combined discretization error is $O_b(p+d^2+k^2/d+kd)$.

**One outside center.** In a $2d$-grid cell fix the home group $i$, outside group $j$ and index difference $l\bmod d$. After translation the time phases in J2 remain in the kernel, independently of the home index $r$. The coefficient phase at the center is $(-1)^i$. The index sum is exactly $\sum_r\eta(r)^3\eta(r+l)$, equal to $d$ for $l=0$ and $-1+2\chi(l)$ otherwise. The nonmultiple Weil estimate does not apply here. With $s'=2d\|l/d+(j-i)/2\|\ge1$, the cubic mass times the outside sup bound costs $O_b(A_i^3 A_j q_i^2/(ds'))$. For $l=0$ the groups differ and $s'=d$, absorbing the factor $d$. Other differences cost a harmonic sum. Total cost is $O_b((a_L^3p^2+k^2)\log(2d)/d)$.

**At least two outside centers.** The piecewise home second mass is $O_b(k)$ and the outside sup is $O_b(\sqrt d\log(2d))$. These terms therefore cost $O_{*,b}(kd+d^2)$. The exponents for $a_L^3p^2/d,\ k^2/d,\ kd$ are $(5-\theta)/4,(4-\theta)/3,(2+4\theta)/3$, all strictly below $3/2$. Exact full-window calibration gives $c_X^4k^3/d=p^2+o(X^{3/2})$ by applying the same bounds separately to the complete groups. With $D_X=\lambda^4p^2\Phi(1)\asymp X^2$, (1) and J6–J7 yield

$$
 B_d(n+\lfloor tk\rfloor)=D_X(1-\Phi(t)/\Phi(1))+O(X^{3/2+o(1)}).
$$

At $t=0$ this supplies the actual denominator. At $t=1$ it gives the absolute bound before first inspection. The older C3 rate also follows by bounding the mixed covariance by $O(kX)$ and the outside error by $O_*(X^{3/2}\sqrt d)$ using Hölder. Those coarser estimates alone do not imply the absolute bound.

**Time-domain check of the sign and error.** The project cross-check instead writes $R_i(h)=\sum_j x_i(j+h)x_i(j)$ for the unmodulated, unscaled, truncated real envelopes $x_i$. Nonmultiple pairs in $(\alpha*\alpha)_d$ cost $O(Xd\log^2(2d))$ by J3. At multiples,

$$
 \alpha_{md}=\lambda^2(a_L^2R_0(md)+(-1)^m c_X^2R_1(md))+O_b(\log(2d)).
$$

Indeed $u_j^2-1=1/d-1_{d\mid j}+2\epsilon\chi(j)/\sqrt d$. This and $(-1)^j u_j^2$ have interval sums $O(\log(2d))$ by periodic cancellation and finite inversion, so summation by parts also covers cross terms. Summing errors against the main terms first costs $O_{*,b}((a_L^2p^2+k^2+X)/d)=o(X^{3/2})$ since $\theta>0$.

Write $\Delta_L R(h)=R(h+L)-R(h)$. We have $\|R_i\|_\infty\ll q_i,\ \|\Delta_LR_i\|_\infty\ll L,\ \sum_m|\Delta_L^2R_i(mL)|\ll L$. For the last estimate put one difference on each side of the correlation in each residue class. The sum of the squared column variations is $O(L)$. In the alternating mixed sum of $R_1(md)R_0((1-m)d)$, two unit differences in $m$ multiply the sum by four. The product rule costs $O(pd+kd+(k/d+1)d^2)=o(X^{3/2})$. For a single group set $Y(h)=R_i(h)R_i(d-h)$. Then $\|\Delta_1^2Y\|_1\ll q_i$. The mean-zero comb $1_{d\mid h}-1/d$ has a bounded mean-zero periodic primitive and a second primitive of size $O(d)$. Summation by parts twice gives $\sum_m Y(md)=d^{-1}\sum_hY(h)+O(dq_i)$. This reproduces the single-window coefficient above, with short-window sign $(-1)^m(-1)^{1-m}=-1$.
