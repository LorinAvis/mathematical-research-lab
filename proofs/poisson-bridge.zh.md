# 从泊松窗覆盖频率到有限多目标命中

**B1 工作稿补遗** · 三色堇（@LorinAvis，项目发起人） · [English](poisson-bridge.md) · [第一篇](../papers/poisson-windows/main.tex) · [第二篇](../papers/multitarget-hitting/main.tex) · [贡献](../CONTRIBUTIONS.md)

以下使用第二篇的临界零概率、有限多目标导数存在及严格正性和条件耦合，固定目标集，不断言随强度变化的目标族有一致余项。

## 命题

令 $a=\ln2,\ \lambda_c=1/a$。普通律 $\mathbb P_\lambda$ 的点强度为 $\lambda\,dx/x$ 于 $(0,1]$，$K$ 为全部子和构成的紧集，$T=|K|$ 为全线长度。固定非空有限目标集 $Y\subset(0,1]$，先设 $\max Y=1$。每个目标可在同一环境中独自选取子集，允许复用点。记

$$
 A_Y=\{Y\subset K\},\qquad V_Y=\int_0^1{\bf1}_{A_{tY}}\,dt,\qquad
 C(Y)=\lim_{\delta\downarrow0}\mathbb P_{\lambda_c+\delta}(A_Y)/\delta.
$$

用第一稿的整数深度律 $P_d$ 定义 $H_Y(v)=\sum_{d\ge0}P_d(V_Y>v)$。则

$$
 \boxed{C(Y)=2a\sum_{d\ge0}\mathbb E_{P_d}V_Y
      =2a\int_0^1H_Y(v)\,dv=2a\sum_{d\ge0}P_d(A_Y).} \tag{1}
$$

当 $Y=\{1\}$ 时，$V_Y=|K\cap[0,1]|$。第一稿的 $Y_d=2^dV_d$，故其 $H(v)=\sum_d\mathbb P(Y_d>2^dv)$ 正是 $H_{\{1\}}(v)$。这给出 $C((1))=2\ln 2\int_0^1H(v)\,dv$。一般目标集需用自身的 $H_Y$。

## 一、整数层和系数

将第二稿自然时间 $s=-\ln x$ 改为 $s=au$。临界计数 $N_u$ 的速率变为 1，点长变为 $2^{-u}$，走步 $W_{au}=a(u-N_u)$。令 $\tau_B=\inf\{s:W_s\ge B\}$。对正整数 $n$，首触 $an$ 必须满足 $u=n+N_u$，只可能发生在整数时刻。跳跃向下，确定网格上有点为零概率事件。

到整数 $j$ 为止记 $\xi_i=N_i-i,\ m=-\min_{0\le i\le j}\xi_i$。第二稿的 $nQ^{\rm hit}_{an}$ 对普通临界律的前缀密度为 ${\bf1}_{m<n}(n+\xi_j)$。第一稿的 $P_d$ 先按普通律走到首次 $\xi_i=-d$，再接独立的正条件律 $Q_1$。向下每步至多一格，所以 $P_d$ 的密度在 $d>m,d=m,d<m$ 时依次为 $1,\,1+m+\xi_j,\,0$。中间一项是首达后至 $j$ 的 Doob 密度，$d=0$ 时从零时刻即已切换。对 $0\le d<n$ 相加正好得到上述密度。两边给定计数的块内位置律相同，任意有限窗又被某个整数窗包含，故全路径上的有限测度满足

$$
              nQ^{\rm hit}_{an}=\sum_{d=0}^{n-1}P_d .         \tag{2}
$$

## 二、先固定障碍，再放开障碍

取 $\lambda=\lambda_c+\delta=\theta/(1-e^{-a\theta})=\lambda_c+\theta/2+O(\theta^2)$。对 $F=V_Y$ 或 $F={\bf1}_{A_Y}$，第二稿的条件耦合给出每个固定实数 $B>0$ 上的极限

$$
 \lim_{\delta\downarrow0}\frac{\mathbb E_\lambda[F{\bf1}_{\tau_B=\infty}]}{\delta}
   =2B\,\mathbb E_{Q^{\rm hit}_B}F.                            \tag{3}
$$

具体地，第二稿 §4 先固定超临界强度令条件时间窗趋于无穷，再沿强度递减序列耦合整个存活配置。配置递减，最大配置可和，有限窗最终稳定并确定交配置的临界条件律。对每个点，最大配置的紧比特空间中，表示该点且只用当前配置的闭集嵌套。因此各子和集之交就是交配置的子和集，两种 $F$ 均逐路径收敛且有上界 1。只用有限窗全变差收敛不足以推出这一步。乘回存活概率 $1-e^{-\theta B}$ 并用 $\theta/\delta\to2$ 得 (3)。

普通律下由缩放 $\mathbb E_\lambda V_Y=\mathbb P_\lambda(A_Y)$。先取 $F=V_Y$。在 (3) 中取 $B=an$ 并用 (2)，右边为 $2a\sum_{d<n}\mathbb E_{P_d}V_Y$。也可使用整数夹逼，因存活事件随障碍升高而增大，取充分大的 $n$，在普通律下用 $\lfloor an\rfloor,\lceil an\rceil$ 的存活事件夹住中间事件。先令 $\delta\downarrow0$，再令 $n\to\infty$，两端由第二稿定理 1.1 趋于 $C(Y)$。再用 $0\le V_Y\le1$ 及 Tonelli 得 (1) 的前两式。$v=0$ 处允许无穷，积分内将 $>$ 换成 $\ge$ 也无影响。小 $v$ 的渐近式不能单独确定整个积分。

## 三、直接控制尾差及直接命中项

以下直接估计还给出截断误差。固定 $\lambda>\lambda_c$，写 $r=e^{-a\theta},\ S=\sum_i x_i$。令 $R_n(F)=\mathbb E_\lambda[F{\bf1}_{\tau_{an}<\infty}]$，约定 $\tau_0=0$。按到达 $aj$ 且未到达 $a(j+1)$ 分层，$j\ge n$。到达 $aj$ 的概率为 $r^j$，首达时若已有 $k$ 个点则 $2^ke^{-\tau_{aj}}=2^{-j}$。后缀在自身单位中是新普通环境，该层要求它避开 $a$。前缀的每种选择给出一个平移，故 $V_Y\le T\le 2^{-j}S'$，其中 $S'$ 为新环境总长。第二稿的加一点公式取 $c=a$ 得

$$
 \mathbb E_\lambda[S{\bf1}_{\tau_a=\infty}]
 =\lambda\int_0^\infty e^{-s}\mathbb P_\lambda
       (\text{在 }s\text{ 加一点后避开 }a)\,ds
 \le\lambda(1-r^2).
$$

加一点最多把走步降低 $a$，修改后存活要求原走步避开 $2a$。强马尔可夫性与几何求和给出

$$
  R_n(V_Y)\le\lambda(1-r^2)\frac{(r/2)^n}{1-r/2}.
$$

除以 $\delta$ 后固定 $n$ 令 $\delta\downarrow0$，得上极限至多 $8\,2^{-n}$。这直接控制沿 $an$ 截断的误差。

对直接命中事件，在普通环境前插入长度 $-\ln t$ 的空时间段，$0<t\le1$。普通律下该段为空的概率为 $t^\lambda$，后续配置独立，所有后续长度乘 $t$。若原环境命中 $Y$ 且触及 $an$，插入后必命中 $tY$ 且仍触及 $an$，因为走步在后段整体升高 $-\ln t$。故

$$
 R_n(V_Y)=\int_0^1 R_n({\bf1}_{A_{tY}})\,dt
       \ge R_n({\bf1}_{A_Y})/(1+\lambda).
$$

对直接命中使用 (2)、(3) 得 (1) 的最后一式。具体截断满足

$$
\begin{aligned}
0&\le C(Y)-2a\sum_{d<n}\mathbb E_{P_d}V_Y\le8\,2^{-n},\\
0&\le C(Y)-2a\sum_{d<n}P_d(A_Y)\le8(1+1/a)\,2^{-n}.
\end{aligned}
$$

另由 $P_d$ 首达后的独立 $Q_1=P_0$ 后缀直接得到 $T_d\le 2^{-d}T'_0$，第一行上界可写成 $4a\mathbb E_{P_0}T\,2^{-n}$。$Q_1$ 每块平均点数至多 2，块内均匀，故 $\mathbb E_{P_0}T\le 2/a$。层数截断仍保留每层的无穷配置。

## 四、缩放与单层反例

若原目标上确界为 $b<1$，普通命中概率与归一到 1 后相同。保留原目标计算 (1) 也成立，证明中以 $V_Y\le T/b$ 代替 $V_Y\le T$，相应两条尾界可乘 $1/b$。

**单层归一化会失败。** 在 $P_0=Q_1$ 下令 $z_j=1+N_j-j$。目标 $2^{-j}$ 及其更小缩放只需第 $j$ 个整数切点后的配置，后缀律为 $Q_{z_j}$。由 (2) 及全线长度界，

$$
 \mathbb E_{P_0}V_{\{2^{-j}\}}
 \le 2\mathbb E_{P_0}T\,\mathbb E_{Q_1}(1/z_j)
 =2\mathbb E_{P_0}T\,\mathbb P_{\rm ord}
    \big(\min_{0\le i\le j}(1+N_i-i)>0\big)\longrightarrow0 .
$$

末式用 Doob 密度消去 $z_j$ 以及普通临界中心走步的振荡性。另一方面 $\mathbb E_{P_0}V_{\{1\}}>0$。事实上单目标 $C((1))>0$ 和全线长度估计给出 $\mathbb E_{P_0}T>0$。在 $T>0$ 的路径上，每个有限切点后的尾子和集均有正长度，否则有限平移之并也为零。取足够远的切点，尾总长小于 1 即得窗内正长度。因此两种尺度在第零层已经不同，不能把普通律的缩放等式直接移到每个条件层。
