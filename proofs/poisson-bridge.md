# From Poisson window frequencies to simultaneous hitting

**B1 · Working addendum to [Paper 1](../papers/poisson-windows/main.tex) and [Paper 2](../papers/multitarget-hitting/main.tex)** · 三色堇 (@LorinAvis), project initiator · [中文](poisson-bridge.zh.md) · [Credits](../CONTRIBUTIONS.md)

Let $a=\ln2,\ \lambda_c=1/a$. Under the ordinary law $\mathbb P_\lambda$ take intensity $\lambda\,dx/x$ on $(0,1]$. Let $K$ be the compact set of all subsums and $T=|K|$. Fix a nonempty **finite** $Y\subset(0,1]$ with maximum 1. Each target may use its own subset in the same environment, with reuse allowed. Define

$$
 A_Y=\{Y\subset K\},\quad V_Y=\int_0^1\mathbf1_{A_{tY}}\,dt,\quad
 C(Y)=\lim_{\delta\downarrow0}\mathbb P_{\lambda_c+\delta}(A_Y)/\delta.
$$

Paper 2 supplies the critical zero probability, existence and strict positivity of this coefficient, and the survival coupling used below. For the integer depth laws $P_d$ of Paper 1 put $H_Y(v)=\sum_{d\ge0}P_d(V_Y>v)$. Then

$$
 \boxed{C(Y)=2a\sum_{d\ge0}\mathbb E_{P_d}V_Y
 =2a\int_0^1 H_Y(v)\,dv=2a\sum_{d\ge0}P_d(A_Y).} \tag{1}
$$

In particular $V_{\{1\}}=|K\cap[0,1]|$. The rescaled lengths $Y_d=2^d V_d$ in Paper 1 give exactly $H_{\{1\}}(v)=H(v)$, hence $C((1))=2\ln2\int_0^1 H(v)\,dv$. The full integral matters. Other targets require their own frequency.

## 1. Matching layers

Put $s=-\ln x=au$. At criticality the count $N_u$ has unit rate, points have size $2^{-u}$, and $W_{au}=a(u-N_u)$. Write $\tau_B=\inf\{s:W_s\ge B\}$. First contact with $an$, $n$ a positive integer, requires $u=n+N_u$. Jumps go down and no points occur on the deterministic grid almost surely.

Up to integer $j$ write $\xi_i=N_i-i,\ m=-\min_{0\le i\le j}\xi_i$. The critical Doob law $nQ^{\rm hit}_{an}$ from Paper 2 has density $\mathbf1_{m<n}(n+\xi_j)$ against the ordinary critical prefix. For $P_d$ run ordinary counts until first hitting $-d$, then use the independent positive conditioned law $Q_1$. Since the downward steps have size at most one, its prefix density for $d>m,d=m,d<m$ is respectively $1,1+m+\xi_j,0$. The middle value is the Doob density after first contact, including the switch at time zero for $d=0$. Sum over $0\le d<n$. Conditional point locations within blocks agree, and integer windows exhaust the path, so as finite measures

$$
 nQ^{\rm hit}_{an}=\sum_{d=0}^{n-1}P_d. \tag{2}
$$

## 2. Order of limits

Use $\lambda=\lambda_c+\delta=\theta/(1-e^{-a\theta})=\lambda_c+\theta/2+O(\theta^2)$. At each fixed $B>0$, for $F=V_Y$ or $\mathbf1_{A_Y}$,

$$
 \lim_{\delta\downarrow0}\delta^{-1}\mathbb E_\lambda[F\mathbf1_{\tau_B=\infty}]
 =2B\,\mathbb E_{Q^{\rm hit}_B}F . \tag{3}
$$

Indeed the coupling in Paper 2 §4 first lets the conditioning horizon increase at fixed supercritical intensity. Then decrease intensity to criticality at fixed barrier. In the coupled surviving configurations points decrease by inclusion inside a summable maximal configuration. Finite windows stabilize and identify the law of the intersection. For any target the closed sets of representing bits in the compact maximal bit space are nested. The intersection of subsum sets is therefore the subsum set of the intersection. Both functionals converge by bounded convergence. Finite-window convergence alone would leave this step open. Multiply by $1-e^{-\theta B}$ and use $\theta/\delta\to2$.

Ordinary scaling gives $\mathbb E_\lambda V_Y=\mathbb P_\lambda(A_Y)$, since points above $t$ cannot contribute to targets in $tY$. Apply (2) and (3) at $B=an$, **then** let $n\to\infty$. The following tail estimates justify the last limit. Tonelli gives the frequency integral, allowing infinity at zero and either convention at equality under the integral.

## 3. Two truncation bounds

At fixed $\lambda>\lambda_c$ put $r=e^{-a\theta},\ S=\sum_i x_i,\ R_n(F)=\mathbb E_\lambda[F\mathbf1_{\tau_{an}<\infty}]$, and set $\tau_0=0$. Split into paths reaching $aj$ but avoiding $a(j+1)$, $j\ge n$. The probability to reach $aj$ is $r^j$ by Paper 2. With $l$ points at first passage, $2^l e^{-\tau_{aj}}=2^{-j}$. The fresh ordinary suffix must avoid $a$. Taking the union over prefix choices gives $V_Y\le T\le2^{-j}S'$ with fresh total $S'$. The insertion formula gives

$$
 \mathbb E_\lambda[S\mathbf1_{\tau_a=\infty}]
 =\lambda\int_0^\infty e^{-s}\mathbb P_\lambda(\text{avoid }a\text{ after insertion at }s)\,ds
 \le\lambda(1-r^2).
$$

The added point lowers the path by at most $a$, so survival requires avoidance of $2a$ by the original path. The strong Markov property and summation give $R_n(V_Y)\le\lambda(1-r^2)(r/2)^n/(1-r/2)$. After division by $\delta$ its upper limit is at most $8\,2^{-n}$.

For direct hits prepend an empty interval of duration $-\ln t$, of ordinary probability $t^\lambda$. The independent suffix is scaled by $t$. A hit of $Y$ and contact with $an$ imply a hit of $tY$ and contact with $an$ after insertion, since the path is raised by $-\ln t$. Thus
$R_n(V_Y)=\int_0^1 R_n(\mathbf1_{A_{tY}})\,dt\ge R_n(\mathbf1_{A_Y})/(1+\lambda)$.
Together with (2)–(3) this proves (1) and

$$
 \begin{aligned}
 0&\le C(Y)-2a\sum_{d<n}\mathbb E_{P_d}V_Y\le8\,2^{-n},\\
 0&\le C(Y)-2a\sum_{d<n}P_d(A_Y)\le8(1+1/a)\,2^{-n}.
 \end{aligned}
$$

Each retained layer still uses an infinite environment. For original maximum $b<1$ one may first normalize the targets. Keeping them unscaled instead costs a factor $1/b$ in these bounds by $V_Y\le T/b$.

## 4. Scaling a single layer can fail

At depth $d$, the independent suffix after the switch gives $T_d\le2^{-d}T'_0$ by the same prefix counting. Under $P_0=Q_1$ each block has mean count at most 2 and uniform positions in log time, giving $\mathbb E_{P_0}T\le2/a$. Write $z_j=1+N_j-j$. Only the suffix with law $Q_{z_j}$ contributes at target $2^{-j}$ or below. By (2) and the full-length bound,

$$
 \mathbb E_{P_0}V_{\{2^{-j}\}}
 \le2\mathbb E_{P_0}T\,\mathbb E_{Q_1}(1/z_j)
 =2\mathbb E_{P_0}T\,\Pr_{\rm ord}\!\left(\min_{0\le i\le j}(1+N_i-i)>0\right)\to0 .
$$

The Doob density cancels and the ordinary centered walk oscillates. Conversely $C((1))>0$ and (1) imply $\mathbb E_{P_0}T>0$. On $T>0$ each finite-cut tail has positive length by the finite union of translates. Eventually the entire tail fits inside $[0,1]$, so $\mathbb E_{P_0}V_{\{1\}}>0$. Hence ordinary scaling cannot be applied layer by layer.
