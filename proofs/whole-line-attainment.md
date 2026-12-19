# A weaker attainment input for the two lower limits

**S3 · Conditional supplement** · 三色堇 (@LorinAvis), project initiator · [中文](#中文) · [Stages 67–68](whole-line.md) · [Credits](../CONTRIBUTIONS.md)

Use the definitions and model assumptions in [§§1–2](whole-line.md), including the reverse coupling, positivity and the moments needed to differentiate. Keep the depth comparison (S60-D) and the fixed-step chord (S68-T1). In the **last step** of §3, it suffices to assume that some sequence of integers $b\to\infty$ satisfies

$$
 \sup_{i,j,\triangleleft}g_{ij}^\triangleleft(b)\le h^2/2+o(1),\qquad h=3/2.
$$

The indices range independently over finite depths and the limit, and the comparison includes both $<$ and $\le$. This is weaker than the typical-parameter input used there. Any dependence within the proof of the chord remains.

Indeed, the lower bounds in §3 use curvature $D_j''\le a$, the chord and depth comparison for $S_j\ge h-o(1)$, then integration and Markov for $g_{ij}^\triangleleft\ge h^2/2-o(1)$, both uniformly. The gap bounds are attained along $b$. Write $p=b+\lfloor hH(b)/2\rfloor,\ q=b+hH(b)$, where $a=\ln2,\ N=b\ln b,\ H(b)=\sqrt{N/a},\ B(b)=aH(b)$.

If some $S_j(p)\ge h+\epsilon$ along a subsequence for fixed $\epsilon>0$, take $\eta=\min(\epsilon/4,h/4)$. On $[p-\eta H(b),p]\subset[b,q]$ curvature gives $D_j'(x)\ge D_j'(p)-a(p-x)\ge(h+\epsilon/2)B(b)$ for large $b$. Elsewhere $D_j'(x)\ge(h-o(1))B(b)$, since the scale varies by a relative $o(1)$. Integrate at this fixed depth. Markov at $q$ yields

$$
 g_{jj}^\triangleleft(b)\ge
 \frac{D_j(q)-D_j(b)-a(q-b)^2/2}{N}
 \ge h^2/2+\eta\epsilon/2-o(1),
$$

a contradiction. The shifted integers $p$ attain the slope bounds. Both upper and lower envelopes therefore have the stated lower limits over integers and also over real parameters. This argument uses two sequences. Pointwise convergence remains open.

## 中文

**S3　两个下极限的较弱达到条件。** 沿用[第 67–68 期札记](whole-line.zh.md)的模型、反向耦合、正性、矩可微、深度比较 S60-D 及固定步长短弦 S68-T1。在第 3 节最后一步，只需存在整数列 $b\to\infty$ 使 $\sup_{i,j,\triangleleft}g_{ij}^\triangleleft(b)\le h^2/2+o(1)$，其中 $h=3/2$，两个深度独立选取有限值或极限，严格与非严格尾均计入。短弦证明本身的依赖仍须保留。

原札记用 $D_j''\le a$、短弦与深度比较得到 $S_j\ge h-o(1)$，再用积分与 Markov 得 $g_{ij}^\triangleleft\ge h^2/2-o(1)$。这两条一致下界未用最后的典型参数条件。差额沿 $b$ 达到下极限。设 $p=b+\lfloor hH(b)/2\rfloor,\ q=b+hH(b)$。若沿子列有深度 $j$ 使 $S_j(p)\ge h+\epsilon$，取 $\eta=\min(\epsilon/4,h/4)$。在 $[b,q]$ 内的 $[p-\eta H(b),p]$ 上，曲率界给 $D_j'(x)\ge D_j'(p)-a(p-x)\ge(h+\epsilon/2)B(b)$。其余部分仍有 $(h-o(1))B(b)$ 的下界，因为尺度相对变化为 $o(1)$。保持同一深度积分，在 $q$ 处使用 Markov，便得到上式的矛盾。故平移后的整数列 $p$ 实现斜率下极限。两种上下包络在整数和实参数上分别有下极限 $3/2,9/8$。这里只使用两列参数，逐点收敛仍未解决。
