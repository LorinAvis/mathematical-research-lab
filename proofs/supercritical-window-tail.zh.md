# 超临界窗长的小值尾与首个逆矩极点

**研究组候选稿，待异组复核** · 三色堇（@LorinAvis，项目发起人） · [English](supercritical-window-tail.md) · [贡献说明](../CONTRIBUTIONS.md)

研究组（Codex）推导并完成组内交叉核查。此稿的相位、定强度小值尾、首极点及系数导数均单列候选，尚无独立同行评审或全局优先性结论。出发点为理论猫的[统一近似稿](near-critical-window.zh.md)。本节保留超临界强度，在两种计数速率下重建第一篇的反序构造和相位证明。常数、概率和矩一律针对普通超临界窗，真实窗只对同一点列的子和取一次 Lebesgue 测度。

## 1　结论与模型

令 $a=\ln 2,\ 0<\theta\le\Theta<\infty$，定义

$$
 b=a\theta,\quad q=e^{-b},\quad \lambda=\theta/(1-q),\quad
 \rho=a\lambda,\quad \nu=\rho q=\rho-b\in(0,1).
$$

在 $(0,1]$ 上放强度 $\lambda\,dx/x$ 的泊松点列，子和紧集为 $K$，$V=|K\cap[0,1]|$。二进时间 $s=-\log_2 x$，故点率为 $\rho$。令 $N_s$ 为计数，
$D_*=\sup_{s\ge0}(s-N_s), D=\sup_{j\in\mathbb N_0}(j-N_j)$。
记 $F_\theta(v)=\Pr_\lambda(V\le v)$。

**NC-P、NC-T。** 以下 $X_{\theta,\infty}$ 是同强度的反序整线极限。令 $g_\nu$ 为在独立、普通且二进点率为 $\nu$ 的外层环境中，公平子和不超过 1 的条件概率。设 $W_\theta=X_{\theta,\infty}g_\nu$。有

$$
 \boxed{\displaystyle
 F_\theta(v)=v^\theta\{A(\theta)+O_\Theta(\theta v^{1/4})\},
 \qquad A(\theta)=\frac{1-e^{-a\theta}}{a\theta}
                      \mathbb E W_\theta^{-\theta}>0 .}
 \tag{T}
$$

对 $0<v\le1$ 一致。特别地，每个固定超临界强度都给出真正的常数首项，$v^{-\theta}F_\theta(v)$ 不能在不同二进相位保留不同的极限。误差中的 $1/4$ 只取一个方便的正指数。

**NC-C。** 连续延拓至 $A(0)=1$。沿用[第一篇](../papers/poisson-windows/main.tex)的 $c=\frac12+\mathbb E\log_2 W_0$，其中 $W_0=Xg$ 为临界乘积。则

$$
 A'(0+)=-ac,\qquad
 \mathbb E_\lambda\ln(1/V)=\frac1\theta-ac+o(1).
 \tag{C}
$$

若用强度差 $\delta=\lambda-1/a$，后一式常数为 $a/6-ac$，主项为 $1/(2\delta)$。

**NC-M。** $M_\theta(s)=\mathbb E_\lambda V^{-s}$ 由 $\Re s<\theta$ 亚纯延拓至 $\Re s<\theta+1/4$。此域唯一极点为 $s=\theta$，简单，留数 $-\theta A(\theta)$。这是普通窗自身的逆矩函数，不能移作整线札记的矩谱结论。第 6 节还给出扣去显式项后的趋临界导数。

## 2　同强度的反序和统一估计

由[第二篇](../papers/multitarget-hitting/main.tex)第 122–139 行，$D_*$ 的尾为 $e^{-bt}$。又 $D\le D_*\le D+1$，故 $D=\lfloor D_*\rfloor$ 几乎必然。条件于 $D=d$ 的律记作 $P_{\theta,d}$，质量 $(1-q)q^d$。给定这层，速率为 $\nu$ 的前缀运行至首次达到亏损 $d$，接独立的原速率 $\rho$ 条件于 $D=0$ 的后缀。逐个停时使用似然比 $q^{N_j-j}=q^{-d}$ 见[全阈值札记](near-critical-window.zh.md)第 2 节。临界的 $P_{0,d}$ 按第一篇直接定义。

记 $X_{\theta,d}=2^d|K|,\ Y_{\theta,d}=2^dV$。从零层出发每次向前倒接一个独立 $\nu$ 的首降段，段长 $\tau$ 且含 $\tau-1$ 点。反序和正序有同样的分层边缘律，归一全线长度递减。以下三个估计将在全区间 $0\le\theta\le\Theta$ 使用。

**各阶矩。** 对任意固定 $m>0$，$X_{\theta,d},Y_{\theta,d}$ 的正负 $m$ 阶矩对所有 $d$ 一致有界。前稿第 3 节以 $\rho\le2$ 为主，扩大区间时取 $R=\max(2,a\Theta/(1-e^{-a\Theta}))$。每步支配变量改为 $1+\mathrm{Pois}(R)$，截断 $2i$ 的估计从充分大的 $i$ 起用 $(eR/(2i))^{2i}$，有限个初始项另计。高度 $z$ 每次访问的逃逸概率至少为 $\min_{1\le r\le R}r^2e^{-r}/(2z)>0$，故访问均值至多 $C_R z$。首达前漂移仍至少 $2e^{-1/2}$。用[全阈值札记](near-critical-window.zh.md)第 3 节的占用和 $U_d$，从任一时刻开始剩余费用的条件期望至多为 $C_R$。展开 $m$ 次幂，按非降时刻排列并对末时刻求和，反复取条件期望得 $\mathbb E U_d^m\le m! C_R^m$。同一截点 $J$ 满足 $\sup\mathbb E e^{tN_J}<\infty$（每个固定 $t>0$）。给定全部块计数，由[第一篇确定性计数引理](../papers/poisson-windows/moments.tex)，$\mathbb E[Y_{\theta,d}^{-m}\mid(n_i)]\le C_m 2^{mN_J} U_d^m$。柯西不等式给出各正整数阶的逆矩，再由单调范数推广至任意固定正阶。正矩直接用零层跨度和反序单调性。因而 $X_{\theta,d}\downarrow X_{\theta,\infty}>0$ 几乎必然且在一阶均值下收敛。

**同强度比较。** 对每层可耦合到同强度的参考乘积，使

$$
 \mathbb E|Y_{\theta,d}-W_\theta|\le C_\Theta 2^{-d/2}.
 \tag{L}
$$

取 $j=\lfloor d/2\rfloor<d$，$d=0$ 单列用一阶矩。独立于整个反序族取普通 $\nu$ 外层。前 $j$ 块后选内层深度 $\ell=d+N_j-j\ge d-j$。按首分歧块配对，全线重叠的条件期望至多

$$
 2^{-d}X_{\theta,\ell}^2 a^{-1}\sum_{i<j}2^{i-N_i}.
$$

其均值 $O_\Theta(2^{j-d})$。对单次倒接用同一计算和首降段的停止漂移，得到 $\mathbb E|X_{\theta,\ell}-X_{\theta,\infty}|\ll_\Theta 2^{-\ell}$ 对确定 $\ell$ 成立，再对外层条件化。裁窗和外层公平后缀的两项窄带误差各为 $O_\Theta(2^{-j})$。详见下面的条带论证。由 (L) 和 Fatou 或分布下半连续性，$W_\theta$ 的上述任意固定阶正负矩也一致有界。

**趋临界极限。** $\theta\downarrow0$ 时 $W_\theta\Rightarrow W_0$。可由 (L) 以及理论猫的联合极限取任意 $d\to\infty$，也可先固定反序层数和普通公平前缀长度，再用两端一致截断。这里未给强度趋临界的幂次速度。以下第 3–5 节不使用来稿的全阈值结论。

**随机条带。** 用 $\pi_j$ 表示给定外层点列的前 $j$ 块公平和分布，令

$$
 L_j^*=\max\big(\{2\}\cup\{2^i/a:1\le i\le j,\ \sum_{r=i}^j2^{1-r}n_r\ge1/2\}\big).
$$

若 $w$ 在给定计数后独立于前缀位置，则 $\mathbb E[\pi_j([1-w,1])\mid(n_r)_{r\le j},w]\le L_j^*w$。当 $w\ge1/2$ 这是平凡界。否则固定公平比特，若能落在条带中，首个选中块 $i$ 必须满足上述跨度条件。对一个预先选定的已选标签积分即可，密度至多 $2^i/a$。每个合格的 $i$ 都有 $\sum_{r\ge0}2^{-r}n_{i+r}\ge2^{i-2}$，左侧在普通外层下具有统一有界的一阶指数矩。对 $2^i\exp(-2^{i-2})$ 求和得 $\sup_j\mathbb E L_j^*<\infty$。

在[前稿](near-critical-window.zh.md)的裁窗不等式里，给定前缀计数和独立反序族，取 $w=2^{-j}S'$，其中 $S'$ 是所选内层跨度。先积位置，再由 $\sup_\ell\mathbb E[X_{\theta,\ell}S']<\infty$ 得裁窗期望损失 $O_\Theta(2^{-j})$。外层前缀的公平概率与 $g_\nu$ 之差同理，带宽改用独立普通延长的跨度。极限整线因子独立于整个普通外层，故乘以该因子后期望仍为同阶。连同重叠、整线截断两项共 $O_\Theta(2^{j-d}+2^{-j})$，得到 (L)。

## 3　相位律及其独立性

令 $U=D_*-d$。层内边缘密度为 $b e^{-bu}/(1-q)$ 于 $0<u<1$。倒接首降段使 $D_*$ 恰增加一，故反序耦合中所有层共用 $U$。写

$$
 J_d=\log_2 X_{\theta,d}+U,\qquad
 J=\log_2 X_{\theta,\infty}+U.
$$

仅凭边缘密度不能推出 $J$ 与 $U$ 独立。下面给出所需的恒等式。

固定 $0<s<1$。在原速率配置前插入空段，$D_*$ 增 $s$，全线长度乘 $2^{-s}$，故 $\log_2 |K|+D_*$ 不变。读入目标层 $d\ge1$ 后，来源为本层或上一层，后一层概率权重之比为 $q^{-1}$。令 $A_s=\{U\ge1-s\}$，$f$ 有界连续，$\phi$ 是 $[0,1)$ 上任意有界 Borel 函数。原速率的独立增量给

$$
 \mathbb E_{\theta,d}\!\left[1_{\{N_s=0\}} f(J_d)\phi(U)\right]
 =e^{-\rho s}\mathbb E[
 (1_{A_s^c}f(J_d)+q^{-1}1_{A_s}f(J_{d-1}))
 \phi(\{U+s\})].
$$

大括号表示小数部分。左侧另接一个独立的最外首降段到第 $d-1$ 层。所得 $X_d^*\le X_{\theta,d-1}$，二者的均值差趋零，故 $X_d^*\to X_{\theta,\infty}$ 依概率成立，且 $U$ 不变。最外段至少长 1，空段事件只读这一段，概率为 $e^{-\nu s}$，在极限中独立于内层。两边取极限给

$$
 \mathbb E[f(J)\phi(U)]
 =\mathbb E[e^{-bs+b\lfloor U+s\rfloor} f(J)\phi(\{U+s\})].
$$

取 $\phi(u)=e^{bu}\psi(u)$，对 $s$ 从 0 到 1 积分。得到 $e^{bU}$ 加权下的均匀相位独立于 $J$。逆加权只依赖 $U$，故原概率下 $U$ 独立于 $J$，且仍为上述截断指数律。有限层不作独立性断言。

## 4　消去整数取整

置 $Z=J+\log_2g_\nu,\ R_*=2^Z$，则 $W_\theta=R_*2^{-U}$ 且 $R_*$ 与 $U$ 独立。记 $x=\log_2(1/v)$。将每层 $Y_{\theta,d}$ 换为 $W_\theta$ 的参考分布，得到

$$
 F_*(v)=(1-q)\sum_{d\ge0}q^d\Pr(W_\theta\le2^{d-x})
       =\mathbb E q^{\max(0,\lceil x+Z-U\rceil)}.
$$

条件于 $Z$。当 $y=x+Z=m+r>0$，$m$ 为整数，$0\le r<1$，均值为
$q^m[1-(1-q)\Pr(U<r)]=q^{m+r}$。当 $y\le0$，均值为 1。故

$$
 F_*(v)=\mathbb E q^{(x+Z)_+},\quad
 A=\mathbb E q^Z=\frac{1-q}{b}\mathbb E W_\theta^{-\theta}.
$$

最后一步用了 $\mathbb E e^{bU}=b/(1-q)$。由 $R_*\ge W_\theta$ 及 $e^t-1\le te^t$ 对 $t\ge0$，

$$
 0\le v^\theta A-F_*(v)
 \le \theta v^\theta\mathbb E[R_*^{-\theta}
                   \ln(v/R_*)1_{\{R_*<v\}}]
 \le 4\theta v^{\theta+1/4}\mathbb E R_*^{-\theta-1/4}.
$$

此项保留了 $\theta$ 因子。均匀相位替换截断指数相位一般会给错误结果。

## 5　真实层换成参考层的费用

取整数 $M\ge 2\Theta+2$。条件于 $R_*$ 换元，$W_\theta$ 密度满足

$$
 f_\theta(w)\le C_\Theta w^{-1}\Pr(R_*\le2w)
 \ll_\Theta\min(1,w^{M-1}).
$$

分别用一阶与 $M$ 阶逆矩即可。令 $L_d=C_\Theta 2^{-d/2}$，用 (L)。两层在 $t$ 的分布函数差的绝对值 $E_d(t)$ 不超过
$L_d/h+\Pr(|W_\theta-t|\le h)$。对 $t\ge1$ 取 $h=\sqrt{L_d}$。对 $0<t\le1$ 取 $h=\sqrt{L_d/t^{M-1}}$，若 $h\le t$ 用局部密度，若 $h>t$ 用两个 $M$ 阶逆矩和 $t^{M+1}<L_d$。两种情形都得

$$
 E_d(t)\ll_\Theta 2^{-d/4}\min(1,t^{(M-1)/2}).
$$

代入 $t=2^{d-x}$。在 $d<x$ 时，$q^{d-x}$ 带来增长，但 $(M-1)/2-\theta-1/4\ge1/4$。在 $d\ge x$ 时无需小值密度。故

$$
 |F_\theta(v)-F_*(v)|
 \ll_\Theta (1-q)q^x 2^{-x/4}\sum_{d\ge0}2^{-|d-x|/4}
 \ll_\Theta \theta v^{\theta+1/4}.
$$

结合第 4 节即得 (T)。此处的 $\theta$ 因子来自层质量 $1-q$，在极小概率处没有用绝对误差替换相对误差。

## 6　系数导数、对数均值与矩极点

由统一正负矩和第 2 节第三点，
$\mathbb E\ln W_\theta\to\mathbb E\ln W_0$。用
$|e^z-1-z|\le |z|^2e^{|z|}/2$ 控制余项，有

$$
 A(\theta)=(1-b/2+O(b^2))
   (1-\theta\mathbb E\ln W_\theta+O(\theta^2))
   =1-a\theta c+o(\theta).
$$

对 (T) 取 $v=e^{-y}$，在 $y\ge0$ 积分，得
$\mathbb E\ln(1/V)=A(\theta)/\theta+O_\Theta(\theta)$，从而有 (C)。

设 $D_\theta(v)=F_\theta(v)/v^\theta-A(\theta)$。令 $s$ 为复数。在 $\Re s<\theta$ 以 $V^{-s}=1+s\int_V^1 v^{-s-1}\,dv$ 并用 (T) 保证绝对可积，得

$$
 M_\theta(s)=1+\frac{sA(\theta)}{\theta-s}
    +s\int_0^1v^{\theta-s-1} D_\theta(v)\,dv .
 \tag{M}
$$

余积分在 $\Re s<\theta+1/4$ 的任意紧集上一致绝对收敛，插入任何固定次 $|\ln v|$ 仍然可积，故全纯。留数符号为负，实轴从左趋近时函数趋正无穷。实际解析边界仍未知。

**与理论猫公式的交叉验证。** (T)、(C) 给任意 $v\downarrow0$ 时的联合式。对 $v$ 远离 0，由前稿第 5 节的固定层收敛和第 3 节正矩，逐层求和的尾部一致可忽略，亦得全阈值公式在这一区间的限制。反向，来稿 (1) 和 $H(v)=\log_2(1/v)+c+R(v)$ 给

$$
 D_\theta(v)/\theta \longrightarrow -aR(v)
$$

在 $0<v\le1$ 一致，且 (T) 另给支配 $C_\Theta v^{1/4}$。因而 (M) 在扣去前两项并除以 $\theta$ 后，于 $\Re s<1/4$ 的紧集上一致趋于

$$
 -a s\int_0^1 v^{-s-1}R(v)\,dv .
$$

这里对扣除极点后的表达式采用可去延拓。没有假定 $A$ 的二阶可微性。来稿自有的证明不使用 (T)，所以两条论证没有循环。

## 7　复核边界

[有限有理数检查](../verification/window_band.py)重放 1,242 个截断取整例子，并检查错误替换为均匀相位的反例。[Lean](../lean/WindowBand.lean) 的 phase_mix 只检查混合式的代数化简。相位独立性、同强度耦合、余积分及留数均依赖纸笔证明。本稿等待异组复核，不列入此前已经完成的两轮审查。
