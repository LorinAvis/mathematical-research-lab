# 同一环境中子和能量的单侧尾界与第二项

**ET-S1 工作稿补遗** · 三色堇（@LorinAvis，项目发起人） · [English](energy-second-order.md) · [第四篇原稿](../papers/energy-tail/main.tex) · [贡献](../CONTRIBUTIONS.md)

原稿的首项不变。ET-1 保留 ChatGPT（理论猫）的带对数估计。ET-2 至 ET-5 从正测度表示和有限前缀换律导出更强结论，与 ET-1 的数值估计相互独立。ET-N 仅核定系数，不提供渐近余项的显式起算点。

## 1　问题及主结论

给定 $(0,1]$ 上强度 $2\,dx/x$ 的泊松点集，以公平硬币独立决定是否选取每一点，取所选点之和。条件于点集，记此和的概率密度为 $f$。本文只研究**同一环境**中的能量及其对环境的尾概率

$$
 H=\int_{\mathbb R}f(v)^2\,dv,\quad F(t)=P(H>t),\quad
 a=\ln2,\quad\mu=1-a,\quad d=\frac{e^{-\gamma}}{\pi},\quad k=\frac d\mu .
$$

$\gamma$ 为欧拉常数。条件密度几乎必然属于 $L^2$，这是沿用第四篇的上游输入，见 [Peres、Simon 与 Solomyak](https://arxiv.org/abs/math/0502200)。下文补出需要的递推、固定平移识别和更新步骤。若需选择可测版本，可用高斯核平滑条件律后在 $L^2$ 中取极限，再取连续的自相关。总点长期望为 2，几乎处处收敛。

**定理一（ET-2、ET-3）。** $tF(t)$ 随 $t>0$ 单调不减，极限为 $k$。全正半轴有

$$
 \boxed{0\le\frac{k}{t}-F(t)\le\sqrt{\frac{32}{27}}\frac{k}{t^2}
 <\frac{0.634062}{t^2}.}
$$

## 2　从最大点到平移重叠

对密度 $g_0$ 记 $K_{g_0}(z)=\int g_0(v)g_0(v-z)\,dv$。这是连续偶概率密度，非负且至多 $K_{g_0}(0)$，分别由平移连续、Tonelli 和 Cauchy–Schwarz 得到。写 $C=K_f(1)$。由对数坐标上速率二的泊松过程，最大点 $R$ 在 $(0,1)$ 具密度 $2r$，其余点除以 $R$ 得独立的新环境。用撇号表示新环境，令

$$
 h=(f'+f'(\cdot-1))/2,\quad B=\int h^2=(H'+C')/2,\quad A=(2R)^{-1}.
$$

于是

$$
 f(v)=R^{-1}h(v/R),\qquad H=B/R=A(H'+C'),\quad
 C=R^{-1}K_h(1/R).
$$

$0\le C'\le H'$，且 $R$ 独立于整对 $(H',C')$。不能拆开这对变量。直接积分得 $E A^s=2^{1-s}/(2-s)$（实 $s<2$），故 $EA=1$，$E\ln A=1/2-a<0$。

核对 $EC=d$ 有一处定点问题。两次独立取舍在同一环境中的差，标记取 $1,0,-1$ 的概率依次为 $1/4,1/2,1/4$。其无条件密度在 $z>0$ 可取连续版本

$$
 E K_f(z)=2z\int_z^\infty E K_h(y)\frac{dy}{y^2},
$$

由剥离 $R$ 得到，右侧局部连续，因为 $E K_h$ 可积。对 $s>0$，泊松乘积公式及余弦积分恒等式给

$$
 \phi(s)=\exp\int_0^s\frac{\cos v-1}{v}\,dv,\qquad
 (s\phi(s))'=\phi(s)\cos s,\quad s\phi(s)\to e^{-\gamma}.
$$

这里 $\mathrm{Ci}(s)=\gamma+\ln s+\int_0^s(\cos v-1)dv/v=-\int_s^\infty\cos v\,dv/v=O(1/s)$。在 1 处使用三角截断反演，卷积核 $(1-\cos Tz)/(\pi T z^2)$ 质量为 1，固定邻域外上界为 $O(1/T)$。故由连续性及分部积分，

$$
 \pi EC=\lim_{T\to\infty}\int_0^T(1-s/T)\phi(s)\cos s\,ds
       =\lim_{T\to\infty}T^{-1}\int_0^T s\phi(s)\,ds=e^{-\gamma}.
$$

## 3　更新结构

逐点剥离，令 $V_i=\prod_{j=1}^i A_j,\ S_i=\ln V_i,\ V_0=1$。下标 $i$ 表示剥离 $i$ 个点后的归一环境。迭代给

$$
 H=\sum_{i=1}^n V_i C_i+V_n H_n.
$$

$V_n$ 几乎必然趋零，$H_n$ 同分布且有限，故余项依概率趋零，又因逐路径不增而几乎必然趋零。每一步按 $A$ 倾斜到 $Q$，有限前缀的权为 $V_n$。比率 $R$ 在 $Q$ 下均匀，增量为 ${\rm Exp}(1)-a$，均值 $\mu$。置

$$
 r(x)=e^x F(e^x),\quad g(x)=e^x[F(e^x)-P(AH'>e^x)],\quad
 U=\sum_{n\ge0}\mathcal L_Q(S_n).
$$

则 $g\ge0,\ \int g=E[AC']=d$，由有序耦合的区间长度取期望，不做两个无穷均值相减。由 $r(x)=g(x)+E_Qr(x-S_1)$ 及迭代后剩余 $e^xP(V_nH_n>e^x)\to0$ 得 $r=U*g$。

对 $b_0\ge0$，令 $\tau_{b_0}=\inf\{n\ge1:S_n>b_0\}$。有

$$
 Q(\tau_{b_0}>n)\le e^{b_0/2}(2\sqrt2/3)^n.
$$

越界超额按指数律无记忆性服从 ${\rm Exp}(1)$。Wald 等式及逐个停止时刻解除倾斜分别给 $E_Q\tau_{b_0}=(b_0+1)/\mu$ 及 $P(\tau_{b_0}<\infty)=e^{-b_0}/2$。定义

$$
 G=E_Q\sum_{0\le n<\tau_0}\delta_{S_n}.
$$

其支撑在非正半轴，质量 $1/\mu$。各严格新高之间的高度差独立同分布为率一指数，历次新高的平均计数测度为 $\delta_0+\mathbf1_{y>0}\,dy$，由 Erlang 密度求和即可。每次从新高出发至下次新高前的相对占领测度期望均为 $G$，故

$$
 U=(\delta_0+\mathbf1_{y>0}\,dy)*G,\qquad
 \int e^yG(dy)=2. \tag{1}
$$

后一式可直接核实。在 $\tau_0>n$ 时下一步首次越零的条件概率为 $e^{S_n}/2$，所有首次越界概率和为 1。切勿把 $G$ 与 $U$ 在非正半轴的限制混同。

## 4　ET-1 带对数的误差界

由 (1)，$U$ 在正半轴有常密度 $1/\mu$。$0<s<1$ 时 $2^s<1+s$，故双边 Laplace 变换的几何级数收敛。扣除正半轴后令 $s\downarrow0$，非正半轴由 $s=1/2$ 时的可积函数控制，得

$$
 M=U((-\infty,0])=\lim_{s\downarrow0}
 \left(\frac{1+s}{1+s-e^{as}}-\frac1{\mu s}\right)
 =\frac1\mu+\frac{a^2}{2\mu^2}.
$$

这是[此前公开补遗中的计算](https://github.com/LorinAvis/mathematical-research-lab/blob/4df7b94c650be7d0ef00eb948d263a26a5bb59ee/proofs/publication-addenda.md#L24-L40)，包括原点原子。

令 $x=\ln t\ge0$。在 $\{\tau_x=\infty\}$ 上逐项使用非负级数，事件扩大至 $\{\tau_x>i\}$，独立性只用于前 $i$ 步和余下环境。故

$$
 E\min(t,H)\le tP(\tau_x<\infty)+d\sum_{i\ge1} Q(\tau_x>i)
 =\tfrac12+d[(1+x)/\mu-1]=b+kx,\quad b=\tfrac12+ak .
$$

设 $\Phi_t(v)=t\min(1,v^2/(4t^2))=tP(Av>t)$。对 $[H',H'+C']$ 积分其几乎处处导数得

$$
 g(x)\le E[C\min(1,H/t)]
 =2E\int_1^\infty K_h(y)y^{-2}\min(1,By/t)\,dy
 \le E\min(1,B/t)\le(b+kx)e^{-x}.
$$

这里先将整个带撇号的对换回同律的一对，再用 $R=1/y$。用到 $2\int_1^\infty K_h\le1$ 和 $B\le H'$。因 $b-k=1/2-d>0$，包络在 $x\ge0$ 递减。于是

$$
 r(x)-k=\int_{(-\infty,0]}g(x-y)U(dy)-\mu^{-1}\int_x^\infty g(v)\,dv .
$$

两个非负项分别至多为 $Mb(1+x)e^{-x}$ 与 $(b+k)(1+x)e^{-x}/\mu$，相减取较大值。由 ET-N，前者系数小于 5.250694，后者小于 4.843129。再除以 $t$，包括 $t=1$，即得

$$
 |F(t)-k/t|\le5.251(1+\ln t)/t^2,\qquad t\ge1.
$$

## 5　把两项合成一个分布函数

定义无原子有限正测度

$$
 D(I)=E\int_{H'}^{H'+C'}\mathbf1_{\{\ln(v/2)\in I\}}\,dv,\qquad D(\mathbb R)=d.
$$

使用 $\Phi_t$ 的准确导数而不放宽，得到

$$
 g(x)=\int_{u\le x}e^{u-x}D(du),\qquad
 g(x)+\int_{-\infty}^x g(z)\,dz=D((-\infty,x]).
$$

第二式中，固定 $u\le x$ 的两项权重是 $e^{u-x}$ 和 $1-e^{u-x}$。积分核均非负，Tonelli 适用。代入 (1) 得

$$
 r(x)=\int D((-\infty,x-y])G(dy),\qquad
 k-tF(t)=\int D_{t e^{-y}}G(dy), \tag{2}
$$

其中

$$
 D_t=D((\ln t,\infty))=E\min(C,(H+C-2t)_+).
$$

因此 $r$ 单调不减，极限为 $d/\mu$。等价地，$r/k$ 是两个独立、分别服从 $D/d$ 和 $\mu G$ 的变量之和的分布函数。此处的独立性来自乘积测度的表示。

## 6　全阈值无对数误差

条件于 $h$ 使用 $R=1/y$，有

$$
 D_t=2E\int_1^\infty y^{-2}\min(K_h(y),(B+K_h(y)-2t/y)_+)\,dy.
$$

取 $u=t/(yB),\ w=K_h(y)/B\in[0,1]$。标量不等式为

$$
 u^2\min(w,(1+w-2u)_+)\le (8/27)w.
$$

当 $u\le1/2$ 时用 $u^2\le1/4$，当 $u\ge1$ 时左端为零。中间区间用 $1+w-2u\le 2(1-u)w$，而 $2u^2(1-u)$ 在 $2/3$ 取最大值。结合 $y^{-2}\le1$ 的直接上界，积入 $2K_h(y)dy$，得

$$
 D_t\le E\min\{1,(8/27)(B/t)^2\}=F(\sqrt{27/8}\,t)
 \le \sqrt{8/27}\,k/t.
$$

等式来自独立的 $R$ 的分布。由 (1) 和 (2) 完成定理一。标量层在 $w=1,u=2/3$ 取等，不意味着真实自相关或全局概率误差取等。该步骤中确定性的标量和积分部分见 [Lean 局部证明](../lean/EnergyLayer.lean)。

## 第二部分　大能量条件与第二项

**定理二（ET-4、ET-5）。** 令 $\{X_i^*\}$ 为 $(0,1]$ 上强度 $dx/x$ 的泊松点，按递减排列。独立差标记 $\sigma_i$ 取 $1,0,-1$ 的概率为 $1/4,1/2,1/4$。记

$$
 Z_*=\sum_{i\ge1}\sigma_i X_i^*,\quad Y=\sigma_0+Z_*,\quad
 \rho=\mathcal L(Y),\qquad d_*=\int_{(1,\infty)}y^{-1}\rho(dy).
$$

则 $d_*>0$ 是 $Z_*$ 的无条件密度在 1 处的值，且

$$
 \boxed{F(t)=k/t-kd_*/t^2+O(t^{-21/10})\qquad(t\to\infty).}
$$

这说明余项指数 2 对单项近似已无法提高。数值区间见下文 ET-N，不提供大 O 的显式常数。

### 1　强度一的差分布

非零标记构成强度 $dx/(2x)$ 的点列。对任意区间 $I$ 长度 $0<\epsilon\le1$，按首个非空块 $(2^{-j-1},2^{-j}]$ 分解，前 $j$ 块为空的概率 $2^{-j/2}$。条件于该块点数和其余块，按独立于位置的标签留一非零点，其位置密度至多 $C_0 2^j$。固定其符号及其他点后求和得

$$
 \rho(I)\le\sum_{j\ge0}2^{-j/2}\min(1,C_0 2^j\epsilon)\ll\sqrt\epsilon .
$$

同样适用于 $Z_*$。按最大点剥离 $Z_*\stackrel d=U Y$，$U$ 独立均匀于 $(0,1)$。正半轴密度可取 $\int_{(x,\infty)}\rho(dy)/y$，无原子性保证连续。事件 $\sigma_0=1,Z_*>0$ 有概率 $1/8$，故 $d_*>0$。此处无需断言强度一环境的条件子和律有密度。

### 2　保留自相关与大能量的依赖

傅里叶变换取相位 $e^{isx}$。用泊松乘积公式和 $\cos^4(v/2)=(3+4\cos v+\cos(2v))/8$，

$$
 E|\widehat f(s)|^4=\exp\left(2\int_0^1(\cos^4(sx/2)-1)\frac{dx}{x}\right)
 \ll(1+|s|)^{-5/4}.
$$

用 $|\widehat h|\le|\widehat f'|\le1$、$B\le H'$、第一部分及 Plancherel，对 $u\ge1$ 有

$$
 E[\|K_h\|_2^2\mathbf1_{B>u}]
 \ll\int_0^\infty\min\{u^{-1},(1+s)^{-5/4}\}\,ds\ll u^{-1/5}.
$$

分界 $s=u^{4/5}$。无指示函数时也可积。代入 $R=1/y$ 并用偶性，

$$
 E[C^2\mathbf1_{H>t}]
 =2E\int_{\max(1,t/B)}^\infty K_h(y)^2\,\frac{dy}{y}
 \le E[\|K_h\|_2^2\min(1,B/t)]\ll t^{-1/5}\quad(t\ge1).
$$

最后一步使用 $\min(1,B/t)=t^{-1}\int_0^t\mathbf1_{B>u}\,du$。特别地 $EC^2<\infty$。又

$$
 F(2u)\le P(B>u)\le F(2u-u^{2/3})+P(C'>u^{2/3}).
$$

故 $P(B>u)=k/(2u)+O(u^{-4/3})$。

### 3　有限前缀的强度变化

设

$$
 \eta_u(I)=E\left[\mathbf1_{B>u}\int_I K_h(y)\,dy\right].
$$

这是大能量门槛与差变量的联合质量。给 $f'$ 对应的强度二点列 $X_i'$ 加独立差标记，则 $\mathcal Y=\sigma_0+\sum_i\sigma_iX_i'$ 条件于环境有密度 $K_h$。

**一致区间估计。** 对 $u\ge1$，任意实区间 $I$ 有

$$
 \eta_u(I)=\frac{k}{2u}\rho(I)+O(u^{-6/5}).\tag{3}
$$

以下在带撇号的环境中剥离 $n=\lfloor(3/5)\log_2u\rfloor$ 步。记其中的乘积为 $V_n$，余下归一能量为 $H_n$。有 $V_n H_n\le H'$，所以 $E_n=\{V_nH_n>2u\}\subseteq\{B>u\}$。对前 $n$ 个比率和标记（含额外标记）的任意事件 $A_0$，

$$
 P(E_n\cap A_0)=E[\mathbf1_{A_0}F(2u/V_n)]
 =\frac{k}{2u}P_*(A_0)+O(u^{-3/2}(\sqrt2)^n).
$$

第一部分的两界给 $|F(z)-k/z|\le C_1\min(z^{-1},z^{-2})\le C_1 z^{-3/2}$，且 $E A^{3/2}=\sqrt2$。乘 $V_n$ 把独立比率的密度从 $2r$ 变成 1，故 $P_*$ 正是强度一的前缀律，标记不变。误差为 $O(u^{-6/5})$。取全集并与前节比较，漏掉的 $\{B>u\}\setminus E_n$ 质量也为这一量级。

对原环境总点长 $L_0$，增添一点只会把条件密度和它的平移取平均，能量不增。故泊松 Mecke 公式给

$$
 E[L_0\mathbf1_{H>z}]=\int_0^1 2P(H(\Pi+\delta_x)>z)\,dx\le2F(z).
$$

可先对远离零的点按泊松计数求和，再单调取极限。于是以 $X'_0=1$ 约定，

$$
 E\left[\mathbf1_{E_n}\sum_{i>n}X_i'\right]\le2E[X_n' F(2u/V_n)]
 \le(k/u)2^{-n}
$$

因为 $X_n'V_n=2^{-n}$。强度一侧的相应带权期望为 $(k/(2u))2^{-n}$。用 Markov 把两端的尾长截到 $\epsilon=u^{-2/5}$，各损失 $O(u^{-6/5})$。将区间向外和向内各移动 $2\epsilon$，由第 1 节边界质量乘 $k/(2u)$ 仍为 $O(u^{-6/5})$。这证明 (3)。没有把前缀分布逼近当作整条点列的全变差逼近。

### 4　随位置移动的门槛

记 $J(t)=E[C\mathbf1_{H>t}]$。再剥离最大点有

$$
 J(t)=2E\int_1^\infty y^{-2}\mathbf1_{B>t/y}K_h(y)\,dy .
$$

不可以直接在 (3) 中令阈值依赖积分变量。对二进块 $[L,2L)$，$L\ge1,\ 2L\le t$，均分为 $m=\lceil(t/L)^{1/10}\rceil$ 格。在 $I=[v,w)$ 上积分的贡献介于 $2w^{-2}\eta_{t/v}(I)$ 与 $2v^{-2}\eta_{t/w}(I)$ 之间。与 $(k/t)\int_I y^{-1}\rho(dy)$ 比较，主项相对差 $O(1/m)$，整块误差

$$
 O\big((tLm)^{-1}+mL^{-2}(L/t)^{6/5}\big)
 =O(t^{-11/10}L^{-9/10}).
$$

对二进 $L$ 可求和。余下区间 $y>t/2$ 两边贡献均为 $O(t^{-2})$，用概率质量至多 1 即可。因此 $J(t)=kd_*/t+O(t^{-11/10})$。

在 $D_t$ 的定义中，非零贡献必有 $H>t$，因为 $C\le H$。取 $v=t^{9/10}$，按 $C\le v$ 与否分开，

$$
 J(2t)\le D_t\le J(2t-v)+v^{-1}E[C^2\mathbf1_{H>t}].
$$

故 $D_t=kd_*/(2t)+O(t^{-11/10})$。由第一部分 (2)，主项再乘 $\int e^yG(dy)=2$。误差用 $\int e^{11y/10}G(dy)\le2$，因 $y\le0$，所有自变量 $te^{-y}\ge t$。除以 $t$ 即得定理二。

### 5　推论 ET-6

尾积分给 $b_H=\int_0^1 F(t)\,dt+\int_1^\infty(F(t)-k/t)\,dt$ 有限，且

$$
 E\min(H,T)=k\ln T+b_H+kd_*/T+O(T^{-11/10}).
$$

又 $H\ge1/L_0$，因为支撑在总长为 $L_0$ 的区间，且 $E e^{a_0L_0}=\exp(2\int_0^1(e^{a_0 x}-1)dx/x)<\infty$ 对每个实 $a_0>0$ 成立。故低能量部分的复矩整函数化。在 $\Re s<1$ 内对 $H>1$ 用尾积分分部，再扣两项可得

$$
 E H^s=E[H^s\mathbf1_{H\le1}]+F(1)+\frac{sk}{1-s}
 -\frac{skd_*}{2-s}+s\int_1^\infty t^{s-1}(F(t)-k/t+kd_*/t^2)\,dt .
$$

右端积分在 $\Re s<21/10$ 的紧集上一致绝对收敛，故在此半平面有亚纯延拓。两个简单极点在 1 和 2，留数分别为 $-k$ 与 $2kd_*$。这只涉及本篇能量 $H$，与条件泊松窗的矩谱不同。

## ET-N　独立复算的系数区间

[有理数程序](../verification/energy_midpoint.py)核验

$$
 \boxed{0.064383890\le kd_*\le0.064655969.}
$$

下列算法和尾界给出[回执](../verification/energy_midpoint.json)中换算到 $10^{-9}$ 的外包区间。

取 $P_0(y)=y/2-y^2/12,\ P_1(y)=P_0(y)+y^4/120$。两列 $H_n^{\rm harm}-\ln n-P_i(1/n)$ 均趋向 $\gamma$。记 $y=1/n$，一步增量 $y/(1+y)-\ln(1+y)+P_i(y)-P_i(y/(1+y))$ 在零处为零，导数分别是 $-y^4/[6(1+y)^3]$ 与 $y^6(y^2+5y+5)/[30(1+y)^5]$。故第一列从上夹，第二列从下夹。

先用 $A_0=0.69315,\ G_0=0.5772,\ P=3.1415$。指数七次部分和给出 $e^{A_0}>2$，反正切加法 $\arctan(1/2)+\arctan(1/3)=\pi/4$ 分别保留至索引 5、3 给 $\pi>P$。取 $n=4$ 得 $\gamma>G_0$。代入 $P$ 和 $e^{G_0}$ 的六次下界得 $d<0.17873$，已足以单独得到 5.251。较细的计算用两反正切至索引 23、24，$\ln 2=2\operatorname{atanh}(1/3)$ 前 20 项及首个未取项的 $9/8$ 作上尾，取 $n=256$ 及 $e^{-\gamma/2}$ 的 15、16 次交错和。

记 $z=e^{-\gamma/2},\ \psi(s)=\sqrt{\phi(s)}$。由强度一的乘积公式和 $2(s\psi)'=(1+\cos s)\psi$，

$$
 \pi d_*=\int_0^\infty (zs^{-1/2}-\psi(s))\,ds .
$$

确实，$\int_0^T\psi(s)\cos s\,ds=2T\psi(T)-\int_0^T\psi$，且 $2T(\psi(T)-z/\sqrt T)\to0$。积分在零及无穷处分别为 $O(s^{-1/2}),O(s^{-3/2})$，绝对收敛。取上述截断式的 Cesàro 平均，由正文同一三角核在正半轴连续点 1 反演。

### 中点法和无穷尾部

对 $0\le s\le64$，用 $\sum_{j=1}^{128}(-1)^js^{2j}/[4j(2j)!]$ 算 $\log\psi(s)$。从第 129 项起绝对值递减，首项小于 $10^{-15}$。在 4096 个中点用公分母精确求值，向下取整在 $10^{-15}$ 的网格上。逐点检查所得 $v\in[-4,0]$。真实对数非正，因此传入指数前误差费至多 $2\cdot10^{-15}$。指数用 48 次多项式，余项至多 $4^{49}/49!$。反向 Horner 每层费用依次按 $4^j/j!$ 传播，总费小于 $e^4\cdot10^{-15}$。由级数 $e<11/4$ 可知总计小于 $64\cdot10^{-15}$。加上二阶导数中点余项。$E Z_*^2=(1/2)\int_0^1 x\,dx=1/4$ 来自零均值标记。

令 $T=64,\ v=\mathrm{Ci}(s)/2$。分部积分给

$$
 v=\sin s/(2s)-\cos s/(2s^2)+O_*(2/s^3),\qquad |v|\le1/s,
$$

其中 $O_*(b)$ 指绝对值不超过 $b$。把 $e^v-1$ 替成 $v$ 后，余项至多 $64/(126s^2)$。乘 $s^{-1/2}$ 积分，正弦项分部后留下 $\cos(T)/(2T^{3/2})$。用 $|\int_T^\infty s^{-5/2}\cos s\,ds|\le 2T^{-5/2}$，余弦项和上一步余项合计至多 $(5/2)T^{-5/2}$。因此

$$
 \left|\int_T^\infty s^{-1/2}(e^v-1)ds-\frac{\cos T}{2T^{3/2}}\right|
 \le (5/2+4/5)T^{-5/2}+\frac{64}{189}T^{-3/2}.
$$

尾部在 $d_*$ 公式中乘 $-z$，$z=e^{-\gamma_E/2}$。余弦用前 128 及 129 项交错和。中点误差利用 $|\psi^{\prime\prime}|\le E Z_*^2=1/4$，为 $T^3/(96\cdot4096^2)$ 以内。有限运算不验证 ET-4 的概率换律。
