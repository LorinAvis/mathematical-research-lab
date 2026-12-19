# 纯符号串中四次峰的下降间隔与峰形

**SC-S2 研究札记** · 三色堇（@LorinAvis，项目发起人） · [English](sign-peaks.md) · [构造证明](sign-construction.zh.md) · [贡献](../CONTRIBUTIONS.md)

长度为 $n$ 时检查不超过 $n^\theta$ 的正移位。若扫描线外有一个大峰，至少要续写多少个符号，才能在该移位首次纳入检查时让它足够小？先看有限不等式，再给出达到相同幂次的构造。首次下降固定比例、短窗结束和扫描首次到达是三个时刻。

## A1–A3　带显式峰高的两端点不等式

用归一圆周测度和普通系数，$B_h(F)=[z^h]|F|^4$。令 $P$ 是长 $n$ 的前缀，$Q=P+z^n U$ 是长 $n+k$ 的前缀，$U=\sum_{j<k}u_jz^j$。不要求实系数。取任意正整数 $L$，定义

$$
 A_F=B_0(F),\qquad
 M_F=B_0(F)+2\sum_{1\le j<L}|B_j(F)|,\qquad
 r=\lceil k/L\rceil .
$$

这里 $M_F$ 对正移位有系数 2。对每个整数 $h$，有

$$
 \boxed{|B_h(Q)-B_h(P)|
 \le \|U\|_2 r^{1/4}
 \big[A_Q^{1/2} M_Q^{1/4}+A_Q^{1/4}A_P^{1/4}(M_Q^{1/4}+M_P^{1/4})+A_P^{1/2}M_P^{1/4}\big].} \tag{A1}
$$

**证明。** 把 $U$ 的系数分成 $r$ 个相邻且不交的块 $U_j$，每块长至多 $L$。任一块 $V$ 满足

$$
 \int |F|^4|V|^2\le M_F\|V\|_2^2,
$$

因为 $|V|^2$ 只含绝对值小于 $L$ 的移位，各系数模至多 $\|V\|_2^2$。用 $|U|^2\le r\sum_j|U_j|^2$ 及 Parseval 得
$\int|F|^4|U|^2\le r M_F\|U\|_2^2$。
再用 Cauchy 得

$$
 \int|F|^2|U|^2\le (rM_F)^{1/2}\|U\|_2^2,\qquad
 \int|F|^3|U|\le A_F^{1/2}(rM_F)^{1/4}\|U\|_2.
$$

混合项 $\int|P|^2|Q||U|$ 用一次 Cauchy 得 $A_P^{1/2}(rM_Q)^{1/4}\|U\|_2$。为得到 (A1) 中所写的对称形式，改用

$$
 \int |P|^2|Q||U|
 \le\big(\int|P|^2|Q|^2\big)^{1/2}
     \big(\int|P|^2|U|^2\big)^{1/2}
 \le (A_P A_Q)^{1/4}(rM_P)^{1/4}\|U\|_2.
$$

交换 $P,Q$ 给另一项。用四次幂差分解和 $\big||Q|-|P|\big|\le |U|$ 即得。

**可直接使用的推论。** 若 $\|U\|_2^2\le k$（例如 $|u_j|\le1$），两端 $A_F\le A n^2,\ M_F\le C n^2$，某个峰变化至少 $\delta n^2$，则

$$
 \boxed{k^2\lceil k/L\rceil\ \ge
 \frac{\delta^4}{256 A^2 C}\, n^2.} \tag{A2}
$$

不需要事先假定 $k\ge L$。若 $L\sim n^\theta,\ 0<\theta<1/2$，且 $\delta>0,A,C$ 固定，则 (A2) 先迫使 $k/L\to\infty$，故

$$
 \boxed{\liminf \frac{k}{n^{(2+\theta)/3}}
 \ \ge\ \frac{(\delta/4)^{4/3}}{A^{2/3} C^{1/3}}.} \tag{A3}
$$

在下文的全前缀预算下，若 $k=o(n)$ 且两端零频均至多 $(A+o(1))n^2$，取 $L=\lfloor n^\theta\rfloor$，两端短移位总和均为 $o(n^2)$，可将分母简化为 $A$。这给出对固定峰高的一条显式必要界。并未证明 4 或 $\delta$ 的幂次最优。若考察从高度至少 $c n^2$ 到首次降至原高一半，取 $\delta=c/2$ 即可。

## R1　只需末端短移位预算

采用 A1 的记号，假设 $n,k,L\ge1$，$P$ 的频率在 $[0,n-1]$，$W=z^nU$ 的频率在 $[n,n+k-1]$，$Q=P+W$。设

$$
 X=|P|^2,\quad Y=|Q|^2,\quad R=|W|^2,\quad
 D=\int(Y-X)^2,\quad T=\int R^2,\quad J=\int YR.
$$

下文积分均为单位圆上的归一测度。$P\overline W$ 只有严格负频，故其平方积分为零，这里的平方不带绝对值。将 $Y-X=R+P\overline W+\overline P W$ 展开，得到

$$
 D=T+2\int XR+4\int R\Re(P\overline W)=2J-T
   =A_Q-\int(Y-R)^2 .
$$

这特别给出 $D\le A_Q-\|P\|_2^4$。A1 的分块只用在 $Q$，给 $J\le\sqrt{rM_Q}\|U\|_2^2$。任意整数移位上，令 $\Delta=|B_h(Q)-B_h(P)|$。由 Cauchy 和平方和恒等式，

$$
 \Delta^2\le D\int(Y+X)^2=D[2(A_P+A_Q)-D]. \tag{R1}
$$

若 $\|U\|_2^2\le k$，$A_P,A_Q\le An^2$，$M_Q\le Cn^2$，$\Delta\ge\delta n^2>0$，则 $\Delta^2\le8An^2 J$，故

$$
 \boxed{k^2\lceil k/L\rceil\ge \delta^4 n^2/(64 A^2 C).}
$$

全过程允许复系数和 $k<L$。没有用 $M_P$。若两段支撑交错，不能直接使用 $D=2J-T$。

**边界反例。** 令 $P=1+z^2,\ W=z$。支撑虽不交，却交错排列。此时 $D=9,\ 2J-T=5$。

## R2　固定降幅下的非线性下界

令 $0<\theta<1/2,\ L\sim n^\theta,\ \kappa=(2+\theta)/3$。允许上节的 $A,C,\delta$ 各带 $o(1)$ 扰动，极限为正。记 $a=A$。若系数全为模一且 $k=o(n)$，可改取 $a=A-1$，仍用原 $C$。有

$$
 0<\delta\le\sqrt3\,a,\qquad
 \boxed{\displaystyle
 \liminf\frac{k}{n^\kappa}\ \ge
 \frac{\left[a-\sqrt{a\left(\sqrt{4a^2-\delta^2}-a\right)}\right]^{2/3}}{C^{1/3}} .} \tag{R2}
$$

特别地在 $a=0$ 情形固定正降幅不可能。式中模一改进针对前后两段所有系数模一，包括纯符号串。

**证明。** 写 $u=D/n^2,\ j=J/n^2,\ v=T/n^2$。由 $D=2J-T\ge0$ 及 $J^2\le A_Q T$ 知 $u,j,v$ 有界。一般情形由 R1 和 $D\le A_Q$ 得

$$
 0\le u\le a+o(1),\quad
 \delta^2\le u(4a-u)+o(1),\quad j^2\le av+o(1). \tag{1}
$$

模一情形 $D\le A_Q-n^2$。令 $H=Y+X-(2n+k)$，则
$\int H^2=2(A_P+A_Q)-D-(2n+k)^2$。
每一固定移位至多增加 $k$ 个二次自相关配对，故
$\Delta\le(2n+k)k+\sqrt{D\int H^2}$。
又

$$
 |J-(n+k)k|\le\sqrt{(A_Q-(n+k)^2)(T-k^2)}.
$$

两式中 $O((n+k)k)=o(n^2)$。因此 (1) 对 $a=A-1$ 也成立。这里只在新陈述的模一情形做了中心化，短移位费用 $C$ 不变。

沿任意收敛子列取 $u,j,v$ 的极限。函数 $u(4a-u)$ 在 $[0,a]$ 单调增加，故 $\delta\le\sqrt3 a$ 且 $u\ge 2a-\sqrt{4a^2-\delta^2}$。由 $j^2\le av$、$v=2j-u$，得 $(j-a)^2\le a(a-u)$。于是

$$
 \liminf j\ge a-\sqrt{a(\sqrt{4a^2-\delta^2}-a)}.
$$

R1 的粗界已迫使 $k/L\to\infty$。用 $j\le(\sqrt C+o(1))k\sqrt{\lceil k/L\rceil}/n$ 即得 R2，含 $\delta=\sqrt3a$ 的边界。没有主张该边界能取到。

## B　固定构造与跨构造的下确界

固定 $0<\theta<1/2,\ b>0$ 以及非负、非零、上界为一的光滑紧支窗 $w\in C_c^\infty((0,1))$。使用[构造证明](sign-construction.zh.md)中 J1–J7 和经典 Weil 界，可取一条无限符号串 $a_j\in\{-1,1\}$。记 $P_N=\sum_{0\le j<N}a_jz^j,\ B_h(N)=B_h(P_N)$，包含重复下标。所有充分大的 $N$ 满足

$$
 B_0(N)\ll N^2,\qquad \max_{1\le h\le N^\theta}|B_h(N)|\le N^{3/2+o(1)} .
$$

沿无穷多阶段取素数 $d\equiv1\bmod4$，令 $X=\lceil d^{1/\theta}\rceil,\ k=\lfloor b X^\kappa\rfloor$，历史长 $s=X^{o(1)}$。在同一全局端点 $n=s+X-15k$，

$$
 \begin{aligned}
 |P_n(1)|&\asymp n^{(3-\theta)/4},\\
 B_h(n)&\gg n^2\qquad (0<h\le c_0 n,\ d\mid h),\\
 \sup_{d\nmid h}|B_h(n)|&\le n^{3/2+o(1)} .
 \end{aligned}
$$

这里 $c_0>0$ 充分小。于是 $d>n^\theta$，在 $m=X$ 首次扫描到 $d$，此时已满足扫描界。由 $X-1<d^{1/\theta}\le X$ 和中值定理，

$$
 \frac{m-n}{n^\kappa}\to15b,\qquad
 \frac{d-n^\theta}{n^{(4\theta-1)/3}}\to15\theta b .
$$

后一式比较实数距离，幂指数允许为负。这同时给出附勘误的 U1-R 匹配阶结论。先固定 $b$，再选小的固定振幅、大的固定块数，最后令 $X$ 增大。

在允许每条串自行选择正峰常数、部分和常数和预算常数的类别内，两个间隔系数的下确界均为零。**不能把这句话换成在某一条串上取 $b_i\to0$**，这会破坏统一正峰下界。由 (A3)，固定正峰和固定零频预算后，才有严格正的普适下界。建议先固定这些常数，再研究最佳常数。

## C1、C3 和 SC-D　指定移位的整段峰形

取上述固定构造并同时控制短窗各截点，令 $w_t=w1_{[0,t)}$，在实线上卷积，$f_t=w_t*w_t,\ \Phi(t)=\int f_t^2,\ F(t)=1-\Phi(t)/\Phi(1)$。C1 给出向 $F$ 的一致收敛，C3 给出 $O(X^{\kappa-1})$ 误差。指定移位的加强给出

$$
 \sup_{0\le t\le1}\left|\frac{B_d(n+\lfloor tk\rfloor)}{B_d(n)}-F(t)\right|
 \le X^{-1/2+o(1)},\qquad |B_d(n+k)|\le X^{3/2+o(1)} . \tag{SC-D}
$$

短窗结束早于 $m$。只满足扫描预算的任意串不在这条峰形断言的量词内。其他倍频仍需后续配对。

## 首次过线与水平区间

固定 $0<\rho<1$，令 $F(t)=1-\Phi(t)/\Phi(1)$，令 $F_i$ 表示式 (SC-D) 的实际比值。因为
$\|w_t-w_u\|_1\le \|w\|_\infty|t-u|$，$f_t$ 在无穷范数中随 $t$ 连续，且支撑统一有界，故 $\Phi$ 连续。若 $u<t$，由非负性 $f_u\le f_t$，且

$$
 \int(f_t-f_u)=\left(\int w_t\right)^2-\left(\int w_u\right)^2.
$$

所以一旦 $\int_u^t w>0$，有 $f_t>f_u$ 在正测度集合上成立，从而 $\Phi(t)>\Phi(u)$。中间水平的解集

$$
 I_\rho=\{t:\Phi(t)=(1-\rho)\Phi(1)\}=[a_\rho,b_\rho]\subset(0,1)
$$

是非空闭区间，允许退化成一点。

取从全局 $n_i$ 出发的最小非负整数 $j$，使 $B_{d_i}(n_i+j)\le\rho B_{d_i}(n_i)$，记作 $\tau_{\rho,i}$。充分大阶段有 $F_i(1)<\rho$，故必在 $k_i$ 步内过线。又 $F\ge0$，当一致误差小于 $\rho$ 时，$F_i\ge-\rho$ 在全区间成立。因此在这些阶段有符号与绝对值两种首次时间完全相同。

任取足够小的 $\varepsilon>0$，$F$ 在 $[0,a_\rho-\varepsilon]$ 上有统一严格下界大于 $\rho$，在 $b_\rho+\varepsilon$ 处严格小于 $\rho$。故所有充分大阶段在前一区间都未过线，至 $\lfloor k_i(b_\rho+\varepsilon)\rfloor$ 时已过线。无需实际曲线单调，令 $\varepsilon\downarrow0$ 得

$$
 a_\rho\le\liminf_i\tau_{\rho,i}/k_i
 \le\limsup_i\tau_{\rho,i}/k_i\le b_\rho . \tag{6}
$$

若解唯一，这就证明所述极限。若存在平台，仅凭一致收敛不能指定先到左端或右端。式 (SC-D) 一经固定，对每个这样的固定 $\rho$ 均适用，无需针对水平重选样本。

**可选速率。** 若支撑为 $[a_0,b_0]$ 且内部严格正，中间水平的解 $t_\rho$ 位于内部。对 $t$ 在内部有

$$
 \Phi'(t)=4w(t)\int f_t(t+x)w_t(x)\,dx>0.
$$

确实令 $g=w_{t+h}-w_t$，则 $f_{t+h}-f_t=2w_t*g+g*g$。由 $\|g\|_1\ll|h|$，有 $\|g*g\|_1\ll h^2$ 且 $\|f_{t+h}-f_t\|_2\ll|h|$。平方积分差的一次项为
$4\int_t^{t+h}w(y)\int f_t(y+x)w_t(x)\,dx\,dy$，余项为 $O(h^2)$。内层积分连续，且对 $a_0<x<t$ 有 $2a_0<t+x<2t$，此处 $f_t(t+x)>0$。这证明导数公式和正性。由根附近的线性裕量与式 (SC-D)，可进一步得
$\tau_{\rho,i}/k_i=t_\rho+O_{\rho,b,w,\theta,\lambda,J}(X_i^{-1/2+o(1)})$，网格宽 $1/k_i$ 可吸收。

## 盒窗的极限次序及反向检查

令 $w^{(j)}$ 为非负光滑窗，支撑紧含于 $(0,1)$，上界为一，在 $L^1$ 中趋向 $\mathbf1_{[0,1]}$。截断后的一范数误差仍至多为原误差，二范数误差的平方也如此。对任意这样的两个窗 $u,v$，

$$
 \sup_t\|u_t*u_t-v_t*v_t\|_\infty\le 2\|u-v\|_1,\qquad
 \sup_t|\Phi_u(t)-\Phi_v(t)|\ll\|u-v\|_1 .
$$

后一式由共同支撑 $[0,2]$ 及一致有界得到。盒窗的截断卷积在 $[0,t]$ 为 $x$，在 $[t,2t]$ 为 $2t-x$，故 $\Phi_{\rm box}(t)=2t^3/3$，归一化后的极限曲线为 $1-t^3$。

对每个固定 $j$，选择其自身的构造与实现，先令阶段 $i\to\infty$。再令 $j\to\infty$，因极限半高解 $r=2^{-1/3}$ 唯一，$\Phi_{w^{(j)}}(1)\to2/3$，所有半高解区间的两端都趋于 $r$。由式 (6)，始终有

$$
 \lim_{j\to\infty}\limsup_{i\to\infty}
 \left|\frac{\tau_{1/2,j,i}}{k_{j,i}}-2^{-1/3}\right|=0. \tag{7}
$$

若要写成普通的 $\lim_j\lim_i$，可直接选取

$$
 w^{(j)}(x)=\psi(jx-1)\psi(j(1-x)-1),\qquad j\ge5,
$$

其中 $\psi$ 为光滑上升截断，在 $(-\infty,0]$ 为零，在 $[1,\infty)$ 为一，在 $(0,1)$ 严格介于两者之间。每个窗都在单个支撑区间内部严格正，故每个内层极限都存在，外层极限为 $2^{-1/3}$。这一推导不需要任何窗族统一的 J5 或 J6 常数，也不直接对盒窗运行 J2。

**为什么任意逼近列还要检查内层唯一性。** 以下例子只反驳“逼近盒窗自动给每个半高水平唯一解”。它没有断言实际符号样本必然不收敛。

取 $\epsilon\downarrow0,\ R=1-\epsilon,\ \delta=\epsilon^2$。令 $v_\epsilon$ 是取值在 $[0,1]$ 的光滑窗，支撑在 $[\delta,R]$，在 $[2\delta,R-\delta]$ 等于一。取光滑 $0\le\chi\le1$，在 $[-1,1]$ 等于零，在 $[-2,2]$ 外等于一。用参数 $y$ 在窗内开一个小空隙，置

$$
 u_{\epsilon,y}(x)=v_\epsilon(x)\chi((x-y)/\delta).
$$

与 $\mathbf1_{[0,R]}$ 的一范数差统一为 $O(\delta)$。故对 $y$ 在 $rR$ 附近，

$$
 H(y)=\Phi_{u_{\epsilon,y}}(y)-\tfrac12\Phi_{u_{\epsilon,y}}(1)
 =\tfrac23 y^3-\tfrac13 R^3+O(\delta).
$$

$H$ 连续，在 $rR\pm\epsilon^{3/2}$ 处异号，因为主项改变量的阶为 $\epsilon^{3/2}\gg\delta$。取两点间的根 $y_\epsilon$。窗在 $[y_\epsilon-\delta,y_\epsilon+\delta]$ 恒为零，该整个区间恰为半高水平的一部分。尽管如此，这些窗在 $(0,1)$ 上逐点趋于一。即使 $x=r$，也有 $|r-y_\epsilon|\sim r\epsilon\gg\delta$。因此只假定普通逐点或 $L^1$ 逼近时，不能省去式 (6) 的区间分析。

上式以短段长度 $k$ 为分母。若以扫描间隔 $m-n$ 为分母，盒窗双重极限给 $2^{-1/3}/15$。没有据此确定普适最优常数。

[有限端点检查](../verification/sign_peaks.py) · [列和与相位检查](../verification/sign_grid.py) · [局部 Lean](../lean/ProfileBound.lean) · [范围](../REVIEW.md)
