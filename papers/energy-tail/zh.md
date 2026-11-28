# 泊松 Bernoulli 卷积的平方能量尾律

署名：三色堇（@LorinAvis）（项目发起人）。AI 参与了研究、证明、独立复核与论文整理。[本篇贡献明细](credits.md)

在 $(0,1]$ 上按 $2\,dx/x$ 取泊松点列 $\Pi$。给定这份点列，每枚点独立地以 $1/2$ 的概率保留。保留点的和具有条件密度 $f_\Pi$，研究的随机量是 $H=\int_{\mathbb R} f_\Pi(x)^2\,dx$。各次抽取点列会产生不同的 $H$。Peres、Simon、Solomyak 的命题 1.2(a) 已给出此处的条件 $L^2$ 密度；本文研究能量异常大的环境所占概率。[英文论文及证明附录](main.tex) · [既有密度定理](https://arxiv.org/pdf/math/0502200#page=3)

## 主定理

令 $\gamma$ 为欧拉常数，$a=\log 2$、$\mu=1-a$，以及

$$
d_1=\frac{e^{-\gamma}}{\pi},\qquad
k=\frac{d_1}{\mu},\qquad 0.5824228848<k<0.5824228849 .
$$

随机环境的尾概率满足

$$
\lim_{t\to\infty}t\,\mathbb P(H>t)=k,\qquad
\left|\mathbb P(H>t)-\frac{k}{t}\right|
\le \frac{18(1+\log t)}{t^2}\quad (t\ge1).
$$

所以 $H$ 几乎处处有限，均值却发散。$\mathbb EH^s$ 对 $0<s<1$ 有限，对 $s\ge1$ 发散，且 $\lim_{s\uparrow1}(1-s)\mathbb EH^s=k$。存在有限实数 $b_H$，对 $T\ge1$ 有

$$
\left|\mathbb E\min(H,T)-k\log T-b_H\right|
\le18(2+\log T)/T .
$$

区间尺度会改变尾常数。如果换成 $(0,b]$，条件密度按坐标 $x\mapsto bx$ 伸缩，能量同分布于 $H/b$，首项系数成为 $k/b$。

## 同一环境中的固定平移重叠

最大点 $R$ 具有密度 $2r$，$0<r<1$。严格位于 $R$ 以下的点除以 $R$ 后形成与 $R$ 独立、按原律分布的环境。记其密度、能量和单位平移重叠为

$$
f',\qquad H'=\int(f')^2,\qquad C'=\int f'(v)f'(v-1)\,dv .
$$

按最大点是否被选取，$f(x)=[f'(x/R)+f'(x/R-1)]/(2R)$。平方积分给 $H=A(H'+C')$，其中 $A=1/(2R)$ 与整对 $(H',C')$ 独立，$0\le C'\le H'$。$H'$ 和 $C'$ 使用同一尾环境，计算保留了二者间的依赖。直接积分得到 $\mathbb E A=1$、$\mathbb E(A\log A)=\mu$、$\mathbb E\log A=1/2-a<0$。

设 $K_f(z)=\int f(v)f(v-z)\,dv$。同一环境独立抽取两次子集，它们的和之差以 $K_f$ 为密度。确定点 $z=1$ 需要单独核对。取 $h=(f'+f'(\cdot-1))/2$、$J=\mathbb E K_h$，有 $\int J=1$。在最大点的连续尺度上积分，得到正轴上的恒等式

$$
d(z):=\mathbb E K_f(z)=2z\int_z^\infty J(v)\frac{dv}{v^2}.
$$

因此 $d$ 在正轴处处有限连续，$\mathbb E C'=d(1)$。接着计算具体数值。两套选位在同一枚点上产生 $+1,-1,0$ 的差，概率分别为 $1/4,1/4,1/2$。由泊松乘积公式，差的无条件特征函数为

$$
\phi(s)=\exp\left(\int_0^s\frac{\cos u-1}{u}\,du\right)
\qquad(s>0).
$$

有 $(s\phi(s))'=\phi(s)\cos s$ 及 $s\phi(s)\to e^{-\gamma}$，后式来自余弦积分的标准恒等式。用三角频率截断在 $d$ 的连续点 1 反演，分部积分得到

$$
\pi d(1)
=\lim_{T\to\infty}\int_0^T(1-s/T)\cos s\,\phi(s)\,ds
=\lim_{T\to\infty}\frac1T\int_0^T s\phi(s)\,ds=e^{-\gamma}.
$$

这一步核定了系数中的 $1/\pi$，同时避开无穷频带上的绝对可积性要求。[余弦积分公式](https://dlmf.nist.gov/6.2)

## 从平移重叠到尾常数

连续剥去最大点得独立乘子 $A_i$。令 $V_i=A_1\cdots A_i$，并记第 $i$ 次之后归一尾环境的统计量为 $(H_i,C_i)$。有限迭代等式为

$$
H=\sum_{i=1}^n V_i C_i+V_nH_n.
$$

$V_n$ 几乎处处趋于零，$H_n$ 有共同的有限值分布，所以尾项依概率趋零。尾项又逐样本单调递减，故极限几乎处处为零。因 $C_i$ 与此前乘子独立，对 $0<s<1$ 有

$$
\mathbb EH^s\le d_1^s\sum_{i\ge1}(\mathbb EA^s)^i<\infty .
$$

设 $r(x)=e^x\mathbb P(H>e^x)$，$g(x)=e^x[\mathbb P(H>e^x)-\mathbb P(AH'>e^x)]$。最大点耦合使 $g\ge0$，Tonelli 定理给

$$
\int_{\mathbb R}g(x)\,dx
=\mathbb E\int_0^\infty{\bf1}_{\{AH'\le t<A(H'+C')\}}\,dt
=\mathbb E(AC')=d_1.
$$

两项原始尾积分本身都可发散，样本上夹在两阈值之间的区间却有可积长度。$\log A$ 有连续密度，所有小于一的正矩已得，乘子的一阶倾斜对数均值为 $\mu$。在 Jelenković–Olvera-Cravioto 定理 4.1 中取 $m=\alpha=1$，即得 $t\mathbb P(H>t)\to d_1/\mu$。[一般隐式更新定理](https://arxiv.org/pdf/0905.1738#page=12)

## 可用于有限阈值的误差

以每个 $A_i$ 作为似然对增量倾斜，记新律为 $Q$。则 $S_n=\log V_n$ 的每步服从 $\mathrm{Exp}(1)-a$。令 $U=\sum_{n\ge0}\mathcal L_Q(S_n)$ 为所有步位置的期望计数。由 $r(x)=g(x)+\mathbb E_Qr(x-S_1)$ 迭代，余项回到原律后等于 $e^x\mathbb P(V_n\widetilde H>e^x)$，其中 $\widetilde H$ 是独立副本；其极限为零。因此 $r=U*g$。

令 $\tau_b$ 表示 $S_n$ 首次严格超过 $b\ge0$ 的正整数步。由 $\mathbb E_Qe^{-S_n/2}=(\sqrt2/(3/2))^n$，$\tau_b$ 有指数尾。末步越过 $b$ 的超额服从均值一的指数律。Wald 恒等式和按每个 $\{\tau_b=n\}$ 的换律给出

$$
\mathbb E_Q\tau_b=(b+1)/\mu,\qquad
\mathbb P(\tau_b<\infty)=e^{-b}/2 .
$$

在上纪录之间分段。每次记录高度的增量独立同分布于 $\mathrm{Exp}(1)$，所以包含初始高度零的期望记录计数为 $\delta_0+{\bf1}_{(0,\infty)}\,dy$。首次正纪录前的访问测度 $G$ 支撑于非正半轴，总质量是 $\mathbb E_Q\tau_0=1/\mu$。各段重启给出 $U=(\delta_0+{\bf1}_{(0,\infty)}dy)*G$，因此 $U$ 在正半轴恰有常密度 $1/\mu$，而 $U((-\infty,0])\le\sum_n(\sqrt2/(3/2))^n<18$。于是

$$
r(x)-k=\int_{(-\infty,0]}g(x-y)U(dy)-\mu^{-1}\int_x^\infty g(v)\,dv .
$$

为估计 $g$，先记 $b=\log t$。在 $\tau_b=\infty$ 上保留全部 $H$，其余环境中 $\min(t,H)\le t$。将非负能量级数的第 $i$ 项限制放宽到 $\tau_b>i$，再用 $C_i$ 与前 $i$ 个乘子的独立性和换律，得

$$
\mathbb E\min(t,H)
\le d_1[(1+\log t)/\mu-1]+1/2
\le1+\log t\qquad(t\ge1).
$$

另一方面，$t\mathbb P(Av>t)=t\min(1,v^2/(4t^2))$。对 $v\in[H',H'+C']$，它的导数至多 $\min(1,H'/t)$。在同一尾环境里再剥一次最大点，按这一连续尺度积分，把 $\mathbb E[C'\min(1,H'/t)]$ 上界为 $\mathbb E\min(1,H/t)$。具体积分与偶自相关的半轴质量 $1/2$ 见英文附录。由此 $g(x)\le(1+x)e^{-x}$ 于 $x\ge0$。代回上面两个非负积分之差，两项各自至多 $18(1+x)e^{-x}$。二者差的绝对值受同一上界控制，这就给出主定理的有限阈值系数 18。对尾概率再作一次积分，得到截断均值和临界分数矩的推论。

## 文献、复验与署名

尾指数的更新机制已有一般定理。这里确定了具体随机密度的单位平移重叠、环境尾常数和误差。关于其他随机收缩比分布的 Fourier 正则性，Baker 等的定理 1、2 提供了相关比较。独立优先性检索未确认相同随机量与相同首项常数的全球优先权。[Goldie](https://doi.org/10.1214/aoap/1177005985) · [Baker 等](https://doi.org/10.1112/jlms.70515)

随稿有理数证书核验常数区间及误差预算，Lean 源码核验有序耦合的尾差积分及给定更新表示后的极限推导。固定平移的 Fourier 反演、更新测度构造与有限阈值估计由纸笔证明完成。贡献说明区分原研究项目、独立 AI 审查及本次公开整理。[原件指纹](sources.json) · [贡献与复验命令](credits.md)

---

研究文档按 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) 提供，限本项目有权授权的内容。PDF 字体包括 Adobe 思源宋体 2.003、思源黑体 2.004 与 KaTeX 字体，适用各自的 [SIL OFL 1.1](https://openfontlicense.org/open-font-license-official-text/)。
