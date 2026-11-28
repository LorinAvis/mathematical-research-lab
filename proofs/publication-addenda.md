# Two corollaries from the publication review

The frozen stage is 56. The requested ChatGPT corollary with constant 7900 has its own evidence and attribution. The following observations arose in a separate Codex cross-review of the prepared manuscripts. Both use the analytic inputs stated in those manuscripts. The release's independent program verifies their numerical comparisons using rational interval arithmetic. [7900 proof](constant-7900.md) · [Recalculation](../verification/review_corollaries.py) · [Receipt](../verification/review_corollaries.json)

## 1. The window remainder admits the constant 6850

Write \(L=\log_2(1/v)\), \(b=1/2-\alpha\) and \(T=(72/244)^2\). The previous argument summed the positive main-power rows over every integer to get a normalized upper bound \(5707.186474\). The actual row estimate starts at \(d=9\). For \(L\ge25\), all fictitious rows \(d\le8\) satisfy \(2^{d-L}<T\) and use the shallow branch. Their contribution to the extended sum is exactly

$$
244\sum_{d=-\infty}^8 2^{bd}2^{-bL}
=\frac{244\,2^{9b}}{2^b-1}\,2^{-bL}>8000\,2^{-bL}.
$$

This subtraction is taken from an upper bound on the *extended geometric sum*, before any of the actual initial rows are charged. The true depths zero through eight still receive their separate first-inverse-moment estimate. The fast-term bound in the 7900 proof, with its exact common factor, is \([229(L-11)+600]2^{-bL}\). Thus the extra cost after subtraction is at most

$$
[229L-9919]_+\,e^{-0.042 L}.
$$

Here \(b\log2>0.042\), and the positive part justifies replacing the exponential by its upper bound even when the original coefficient is negative. Elementary differentiation gives a global maximum below \(325.252702\), at \(L=9919/229+1/0.042\). The far-crossing and initial costs decrease with \(L\) and at 25 are below \(792.841276\) and \(8.457838\). The combined bound on \(L\ge25\) is below \(6833.738289\). On \(0<L\le25\), the established \(3675v^\beta\) bound yields a normalized cost below \(6678.361784\). Consequently \(|R(v)|\le6850v^\alpha\) on the whole open unit interval. The optimal coefficient remains unknown.

**中文**　旧预算把主幂几何和延到了所有整数层。新复核在分界 \(L=25\) 扣回多算的 \(d\le8\) 项，同时仍为真实的前九层支付费用。两侧有理数证书分别上界为 6833.738289 和 6678.361784。6850 是本次定稿复核的新上界；ChatGPT 提交并通过验证的 7900 属于较早一步。

## 2. The energy error admits the coefficient \(2/(1-\log2)\)

In the notation of the energy paper put \(a=\log2\), \(\mu=1-a\). Its tilted increment has law \({\rm Exp}(1)-a\) and its renewal measure \(U\) restricted to \((0,\infty)\) has density \(1/\mu\). For \(0<s<1\), strict convexity gives \(2^s<1+s\). Summing the geometric Laplace series for \(U\) gives

$$
\int e^{-sy}\,U(dy)=\frac{1+s}{1+s-e^{as}}.
$$

The part on \((0,\infty)\) contributes exactly \(1/(\mu s)\). The nonpositive part admits dominated convergence as \(s\downarrow0\), by its finite transform at \(s=1/2\). Expanding the difference at zero gives

$$
U((-\infty,0])=\frac1\mu+\frac{a^2}{2\mu^2}<\frac2\mu .
$$

For \(x=\log t\ge0\), the paper expresses \(tP(H>t)-k\) as a difference of two nonnegative integrals. The first is bounded by \(U((-\infty,0])(1+x)e^{-x}\) and the second by \((2+x)e^{-x}/\mu\). Divide by \(t\). Thus the coefficient 18 in the paper's bound for \(|P(H>t)-k/t|\) can be replaced, for every \(t\ge1\), by \(2/\mu<6.517783\) multiplying \((1+\log t)/t^2\). This coefficient concerns the error, whereas \(k=e^{-\gamma_E}/[\pi(1-\log2)]\) is the leading tail constant. [Cross-review with the renewal calculation](referee-hitting-energy.md)

**中文**　能量稿的首项常数保持为 \(k\)。精确计算倾斜更新测度在非正半轴的质量，可将显式误差项的系数 18 收紧到 \(2/(1-\log2)\)。这项加强适用于每个 \(t\ge1\)，最优误差系数未确认。
