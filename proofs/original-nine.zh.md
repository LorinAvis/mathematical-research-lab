# 最初九项数学候选成果的独立审查

**范围与结论。** 此报告保留第 001–046 阶段基线及第 047 阶段增量首次审查的口径。审查对象是成果目录标出的九项命题，涵盖算术除数窗、条件能量、随机能谱和泊松子和的临界覆盖。我们重建了原命题在各自量词下的纸笔证明。单行算术转移、在普通临界环境中照用避障结论、用弱收敛传递局部维数、把共享未来的奖励当作独立变量，均有具体障碍。各项完整陈述的全球首证仍为**未确认**。这次独立复核使用了 OpenAI Codex；它与原项目内审分开，也没有期刊同行评审身份。[English summary](original-nine.md)

在最初九项中，固定有限多靶的临界右导数和同环境平方能量尾常数最适合先整理成文。四项临界覆盖结果可合为一篇，由局部覆盖的全聚点集走到单尺度频率与路径计数。本文所称“首轮”指这一历史审查。下文标明哪些结果在本次公开版已经有可读论文。[多靶论文](../papers/multitarget-hitting/paper.pdf) · [能量论文](../papers/energy-tail/paper.pdf)

## 史料、直接依赖与独立回执

首轮核查的外包为 218,964,720 字节，共 3,384 个成员。外包的 SHA-256 为 **2f4315a4bfd4d5030827285f3a0bc8298a2ccb6049e38053baa61759cefd456b**。基线、047 增量及追加编注的三份清单分别复算 3,301、65、5 个文件。第 047 阶段增列八个节点，原目录中的原创候选仍为九项。原项目内审和文件指纹用来确认材料的身份；数学判断依据以下证明复核和一手文献的定理。

本次公开整理重新比较了每份证明在首次历史 ZIP、第 46 阶段历史 ZIP、基线证据目录中的原始字节，并重新计算全部首次 ZIP 和九份证明的 SHA-256。下表列出证明定位及直接依赖。专题行号按基线原稿从一开始计数。完整相对路径、原包与成员的 64 位十六进制摘要见机器可读索引。[九项原件索引](../data/original-nine.json)

| 候选 | 历史证明与专题行 | 登记的直接依赖 | 证明 SHA-256 前 12 位 |
|---|---|---|---|
| S24-EDGE-CURVE-EQ | stage24/profile.md；probability-hitting.md 第 906 行 | S24-EDGE-CURVE、S24-EDGE-CRITICAL、S24-EULER | 5e1756a02fe5 |
| S26-TAIL | stage26/tail.md；probability-energy.md 第 114 行 | S26-LOW、S26-MOMENT | 3772bd4a1340 |
| S35-DIMENSION | stage35/dimension.md；probability-spectrum.md 第 699 行 | S35-REVERSE、S34-SHAPE、S34-SUPPORT、S34-DIMENSION、S34-DIM-LAW | e5efd8b93a02 |
| S35-HIT-CRITICAL | stage35/hit-critical.md；probability.md 第 34 行 | S35-RESPONSE、S34-DRIFT | cbb411dea4d6 |
| S36-COEFFICIENT | stage36/coefficient.md；probability.md 第 175 行 | S36-ORDER、S35-HIT-CRITICAL、S35-HIT-MULTIPLE | 9bf13ab2daac |
| S41-CLUSTER | stage41/cluster.md；probability.md 第 1138 行 | S41-ENDPOINT、S41-GAPS-ZOOM | 83a974740922 |
| S41-ENDPOINT | stage41/endpoint.md；probability.md 第 1065 行 | S41-GAPS-ZOOM、S40-BARRIER | 509a9ca8b335 |
| S41-FREQUENCY | stage41/frequency.md；probability.md 第 1102 行 | S41-ENDPOINT、S41-GAPS-ZOOM | f816290a7a09 |
| S42-RENEWAL | stage42/renewal.md；probability.md 第 1179 行 | S41-ENDPOINT、S41-FREQUENCY、S41-NEXT | 89d136f357f4 |

### 如何复验三处原文

下列只读函数以原始外包和本库的九项 JSON 索引为输入。它逐项核对早期历史 ZIP、该 ZIP 中的原始证明、同一证明在第 46 阶段的副本和基线证据文件。校验使用解压后的成员原始字节。早期历史 ZIP 的摘要则针对完整 ZIP 字节计算。

~~~python
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
from zipfile import ZipFile

def verify_nine(collection, index):
    rows = json.loads(Path(index).read_text(encoding="utf8"))
    base = "research_archive/baselines/001-046/"
    with ZipFile(collection) as outer:
        late_bytes = outer.read(base + "originals/formal_lab-第四十六阶段.zip")
        with ZipFile(BytesIO(late_bytes)) as late:
            for row in rows:
                original = outer.read("research_archive/" + row["first_archive"])
                assert sha256(original).hexdigest() == row["first_archive_sha256"]
                member = row["historical_member"]
                with ZipFile(BytesIO(original)) as first:
                    proof = first.read(member)
                assert proof == late.read(member) == outer.read(base + "evidence/" + member)
                assert sha256(proof).hexdigest() == row["source_sha256"]
    return [row["id"] for row in rows]
~~~

首轮独立回执记录的三份清单本身分别具有以下 SHA-256。它们有各自的核查对象，独立于任一数学结论的判断。

| 清单 | 文件数 | 清单文件 SHA-256 |
|---|---:|---|
| 基线 001–046 | 3,301 | 8ae0d0c71a45b592eeaa9dd3b521cabc4ee0599f8c65d25520456975b68b910b |
| 增量 047 | 65 | ad7486cd304940b50f7fd3774cc9b132f03ae5a43085133faeb2bc32337a9957 |
| 基线追加编注 | 5 | 50fd2b2c8c14ee499fc20ead45b47496cbe4da298e6d4032fb2030d9f0403b34 |

## 原证明的数学审查

### S24-EDGE-CURVE-EQ　三种算术权的除数窄窗

**命题。** 取整数 $u\to\infty,\ r/\sqrt u\to c>0$，固定外窗参数 $\xi$ 及 $a>0,w\in\mathbb R$。写 $L=\log u,\ M=\log L,\ \ell=\log M,\ \Delta=M^{-2\log2}e^{-w\sqrt\ell}$。在原商壳上以 $\sqrt{w_{\lfloor u^2/k\rfloor}}\,|f_u(k)|\,1_{\{g(k)\le A\}}$ 归一化抽样，其中 $f_u$ 是两份截断 Möbius 函数的狄利克雷卷积。真权全样本，以及按算术符号分别归一化的两组，都满足

$$
 P_u(\exists d\mid k:\ L^a\le d\le L^{a+\Delta})
 \ \longrightarrow\ p_*\,\overline\Phi\bigl(w/(\sqrt2\log2)\bigr).
$$

这里 $p_*=P_2(1\in K)$ 是强度 $2\,dx/x$ 的泊松点列能凑出 1 的概率。

**证明复核。** 在 $p\le L^D$、固定 $D>a$ 的小素数模型，重数独立且服从 ${\rm Bin}(2,1/(p+1))$。低于临界点数的一侧用 $2^{-N}$ 倾斜，整除概率至多 $1/d$，对全窗求和为 $o(1)$。另一侧把可达集与中心化小点计数联合取极限。对匹配下界，先以连续最大点独立缩放，再在高计数事件上证明平滑有限子和密度向无限密度的 $L^2$ 依概率收敛。粗频带的幂为 $1-1.7\log2<0$，细频带误差为 $O(2^{-h_M}/\Delta)=o(1)$。向整数转回时保留了窗内余量，素数格总位移为 $o(\Delta)$。

**算术瓶颈与反例。** 转移要求对整份小素数向量的移动标记有总变差控制。审查追到了 S19 的非零谐波与 S22 的长和、尖截、外窗误差。被抽取的大素数在标记范围以外，两个奇偶类归一分母都有正极限比例。这个结论针对整个商壳。即便固定 $D=3$，若只抽取单一活动商行，可选一个原行必不命中的素数标记，独立模型的命中概率却趋于 $5/9$。若取 $a=0$，除数 1 总命中，也会推翻延拓的公式。

**文献与发表。** Hall 定理 7.9 已有相同标准差的正态过渡，研究量是普通整数计数除以 $x\log(z/y)$。此处直接归一化的真权概率多出 $p_*$，并取正态上尾。建议以有限子和的临界分辨率和算术权转移为论文主线，附统一标记的完整引理。外部首证未确认。原 Lean 的 GroupedEnergy 处理有限组的方差分解。[Hall 原章](https://doi.org/10.1017/CBO9780511566011.011) · [Ford 定理 H](https://arxiv.org/pdf/math/0401223#page=4) · [de la Bretèche–Tenenbaum 定理 1.1–1.2](https://tenenb.perso.math.cnrs.fr/PPP/loc-cond.pdf)

**壳与轻截的具体定义。** 设 $a_0=\log2-1/2,\ Y=L^{a_0}e^{\xi\sqrt M},\ X=uY,\ H=Y^2,\ A=HL e^{-M^{1/3}}$。行号 $u/(2Y)\le m<u/Y$ 对应 $I_m=(u^2/(m+1),u^2/m]\cap\mathbb N$。活动行落在 $[(r-1)d,(r+1)d)$ 内，$d$ 为正整数。以 $rd$ 为界，右半部绝对行权为 1，左半部为 $(r-1)/(r+1)$。整数权取截断卷积 $|(\mu1_{[1,u]})*(\mu1_{[1,u]})|$，轻截仍用完整 $g=\mu^2*\mu^2$。算术符号以恰一次整除 $k$ 的素数个数的奇偶决定。归一化用全部活动行，分奇偶时各用自己的分母。固定 $D$ 时，标记可随输入移动，但每次只能访问 $p\le L^D$ 的重数。零谐波删去 2、3 的首系数应乘回相应 Euler 因子，在 $z=1$ 漏乘会令总质量相差 4 倍。非零谐波抽取的素数大于标记截止，因此移动标记仍落在伙伴变量上。若把截止放大到 $L^{D(u)}=3X$，独立模型会以正概率取到两个均大于 $\sqrt{3X}$ 的素数，其乘积已超出真样本可取范围。

### S26-TAIL　显式能量尾常数

**命题。** 在 $(0,1]$ 取强度 $2\,dx/x$ 的泊松点列，条件于点列，独立公平选择每个点。设子和密度为 $f_\Pi$，$H=\int_{\mathbb R} f_\Pi^2$。按环境取概率，欧拉常数记为 $\gamma$。审查所得为

$$
 tP(H>t)\longrightarrow k_0=\frac{e^{-\gamma}}{\pi(1-\log2)}.
$$

另外两条结论 $E\min(H,T)\sim k_0\log T$ 及 $(1-s)EH^s\to k_0\ (s\uparrow1)$ 均由尾积分推出。模型取弧度 Fourier 约定，$k_0\approx0.582422885$。若把取点区间改为 $(0,b]$，能量也随尺度改变，尾常数变为 $k_0/b$。

**递推及确定移位。** 最大点 $R$ 的密度为 $2r\ (0<r<1)$。令 $A=(2R)^{-1}$，按 $R$ 缩放余点后得到独立于 $A$ 的密度 $f'$。直接变元得 $H=A(H'+C')$，其中 $H'=\|f'\|_2^2,\ C'=\int f'(x)f'(x-1)\,dx$。$H'$ 与 $C'$ 读取同一尾列，可以相关。两份公平和之差的无条件密度 $d$ 满足 $EC'=d(1)$。最大尺度积分使平均自相关在正轴连续，这一步允许在指定点 1 取值。

**另一条常数校验。** 差的特征函数为 $\phi(s)=\exp\int_0^s(\cos v-1)\,dv/v$（$s>0$）。于是 $(s\phi(s))'=\phi(s)\cos s$，且 $s\phi(s)\to e^{-\gamma}$。在 1 用 Fejér 反演并分部积分，得到 $\pi d(1)=\lim_{T\to\infty}T^{-1}\int_0^T s\phi(s)\,ds=e^{-\gamma}$。独立复算与原稿的 Dickman 密度卷积一致。

**更新定理的条件。** $EA=1,\ E[A\log A]=1-\log2>0$，$\log A$ 非格点。迭代非负递推，余项为前缀乘积乘同分布的有限能量。由 $E\log A<0$ 和紧性余项依概率消失，其逐路径单调性给出级数表示。$0<s<1$ 时 $EA^s<1$，故所需分数矩有限。用同一耦合对两门槛之间的区间长度积分，尾差积分正好等于 $E[AC']=d(1)$，避免了两个无穷均值相减。将它除以 $E[A\log A]$ 即得首项。

**文献与发表。** PSS 给出了几乎处处 $L^2$ 密度。非格点隐式更新及尾常数的分子、分母形式也已有一般定理。可发表内容集中在这个能量递推及精确移位值。两个尾矩推论宜作推论。建议优先短篇。该常数的外部首证未确认。原 Gram 源码处理有限二次型。后文列出独立 Lean 证明的覆盖范围。[PSS 命题 1.2](https://arxiv.org/pdf/math/0502200#page=3) · [Goldie](https://doi.org/10.1214/aoap/1177005985) · [Jelenković–Olvera-Cravioto 定理 4.1](https://arxiv.org/pdf/0905.1738#page=12)

**公开版进度。** 首轮只认证尾首项和两个积分推论。公开论文另核对了记录高度更新核及有限门槛误差，给对所有 $t\ge1$ 的 $18(1+\log t)/t^2$ 界。[英文论文](../papers/energy-tail/paper.pdf) · [常数与复验](../papers/energy-tail/credits.md)

### S35-DIMENSION　大能量极限谱的精确维数

**命题。** 沿用强度二模型，将 $|\widehat f_\Pi(w)|^2\,dw/(2\pi H)$ 按 $\log|w|$ 推前，并减去该样本的中位数。在 $H>t,\ t\to\infty$ 下得到随机极限谱 $\eta$。对几乎每份 $\eta$，在 $\eta$-几乎每个 $z$，

$$
 \lim_{r\downarrow0}\frac{\log\eta([z-r,z+r])}{\log r}=\log2 .
$$

正质量集与满质量集的 Hausdorff 维数下确界均为 $\log2$。拓扑支撑是整条实轴，其维数为 1。

**参考乘积。** 强度 $dy/y$ 的实频率给裸乘积 $\prod(1+\cos(wy))$。除去确定性均值后，对离零紧环带的连续测试为非负鞅。设 $m(q)=\langle(1+\cos \theta)^q\rangle$。长 $e^{-n}$ 的格 $I$ 上，极限质量满足 $ER(I)^q\ll\exp[(-q+m(q)-1)n]$，$0<q\le2$。粗频率用周期平均与 Lipschitz 估计。细频率的双点核由 $1+(e^{-n}/|w-z|)^{1/2}$ 控制，可积。这里没有引入独立均匀相位。

**典型点与换律。** Gamma 积分给 $m'(1)=1-\log2$。对超过和低于预期质量的球分别取 $q=1+s,1-s$，异常质量期望均对 $n$ 可和。再用 Borel–Cantelli 得典型点维数。逆读首越块的整路径律被普通泊松律的常数倍支配。续接 Fourier 因子只在可数集取零，在其余点附近可比较。零频原子由上游低频矩排除。在离零环带取对数坐标、镜像、归一、平移，均保留典型点维数。

**关键边界。** 对固定 $t$，每份原样本的能谱有密度，典型点维数是 1。单凭弱收敛无法把维数传给极限。实际论证在每个固定续接门槛 $h$ 上先识别乘积形状，再让形状的**分布以全变差收敛**。设首越事件为 $D_{t,h}\subseteq\{H>t\}$，有 $P(D_{t,h})=(h/t)P(H>h)$。嵌套事件的条件律全变差距离为 $1-P(D_{t,h})/P(H>t)$。先令 $t\to\infty$，再令 $h\to\infty$，仅凭 S26 的尾首项就使此距离趋零。

**文献与发表。** PSS 命题 1.2(c) 已给普通强度一子和支撑的同一数值。Peyrière §4.3 还研究了实轴频率，但相邻比至少为 3。泊松对数间隔几乎必然无限多次破坏这一假设。随机相位乘积的矩谱斜率亦有直接先例。建议连同逆向构造和续接识别单篇发表。外部首证未确认。原 RootKernel 仅处理有限换根。[Peyrière §4.3](https://www.numdam.org/item/10.5802/aif.557.pdf#page=40) · [Barral 等，推论 2](https://www.math.univ-paris13.fr/~barral/BCM.pdf#page=30) · [Fan–Meyer 定理 6.3](https://arxiv.org/pdf/2104.02524#page=31)

### S35-HIT-CRITICAL　单靶命中概率的线性阶

**命题。** 对普通强度 $\lambda\,dx/x$ 的点列，$K$ 为其所有可和子集的和，$p(\lambda)=P_\lambda(1\in K)$。写 $a=\log2,\ \lambda_c=1/a$。临界及以下 $p=0$，从右接近临界点时，存在固定 $c,C,\delta_0>0$，使

$$
 c\delta\le p(\lambda_c+\delta)\le C\delta,\qquad 0<\delta<\delta_0 .
$$

由此双侧不可微。单靠这两个不等式，右差商仍可能振荡。右导数存在性在下一项核验。

**上界。** 写 $W_t=t-aN_t$。在超临界律下它的漂移为负。正根 $\theta+\lambda(e^{-a\theta}-1)=0$ 满足 $\theta/\delta\to2$。指数鞅加上连续上穿给 $P(\tau_b<\infty)=e^{-\theta b}$。固定 $0<z\le1$ 的命中率由缩放等于 $p$，故 $p=E|K\cap[0,1]|$。首越 $b$ 时，前缀分支数乘共同尾列的物理总长至多 $e^{-b}S'$。按上确界所在的单位层分解，Mecke 添点公式给 $E[S'1_{\{\sup W'<1\}}]\le\lambda(1-e^{-\theta(1+a)})$。几何求和即为 $O(\theta)$。

**下界。** 只在整数时刻施加高度 2 的障碍，生存事件 $E$ 有 $P(E)\gg\theta$。对 $e^{W_n/2}$ 的停止补偿鞅求和，可得 $\sum E[e^{W_n}1_E]\ll\theta$。给定每块点数后，点的位置仍有密度。两个不同前缀至少差一枚点，对此位置积分便能以常数控制能量递推中的非对角项。因此 $E[H1_E]+E[S1_E]\ll\theta$。以概率 $\gg\theta$ 同时有 $H,S\le D$，$D$ 与 $\delta$ 无关。Cauchy 不等式给 $|K|\ge 1/D$，再用各个 $z\in[0,D]$ 的命中率至多 $p$，即得匹配下界。

**已知部分。** Arratia §22 已定义同一函数及记载阈值。PSS 给超临界的条件 $L^2$ 密度及临界以下、含临界的零长度。它们没有给临界右侧的线性速率。法国条件除数文献在固定 $\beta>1/\log2$ 下给出的下界允许随 $\beta$ 变小，尚不足以传出此强度渐近。取一个固定左侧强度代入会给 $p=0$，故两侧展开必须分开写。[Arratia §22](https://arxiv.org/pdf/1611.05572#page=17) · [PSS 命题 1.2](https://arxiv.org/pdf/math/0502200#page=3) · [条件除数定理 1.1–1.2](https://tenenb.perso.math.cnrs.fr/PPP/loc-cond.pdf)

**价值与形式化。** 属定性相变的定量加强，其受限能量估计还保障下一项系数严格为正。建议合并发表。原档案的有限换根定理没有给出上述线性界，外部首证未确认。

**靶的表示。** 若把允许无限选位改为仅可有限选位，每个固定有限非空下标集的和都有连续分布。可数并仍以概率一避开指定正靶，此时线性下界失效。

### S36-COEFFICIENT　固定有限靶的临界右导数

**命题。** 固定 $m\ge1,\ 0<y_i\le1$，共同缩放至 $\max_i y_i=1$。每个靶分别存在表示，允许共用同一枚点。令 $V_{\bf y}(K)=\int_0^1\prod_i 1_{\{ty_i\in K\}}dt$，其均值正是联合命中概率 $p_{\bf y}$。对 $\delta=\lambda-\lambda_c\downarrow0$，

$$
 p_{\bf y}(\lambda)=C({\bf y})\delta+o_{\bf y}(\delta),\qquad
 C({\bf y})=2\lim_{B\in\mathbb N,\ B\to\infty}B E_{Q_{0,B}}V_{\bf y}(K)>0 .
$$

对整数 $B\ge1$，右侧截断低估系数，误差至多 $2\lambda_c(1+\log2)e^{-B}/(1-e^{-1})$。$Q_{0,B}$ 是临界游走在高度 $B$ 被杀死后的 Doob 变换。误差只控制障碍高度截断。截断后的期望仍读取无限子和集。

**难点与独立校验。** 固定 $B$，永久生存概率为 $1-e^{-\theta B}$。在每个有限观察窗，临界似然为 $1_{\{\tau_B>T\}}(B-W_T)/B$。由归一化和逐点收敛可用 Scheffé 引理识别有限窗极限。只靠此步无法交换无限子和与命中指标。合格块计数的卷积对数凹，给定总数从 $n$ 到 $n+1$ 时，分位数耦合可以恰添一枚点并保留各位置。再取整路径极限、拼接相邻强度，得到同一可和点列中的递降配置。

对每个目标 $z$，可行编码是 $\{0,1\}^{\mathbb N}$ 内的闭集。逐层有表示时，紧性给同一个属于交集的表示。于是 $K(\cap A_n)=\cap K(A_n)$，先对靶窗、再对环境取有界收敛。余下最高层的贡献由S35-HIT-CRITICAL 的覆盖和 Mecke 界作几何求和。小尾以概率 $\gg\delta$ 有正的可达长度。将独立大点分色，为每个靶各补一枚，即得严格正性。

**反例与文献。** 若 $y_1=y_2=1$，联合概率恰为 $p(\lambda)$。错误的独立乘积 $p(\lambda)^2$ 会给零系数。另一例是前 $n$ 个 $2^{-i}$ 的有限子和集长度均为零，Hausdorff 极限却是 $[0,1]$。Green–Sawhney 的临界坐标相同，其命题 1.3 按有限窗表示次数加权。没有给随强度变化的联合命中右导数。[Green–Sawhney §1.2](https://arxiv.org/html/2604.28116v1#S1.SS2) · [Arratia §22](https://arxiv.org/pdf/1611.05572#page=17)

**发表与形式化。** 建议作首选合稿的主定理，明确 $m,\mathbf y$ 固定、余项可依赖靶向量，加入上述紧性和有限窗到全程的论证。原 RootPMF 涉及有限分布。本次已用 Lean 检验实际无限子和及多靶窗测度的递降极限。整条临界导数定理的机器证明及外部首证仍未确认。

**公开版进度。** 已将临界有限窗似然、从有限窗到全程的紧性、单点插入耦合、可行表示的紧交和多靶正性写入同一篇自足论文。[英文论文](../papers/multitarget-hitting/paper.pdf) · [可复验的形式化范围](../papers/multitarget-hitting/credits.md)

### S41-ENDPOINT　同一条点列的端点振荡

**模型与命题。** 写 $a=\log2,\ B=ba,\ b>0$ 固定。普通点强度为 $dx/(ax)$，在对数时间 $W_t=t-aN_t$ 首达 $B$ 时杀死，用 $h(w)=B-w$ 作 Doob 变换。普通临界游走永久避障的概率为零，这里须用变换后的律。在预定半径 $r_j=e^{-B}2^{-j}$ 上，设 $D_j=|K\cap[0,r_j]|/r_j$。几乎必然

$$
 \liminf_j D_j=0,\qquad \limsup_j D_j=1,\qquad
 J^{-1}\sum_{j<J}D_j\longrightarrow0 .
$$

**重启与几何。** 在整数网点的间距 $y\ge1$ 上，普通块增量为 ${\rm Pois}(1)-1$。变换律 $Q_y$ 下，从 $y$ 首达 $g\le y$ 的概率为 $g/y$，从 $g$ 此后不跌破 $g$ 的概率为 $1/g$。故未来最低值均匀分布于 $1,\ldots,y$。给定最低值，在真正的首达时拼接独立 $Q_1$ 尾。由条件鞅收敛，每个预先给定的正概率尾事件几乎必然重现无穷多次。

$Q_1$ 下确有正长度的子和尾。独立补证按两份公平选择首次出现分歧的块求和。若 $L_j$ 为前 $j$ 块点数，则碰撞宽度 $\epsilon$ 的概率至多 $(4\epsilon/a)\sum_j E_{Q_1}2^{j-L_j}$。以 $r^{Y_j}\ (1/2<r<1)$ 在普通游走首达零前求和，得该级数有限。平滑和 $L^2$ 弱紧性给出子和密度。由此可以不用前期文稿的数值证书。

给定这样一个正面积尾，前若干块各放足够多的点，使落入尾集平移的单点覆盖绝大部分 $[0,1]$，其余失去的长度可任意小。结合重现得到上极限。对任意 $b>0$，首网点间距为 $1+{\rm Pois}(b)$。最低值分解给 $E_{Q_y}D\ll1/y$，生存估计给 $E(1/Y_j)\ll_b j^{-1/2}$。于 $J=2^n$ 用 Markov 和 Borel–Cantelli 即得全序列平均趋零及下极限。

**适用边界与归属。** 原上游的缩放稿列举 $b=1,3/2,2$。若成稿声明所有固定 $b>0$，须加入上述初段论证。换回普通临界点列，则 $|K|=0$ 几乎必然，各 $D_j$ 全为零。最低值律、首达后的重启已有期刊定理。可发表的增量是实际子和覆盖能在同一预定序列反复接近满窗。宜与后三项合写。原 Lean 的有限计数界未覆盖端点振荡，外部首证未确认。[Bryn-Jones–Doney 命题 3](https://eprints.maths.manchester.ac.uk/207/1/psrr14-2005.pdf) · [PSS 命题 1.2(c)](https://arxiv.org/pdf/math/0502200#page=3)

### S41-CLUSTER　预定二进半径上的全部聚点

**命题。** 在 S41-ENDPOINT 的同一临界避障环境中，$Q_1$ 下单位窗覆盖率的分布在 $[0,1]$ 上有全支撑。对每个固定 $B>0$，几乎必然

$$
 \{\text{序列 }D_j\text{ 的所有聚点}\}=[0,1] .
$$

各次访问使用预先选定的半径。离零的区间虽被访问无穷多次，访问次数占全部尺度的比例仍趋零。

**为何能填满中间值。** 先构造一种尾集 $A$，让 $|A|$ 很小而 $|A\cap[0,1]|$ 有确定正下界。要求前 $2h$ 块各有一枚点，令相邻成对的点从两侧逼近共同边界。理想重合时每对只有三种前缀和，总面积至多 $(3/4)^h$ 乘尾跨度。空前缀始终保留一个缩小的正面积尾。有限并的平移在 $L^1$ 中连续，所以合法点位置以正概率同时实现这两个约束。

固定同一个尾、同一组块点数，先把各块点都靠近二进格边界。此时能影响单位窗的不同平移数有限，覆盖率可低于任意预先指定的 $t\in(0,1)$。再移动这些点，用上一项的随机平移填充，亦有合法位置给覆盖率大于 $t$。带标号的块内点位置空间连通，面积对位置连续。任意含 $t$ 的小开区间遂有正概率。由可数拓扑基的重现，即得所有聚点。

**反例压力。** 单有下极限 0 和上极限 1 不够。确定性地把各二进环带依次设全满或全空，连续同色段长度依次为 $1,2,3,\ldots$。网点密度是这些位元组成的二进小数，极限字串至多换色一次。由此可有两个端点并缺失 $1/3$。原稿的同尾连续插值正好弥补了这一步。

**量词及价值。** 对固定非空相对开区间 $I\subset[s,1]$、$s>0$，从间距 $y$ 出发，**当前单位窗**落入 $I$ 的概率为 $\Theta_I(1/y)$。以后某个网点到访的概率是 1。全支撑允许分布含原子。最接近的前人定理给游走重启或普通泊松子和支撑的性质，本次未找到同一避障序列的全聚点定理，优先权未确认。适合作为临界覆盖合稿的几何主定理。原档案未登记相应 Lean 声明。[最低值重启，命题 3](https://eprints.maths.manchester.ac.uk/207/1/psrr14-2005.pdf) · [普通子和支撑，命题 1.2](https://arxiv.org/pdf/math/0502200#page=3)

### S41-FREQUENCY　单个尺度越过阈值的概率

**命题。** 固定 $b>0,\ 0<v<1$，记 $N_J(v)=\sum_{0\le j<J}1_{\{D_j>v\}}$。令普通整数块游走首降 $d$ 级，再按正确比例接上一份独立 $Q_1$ 尾。拼接后的**全部子和集**在单位窗内所占的长度为 $V_d$。同一常数 $H_v=\sum_{d\ge0}P(V_d>v)$ 满足

$$
 P(D_j>v)\sim \sqrt{2/\pi}\,H_v j^{-1/2},\qquad
 E N_J(v)\sim2\sqrt{2/\pi}\,H_v\sqrt J .
$$

若将指标改为长度，可把系数相应换成 $\sum_d EV_d$。对每个固定 $\epsilon>0$，$N_J(v)=O_\omega(\sqrt J(1+\log J)^{1+\epsilon})$。

**系数识别。** 从间距 $y$ 起按未来最低值分解，精确得到 $yQ_y(D>v)=\sum_{0\le d<y}P(V_d>v)$。若首降历时 $l$ 块，则前缀至多有 $2^{l-d}$ 个分支，每支只保留原尺度的 $2^{-l}$ 份共同尾。于是 $V_d\le 2^{-d}S'$，$S'$ 为可积的尾点总长。几何上界使系列收敛，端点稿的近满窗构造给第零项严格为正。整个论证保留严格阈值，在 $D$ 的原子处也不必换取连续点。

**平方根系数。** 普通游走从 $n$ 个祖先开始，其首达零时刻 $\tau_n$ 为 Poisson(1) 分枝过程总后代。Otter–Dwass 公式给 $P(\tau_n=l)=(n/l)P({\rm Pois}(l)=l-n)$。Stirling 及泊松最大点质量给逐个 $n$ 的首项和一致上界 $Cn/\sqrt j$。在普通初段 $n\sim{\rm Pois}(b)$ 上混合、除以 $b$，即得 $E(1/Y_j)\sim\sqrt{2/(\pi j)}$。剔除固定的小终距时，随后 $h$ 个空块足以杀死小于等于 $h$ 的间距，因此这一部分的加权质量为 $o(j^{-1/2})$。逐尺度求和便得计数期望。

**反例与发表。** 在 $v=0$，每个 $V_d$ 都因空前缀而保留正长度的尾，级数发散。在 $v=1$，严格超阈事件为空。两端都不能代入。平方根指数和游走首达的常数已有来源，实际模型的 $H_v$ 识别仍有独立价值。完整优先权未确认。宜接在几何主定理之后，并与 S42-RENEWAL 共用一套常数。原 Lean 有限峰数不等式不包含此随机渐近。[Dwass 总后代公式](https://doi.org/10.2307/3212112) · [Green–Sawhney 临界泊松坐标](https://arxiv.org/html/2604.28116v1#S1.SS2)

### S42-RENEWAL　路径计数的半正态极限

**命题。** 固定 $b>0,\ 0<v<1$，沿同一条带位置标记的点列，有

$$
 \frac{\log(1+N_J(v))}{\log J}\to\tfrac12\quad\text{几乎必然},
 \qquad \frac{N_J(v)}{\sqrt J}\ \Rightarrow\ 2H_v|G|,\quad G\sim N(0,1).
$$

给定有限个阈值，其归一计数共享同一个半正态因子。任意两个阈值的次数比几乎必然趋于相应 $H$ 的比值。

**段时钟。** 在首次看到下一未来最低点时切段。用上一固定高度的真正首达再条件化，可得到独立同律的带位置分段。段长为 $T=1+\tau_d$，其中首块点数为 $1+N,\ N\sim{\rm Pois}(1)$。给定 $N$，$d$ 在 $0,\ldots,N$ 上均匀。此切分与普通游走的弱上梯时有等价的已发表定理。独立复算给 $P(T>n)=e^{-n}n^n/n!\ (n\ge1)$，从而 $P(T>n)\sim1/\sqrt{2\pi n}$。若 $f=ze^{f-1}$ 为单祖先总后代生成函数，更新质量生成函数为 $(1-f)/(1-z)$。

**奖励是证明的难点。** 令 $R$ 为整段内真实超阈次数。段内的覆盖可以读取许多后续段，奖励之间没有独立性依据。按时刻 $t$ 属于哪个半开段来分解，$h=u*g$，其中 $h_t=Q_1(D_t>v),\ u_t=P(\tau_1>t),\ g_t=Q_1(T>t,D_t>v)$。上一项给 $h_t/u_t\to H_v$，而 $\sum u_t=\infty$。取生成函数之比再用单调收敛，得到 $ER=\sum g_t=H_v$。奖励是独立段序列在左移下的同一可积函数，故可用遍历定理。夹在两个相邻完整段数之间，还能控制最后一段的未完成奖励。

**尺度和边界。** 若 $M_J$ 为已完段数，则 $N_J(v)/M_J\to H_v$ 几乎必然。段长和按 $n^2$ 缩放的 Laplace 极限为 $e^{-\sqrt{s/2}}$，反演给 $M_J/\sqrt J\Rightarrow2|G|$。任意固定正初始障碍只引入几乎必然有限的前缀。不能把此分布极限改写成逐路径收敛到确定常数。

**归属与发表。** Afanasyev 等引理 2.6 已给带环境标记的未来最低点切段。Meerschaert–Scheffler 定理 3.2 给无穷均值逆时钟。应主张的是实际子和奖励可积、与单尺度常数相同，以及同路径多阈值的结论。其优先权未确认。归档 Lean 处理整数除数与间距，本次新增 Lean 检验了奖励平均到真实计数的条件性极限。[Afanasyev 等，引理 2.6](https://arxiv.org/pdf/math/0503657) · [Meerschaert–Scheffler，定理 3.2](https://www.stt.msu.edu/~mcubed/LimitCTRW.pdf)

## 形式化覆盖与反例回执

从归档读取了六个候选阶段登记为 AUDITED 的 20 个 Lean 签名，逐一在源文件找到定理名。九张候选卡对应的 Lean 主签名均为空。六组定义实际涉及有限集，或整数的模数和间距。查看下表即可区分已有项目工作和本次新增证明。

| 原阶段 | 已有 Lean 文件或定理 | 已有证明对象 |
|---|---|---|
| 24 / 26 | GroupedEnergy / AmplitudeGram | 有限加权方差、Gram 恒等式和最佳比例 |
| 35 / 36 | RootKernel / RootPMF | 有限箱循环换根、有限概率质量函数 |
| 41 / 42 | ManyPeaks / FixedDivisorSpacing | 有限集合中超阈个数的下界、整除与间距 |

**首轮独立审查另有三份 Lean 源码，经 Lean 4.19.0 检查。** 其中两份源码与可移植复验方式随两篇公开论文发布。核心声明依赖的公理均在 propext、Classical.choice、Quot.sound 之内。

- **S26 · EnergyTail.lean** 给有序耦合的尾差面积恒等式，允许两份一阶矩均无穷，允许尾能量和移位自相关相关。另从明确的更新卷积及可积控制推出真实事件的归一尾极限。该模型的泊松递推、更新测度分解、显式常数求值仍由纸笔给出。
- **S36 · SubsumIntersection.lean** 对实际的无限二元可和级数证明可达集与递降配置交可交换，进而证明多靶集合的窗测度在递降配置下收敛。定理允许任何在单位窗有限的实轴 Borel 测度，包括 Lebesgue 长度。条件泊松耦合、右导数和显式截断误差未机器化。
- **S42 · CoverageRenewal.lean** 从完整段奖励均值、已完段数发散及端点夹逼，证明含末段的真实超阈计数极限和同路径双阈次数比。整段均值 $H_v$、游走切分和半正态极限是尚未机器化的概率输入。

**独立有限检查。** 条件计数排序的 592 组约束配置产生 3,798 对相邻总数。逐个精确比较 55,144 条分布函数不等式，未发现违例。对弱上梯段从普通路径高度另写递推，前 80 步段尾及更新系数与解析式逐项相符。这两项计算用来寻找反例。上文无限命题的依据是一般证明。

优先补形式化的命题是 S36 有限窗条件泊松点集的单点包含耦合，以及 S42 带标记的最低点分解和 $ER=H_v$。它们能直接接到本次已检查的极限步骤。

首轮重编译回执另记录了三份整源字节指纹。EnergyTail.lean 为 59c5a808a95a3e98be7a6e2db39db13b0886885d13f18bd4eadd343a22129ace，SubsumIntersection.lean 为 eb585f7ee195a67d4eea0624646578db4a4c0b603d2f475fd30ddbf54f96784b，CoverageRenewal.lean 为 fffc314d579dc34d7698b7a40a26540086e8ee459e167649dc52bd1b38009bdf。三份声明分别为 3、4、2 条，打印的公理均在上述三个基础公理之内。[能量的公开收据](../papers/energy-tail/lean/receipt.json) · [可和子集的公开收据](../papers/multitarget-hitting/lean/receipt.json)

## 发表方向与未确认事项

1. **临界多靶命中。** 合并 S35-HIT-CRITICAL、S36-COEFFICIENT，以同一环境的正右导数为主定理。
2. **条件能量尾常数。** S26-TAIL 可作为短篇。单位平移的连续版本、隐式更新的尾差及共用尾列的相关性是读者需要复查的三个环节。
3. **临界避障覆盖。** 四个 S41/S42 命题共享真实窗长和同一个阈值常数，合写可明确区分几何覆盖、单时刻概率与依赖未来的路径奖励。须补齐任意正初始障碍的衔接。
4. **极限能谱。** S35-DIMENSION 宜连同前一期的逆读谱构造、零频无原子、局部双 Lipschitz 变换及全变差传递一并成稿。
5. **算术除数窄窗。** S24-EDGE-CURVE-EQ 宜附上全壳分母、移动标记转移和抽素数步骤的完整引理，并与 Hall 的归一化逐项比较。

检索覆盖 arXiv、期刊和作者原文，采用英语概率论、分形与更新术语，以及法语的条件除数区间术语。国际优先权、最终接收以及九项以外的完整阶段主张均未确认。可复算的数值、编译成功与发表状态在本报告中分别记录。
