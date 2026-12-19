# A one-sided tail and a second term for subsum energy

**ET-S1 · Working addendum** · 三色堇 (@LorinAvis), project initiator · [中文](energy-second-order.zh.md) · [Paper 4](../papers/energy-tail/main.tex) · [Credits](../CONTRIBUTIONS.md)

Let the environment be a Poisson process of intensity $2\,dx/x$ on $(0,1]$. Choose points independently with probability one half. The conditional sum has density $f$ almost surely in $L^2$, the input used in Paper 4 from [Peres, Simon and Solomyak](https://arxiv.org/abs/math/0502200). The total length has mean 2. Gaussian smoothing followed by the $L^2$ limit supplies a measurable version. Put

$$
 H=\int f^2,\quad F(t)=\Pr(H>t),\quad a=\ln2,\quad \mu=1-a,\quad
 d=e^{-\gamma}/\pi,\quad k=d/\mu
$$

with Euler's constant $\gamma$. All conditional copies share the same environment.

**ET-2 and ET-3.** The function $tF(t)$ increases weakly to $k$. For every $t>0$,

$$
 0\le k/t-F(t)\le\sqrt{32/27}\,k/t^2<0.634062/t^2 .
$$

**ET-4 and ET-5.** For an intensity **one** process $X_i^*$ in decreasing order and independent marks $\sigma_i$ taking $1,0,-1$ with probabilities $1/4,1/2,1/4$, define

$$
 Z_*=\sum_{i\ge1}\sigma_i X_i^*,\quad
 \rho=\mathcal L(\sigma_0+Z_*),\quad d_*=\int_{(1,\infty)}y^{-1}\rho(dy).
$$

Then $d_*>0$ and

$$
 \boxed{F(t)=k/t-kd_*/t^2+O(t^{-21/10})\qquad(t\to\infty).}
$$

In particular the leading approximation has error of exact order $t^{-2}$. ET-N encloses the second coefficient. No explicit onset or constant for the last remainder is asserted.

## 1. The pointwise overlap

For a density $l$ set $K_l(z)=\int l(v)l(v-z)\,dv$. This continuous even density has maximum $K_l(0)$ when $l\in L^2$. Write $C=K_f(1)$. The largest point $R$ has density $2r$ on $(0,1)$. The remaining environment divided by $R$ is an independent copy, denoted by primes, by the exponential spacings in logarithmic time. Consequently

$$
 h=(f'+f'(\cdot-1))/2,\quad B=\int h^2=(H'+C')/2,\quad A=1/(2R),
$$

$$
 f(v)=R^{-1}h(v/R),\quad H=B/R=A(H'+C'),\quad C=R^{-1}K_h(1/R).
$$

We use $0\le C'\le H'$ and independence of $R$ from the **pair**. Directly $\mathbb E A^s=2^{1-s}/(2-s)$ for $s<2$, $\mathbb E A=1,\ \mathbb E\ln A=1/2-a<0$.

The unconditional difference of two draws has density $\mathbb E K_f(z)=2z\int_z^\infty \mathbb E K_h(y)\,dy/y^2$ for $z>0$, continuous there by integrability. Its characteristic function at $s>0$ follows from the marks and the Poisson product formula,

$$
 \phi(s)=\exp\int_0^s(\cos v-1)\,dv/v,\quad
 (s\phi(s))'=\phi(s)\cos s,\quad s\phi(s)\longrightarrow e^{-\gamma}.
$$

Here $\mathrm{Ci}(s)=\gamma+\ln s+\ln\phi(s)=-\int_s^\infty\cos v\,dv/v=O(1/s)$. At the continuity point 1 use triangular inversion, whose kernel $(1-\cos Tz)/(\pi T z^2)$ has mass one and is uniformly $O(1/T)$ away from zero. Integration by parts yields

$$
 \pi\mathbb E C=\lim_T\int_0^T(1-s/T)\phi(s)\cos s\,ds
 =\lim_T T^{-1}\int_0^T s\phi(s)\,ds=e^{-\gamma}.
$$

## 2. Renewal and the logarithmic bound

Let $V_0=1,\ V_n=\prod_{i=1}^n A_i,\ S_n=\ln V_n$, with $H_n,C_n$ from the remaining normalized environment. Iterating gives $H=\sum_{i=1}^n V_i C_i+V_n H_n$. The last term tends to zero in probability since $V_n\to0$ almost surely and $H_n$ has fixed finite law. It is pathwise decreasing and hence vanishes almost surely. Tilt the first $n$ ratios by $V_n$ to obtain $Q$. Ratios become uniform and the increments have law ${\rm Exp}(1)-a$ of mean $\mu$. Put

$$
 r(x)=e^x F(e^x),\quad g(x)=e^x[F(e^x)-\Pr(AH'>e^x)],\quad
 U=\sum_{n\ge0}\mathcal L_Q(S_n).
$$

Then $g\ge0,\ \int g=\mathbb E[AC']=d$ by integrating the interval between ordered variables. Iterating $r(x)=g(x)+\mathbb E_Qr(x-S_1)$ leaves $e^x\Pr(V_nH_n>e^x)\to0$, so $r=U*g$.

For $b_0\ge0$ let $\tau_{b_0}=\inf\{n\ge1:S_n>b_0\}$. Exponential Markov gives $Q(\tau_{b_0}>n)\le e^{b_0/2}(2\sqrt2/3)^n$. By memorylessness the overshoot has unit exponential law under $Q$. Wald's formula and untilting separately at each finite stopping time give $\mathbb E_Q\tau_{b_0}=(b_0+1)/\mu$, $\Pr(\tau_{b_0}<\infty)=e^{-b_0}/2$. Let $G=\mathbb E_Q\sum_{0\le n<\tau_0}\delta_{S_n}$. Its mass is $1/\mu$ on the nonpositive half-line. The strict record heights have independent unit exponential spacings. Sum their Erlang densities and restart at each record to get

$$
 U=(\delta_0+\mathbf1_{y>0}\,dy)*G,\qquad \int e^yG(dy)=2 . \tag{1}
$$

For the last identity sum the probabilities of first crossing at the next step, conditionally $e^{S_n}/2$ while still below or at zero.

**ET-1 (ChatGPT, 理论猫).** Paper 4 used 18 and the [preceding addendum](publication-addenda.md) gave $2/\mu$. Here for $t\ge1$,

$$
 |F(t)-k/t|\le5.251(1+\ln t)/t^2 .
$$

Indeed $U$ on the open positive half-line has density $1/\mu$. For $0<s<1$, $2^s<1+s$. Sum the bilateral Laplace series, remove the positive part and use domination by the $s=1/2$ transform on the other half as $s\downarrow0$. This gives

$$
 M=U((-\infty,0])=\lim_{s\downarrow0}
 \left(\frac{1+s}{1+s-e^{as}}-\frac1{\mu s}\right)=1/\mu+a^2/(2\mu^2).
$$

For $x=\ln t\ge0$, on no crossing enlarge the event in summand $i$ to $\tau_x>i$. The suffix is independent of that prefix, hence

$$
 \mathbb E\min(t,H)\le t\Pr(\tau_x<\infty)+d\sum_{i\ge1}Q(\tau_x>i)
 =b+kx,\qquad b=1/2+ak.
$$

Integrate the derivative of $\Phi_t(v)=t\Pr(Av>t)=t\min(1,v^2/(4t^2))$ over $[H',H'+C']$. Replace the pair jointly by its unprimed law and condition on $h$, writing $R=1/y$. Then

$$
 g(x)\le\mathbb E[C\min(1,H/t)]
 =2\mathbb E\int_1^\infty K_h(y)y^{-2}\min(1,By/t)\,dy
 \le\mathbb E\min(1,B/t)\le(b+kx)e^{-x}.
$$

Use $2\int_1^\infty K_h\le1,\ B\le H'$. The envelope decreases since $b-k=1/2-d>0$. In
$r(x)-k=\int_{y\le0}g(x-y)U(dy)-\mu^{-1}\int_x^\infty g(v)\,dv$
the two nonnegative quantities are bounded by $(1+x)e^{-x}$ times $Mb$ and $(b+k)/\mu$, respectively. Take their maximum and apply ET-N.

## 3. A positive measure removes the logarithm

The following proof uses (1) directly. Define an atomless positive measure

$$
 D(I)=\mathbb E\int_{H'}^{H'+C'}\mathbf1_{\{\ln(v/2)\in I\}}\,dv,\qquad D(\mathbb R)=d .
$$

Keeping the exact derivative of $\Phi_t$ gives $g(x)=\int_{u\le x}e^{u-x}D(du)$, so $g(x)+\int_{-\infty}^xg(z)\,dz=D((-\infty,x])$ by Tonelli. Thus

$$
 r(x)=\int D((-\infty,x-y])G(dy),\quad
 k-tF(t)=\int D_{te^{-y}}G(dy),\quad
 D_t=D((\ln t,\infty))=\mathbb E\min(C,(H+C-2t)_+). \tag{2}
$$

This proves monotonicity and the limit. Condition on $h$ again,

$$
 D_t=2\mathbb E\int_1^\infty y^{-2}\min(K_h(y),(B+K_h(y)-2t/y)_+)\,dy .
$$

For $u=t/(yB),\ w=K_h(y)/B\in[0,1]$,
$u^2\min(w,(1+w-2u)_+)\le(8/27)w$.
Use $u^2\le1/4$ below $1/2$ and zero above 1. In between use $1+w-2u\le2(1-u)w$ and maximize $2u^2(1-u)$. Combine with the direct bound $y^{-2}\le1$, integrating against $2K_h(y)\,dy$. By the law of $R$,

$$
 D_t\le\mathbb E\min(1,(8/27)(B/t)^2)=F(\sqrt{27/8}\,t)\le\sqrt{8/27}\,k/t.
$$

Equations (1)–(2) prove ET-3. Equality in the scalar inequality gives no optimality assertion for this probability bound. [Lean](../lean/EnergyLayer.lean) covers deterministic steps only.

## 4. The intensity change is a prefix statement

**Boundary mass.** For either $Z_*$ or $\rho$ an interval of length $\epsilon\le1$ has mass $O(\sqrt\epsilon)$. The nonzero marks have intensity $dx/(2x)$. The probability that the first $j$ dyadic blocks are empty is $2^{-j/2}$. In the first occupied block, condition on counts and label one point independently of positions. Fixing its sign and all other points leaves a density bounded by $C_0 2^j$. Sum $2^{-j/2}\min(1,C_0 2^j\epsilon)$. Peeling the largest intensity-one point gives $Z_*\stackrel d=U_0(\sigma_0+Z_*)$ with an independent uniform $U_0$ and fresh copy on the right. Thus the unconditional density at $x>0$ is the continuous function $\int_{(x,\infty)}y^{-1}\rho(dy)$. Symmetry and absence of atoms give $\Pr(\sigma_0=1,Z_*>0)=1/8$. In particular $d_*>0$. No conditional density is assumed at intensity one.

**Joint control.** With phase $e^{isx}$, the Poisson formula and $\cos^4(v/2)=(3+4\cos v+\cos(2v))/8$ imply

$$
 \mathbb E|\widehat f(s)|^4=\exp\left(2\int_0^1(\cos^4(sx/2)-1)\frac{dx}{x}\right)
 \ll(1+|s|)^{-5/4}.
$$

By Plancherel, $|\widehat h|\le|\widehat{f'}|\le1$ and $B\le H'$,

$$
 \mathbb E[\|K_h\|_2^2\mathbf1_{B>u}]
 \ll\int_0^\infty\min\{u^{-1},(1+s)^{-5/4}\}\,ds\ll u^{-1/5}
$$

for $u\ge1$, splitting at $u^{4/5}$. The unconditioned norm squared is also integrable. Evenness gives for $t\ge1$

$$
 \mathbb E[C^2\mathbf1_{H>t}]
 =2\mathbb E\int_{\max(1,t/B)}^\infty K_h(y)^2\,dy/y
 \le\mathbb E[\|K_h\|_2^2\min(1,B/t)]\ll t^{-1/5}
$$

by averaging the preceding bound over $0<u<t$. Thus $\mathbb E C^2<\infty$. The bounds
$F(2u)\le\Pr(B>u)\le F(2u-u^{2/3})+\Pr(C'>u^{2/3})$
give $\Pr(B>u)=k/(2u)+O(u^{-4/3})$.

**ET-4.** Write $\mathcal Y=\sigma_0+\sum_i\sigma_i X_i'$ in the primed intensity-two environment. Its conditional density is $K_h$. Uniformly over real intervals $I$ and $u\ge1$,

$$
 \eta_u(I)=\mathbb E\left[\mathbf1_{B>u}\int_I K_h(y)\,dy\right]
 =\frac{k}{2u}\rho(I)+O(u^{-6/5}). \tag{3}
$$

Peel $n=\lfloor(3/5)\log_2 u\rfloor$ steps in the primed process. Since $V_n H_n\le H'$, the event $E_n=\{V_n H_n>2u\}$ is contained in $\{B>u\}$. For any event $A_0$ of the first $n$ ratios and marks including $\sigma_0$,

$$
 \Pr(E_n\cap A_0)=\mathbb E[\mathbf1_{A_0}F(2u/V_n)]
 =\frac{k}{2u}P_*(A_0)+O(u^{-3/2}(\sqrt2)^n).
$$

Indeed ET-2 and ET-3 give $|F(z)-k/z|\ll\min(z^{-1},z^{-2})\le z^{-3/2}$, and $\mathbb E A^{3/2}=\sqrt2$. Multiplication by $V_n$ changes ratio densities from $2r$ to 1 and preserves the marks. Hence $P_*$ is the intensity-one prefix law. The error is $O(u^{-6/5})$. Taking $A_0$ certain and comparing the estimate for $B$ bounds the missing event by the same order.

Let $L_0$ be the total length in a fresh intensity-two environment $\Pi$. Adding one point averages the density with a translate and decreases energy weakly. Thus the Poisson insertion formula gives

$$
 \mathbb E[L_0\mathbf1_{H>z}]=2\int_0^1\Pr(H(\Pi+\delta_x)>z)\,dx\le2F(z).
$$

One can first count inserted points bounded away from zero, then pass by monotone convergence. With $X'_0=1$, $X'_n V_n=2^{-n}$, hence

$$
 \mathbb E\left[\mathbf1_{E_n}\sum_{i>n}X_i'\right]\le2\mathbb E[X'_n F(2u/V_n)]\le(k/u)2^{-n}.
$$

The corresponding weighted expectation at intensity one is $(k/(2u))2^{-n}$. Discard lengths above $\epsilon=u^{-2/5}$ on both sides by Markov at cost $O(u^{-6/5})$. Enlarge and shrink the interval by $2\epsilon$ at each endpoint. Weighted boundary mass costs $O(u^{-1}\sqrt\epsilon)$ by the first paragraph. This proves (3) without a total variation assertion for infinite sequences.

## 5. The moving threshold

Put $J(t)=\mathbb E[C\mathbf1_{H>t}]=2\mathbb E\int_1^\infty y^{-2}\mathbf1_{B>t/y}K_h(y)\,dy$. The threshold depends on $y$, so (3) requires another approximation. Divide each dyadic block $[L,2L)$, $1\le L,\ 2L\le t$, into $m=\lceil(t/L)^{1/10}\rceil$ equal cells. On $I=[v,w)$ the contribution lies between $2w^{-2}\eta_{t/v}(I)$ and $2v^{-2}\eta_{t/w}(I)$. Compare the main terms with $(k/t)\int_I y^{-1}\rho(dy)$ at relative cost $O(1/m)$. The whole block error is

$$
 O((tLm)^{-1}+mL^{-2}(L/t)^{6/5})=O(t^{-11/10}L^{-9/10}).
$$

Sum over dyadic $L$. Both tails on the remaining range above $t/2$ cost $O(t^{-2})$ by total mass. Thus $J(t)=kd_*/t+O(t^{-11/10})$.

In (2) a nonzero contribution requires $H>t$, since $C\le H$. Split at $v=t^{9/10}$ for $C$,

$$
 J(2t)\le D_t\le J(2t-v)+v^{-1}\mathbb E[C^2\mathbf1_{H>t}].
$$

Thus $D_t=kd_*/(2t)+O(t^{-11/10})$. Insert in (2). The main term gains $\int e^yG(dy)=2$, the error uses $\int e^{11y/10}G(dy)\le2$ since $y\le0$ and $te^{-y}\ge t$. Divide by $t$ to obtain ET-5.

## 6. ET-6 consequences

For $b_H=\int_0^1F(t)\,dt+\int_1^\infty(F(t)-k/t)\,dt$, integration gives
$\mathbb E\min(H,T)=k\ln T+b_H+kd_*/T+O(T^{-11/10})$.
Since $H\ge1/L_0$ by support and $\mathbb E e^{cL_0}=\exp(2\int_0^1(e^{cx}-1)dx/x)<\infty$ for $c>0$, the low-energy term below is entire. Starting at $\Re s<1$, integrate by parts on $H>1$ and subtract both terms to obtain

$$
 \mathbb E H^s=\mathbb E[H^s\mathbf1_{H\le1}]+F(1)+\frac{sk}{1-s}
 -\frac{skd_*}{2-s}+s\int_1^\infty t^{s-1}(F(t)-k/t+kd_*/t^2)\,dt .
$$

The integral converges absolutely and locally uniformly in $\Re s<21/10$. The energy moment has simple poles at 1 and 2 of residues $-k,2kd_*$ in this half-plane. This concerns energy only.

## 7. ET-N coefficient enclosure

The [rational check](../verification/energy_midpoint.py) and its [receipt](../verification/energy_midpoint.json) give

$$
 \boxed{0.064383890\le kd_*\le0.064655969.}
$$

Here are the analytic bounds used by the finite calculation.

**Constants.** For $P_0(y)=y/2-y^2/12,\ P_1=P_0+y^4/120$, the sequences $H_n^{\rm harm}-\ln n-P_i(1/n)$ tend to $\gamma$. Their forward differences as functions of $y=1/n$ vanish at zero and have derivatives $-y^4/[6(1+y)^3]$, $y^6(y^2+5y+5)/[30(1+y)^5]$, giving upper and lower bounds respectively. The degree-seven exponential at 0.69315 exceeds 2. In $\pi/4=\arctan(1/2)+\arctan(1/3)$ the partial sums up to indices 5 and 3 give $\pi>3.1415$. At $n=4$ obtain $\gamma>0.5772$. The exponential through degree six then gives $d<0.17873$, sufficient for 5.251. Finer bounds use arctangents through indices 23 and 24, the first 20 terms of $2\operatorname{atanh}(1/3)$ with $9/8$ times the first omitted term for the tail, $n=256$, and degrees 15 and 16 for $e^{-\gamma/2}$. They give $Mb<5.250694,\ (b+k)/\mu<4.843129$ and the displayed ET-3 bound.

**Integral.** Put $z=e^{-\gamma/2}$ and $\psi(s)=\sqrt{\phi(s)}$, the characteristic function of $Z_*$. Then $2(s\psi)'=(1+\cos s)\psi$, so

$$
 \pi d_*=\int_0^\infty(zs^{-1/2}-\psi(s))\,ds .
$$

Indeed $\int_0^T\psi(s)\cos s\,ds=2T\psi(T)-\int_0^T\psi(s)\,ds$, and $2T(\psi(T)-z/\sqrt T)\to0$. The difference in the display is absolutely integrable, of orders $s^{-1/2}$ and $s^{-3/2}$ at zero and infinity. Take Cesàro averages and use the same triangular inversion at 1.

**Midpoints.** On $[0,T]$ with $T=64$, use $\sum_{j=1}^{128}(-1)^js^{2j}/[4j(2j)!]$ for $\ln\psi$. The alternating remainder decreases from term 129, whose magnitude is below $10^{-15}$. At 4096 midpoints evaluate with a common integer denominator then floor to mesh $10^{-15}$, checking values in $[-4,0]$. The nonpositive logarithms cost at most two mesh units before exponentiation. Use degree 48 with remainder $4^{49}/49!$. Downward rounding in reverse Horner costs at most $e^4$ mesh units by propagation with $4^j/j!$. The total is below 64 units per node since $e<11/4$. Add $T^3/(96\cdot4096^2)$ for midpoint error by $|\psi''|\le\mathbb E Z_*^2=1/4$.

**Tail.** With $v=\mathrm{Ci}(s)/2$, integration by parts gives

$$
 |v|\le1/s,\quad |v-\sin s/(2s)+\cos s/(2s^2)|\le 2/s^3 .
$$

The exponential remainder after the linear term is at most $64/(126s^2)$. Integrate against $s^{-1/2}$. The sine term gives the leading cosine below, with the remaining oscillations bounded using $|\int_T^\infty s^{-5/2}\cos s\,ds|\le2T^{-5/2}$. Thus

$$
 \left|\int_T^\infty s^{-1/2}(e^v-1)\,ds-\frac{\cos T}{2T^{3/2}}\right|
 \le(5/2+4/5)T^{-5/2}+(64/189)T^{-3/2}.
$$

Multiply by $-z$ for the integral tail. Use the first 128 and 129 terms for the cosine. This certifies the coefficient given the integral formula. The probability estimates in ET-4 require the preceding argument.
