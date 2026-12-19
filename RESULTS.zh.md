# 研究成果

## 历史登记表以外的札记及补遗

| 阅读顺序 | 结论与范围 |
|---|---|
| [SC-A、R1、R2](proofs/sign-peaks.zh.md) | 端点不等式。R1 要求支撑前后严格分离，只用末端短移位和。R2 给非线性渐近下界。 |
| [U1-R、U1-C 与 J1–J7](proofs/sign-construction.zh.md) | 旧绝对值估计的反例、相位修复、四次振幅补正，以及依赖素模 Weil 界的无限串构造。 |
| [B、C1、C3](proofs/sign-peaks.zh.md) · [SC-D](proofs/sign-construction.zh.md) | 跨构造的下确界、峰形、平台与指定移位误差。普适最优常数未决。 |
| [B1](proofs/poisson-bridge.zh.md) | 有限多目标右导数的两个级数以及覆盖频率积分。 |
| [NC-U、NC-E](proofs/near-critical-window.zh.md) | 全阈值相对近似、两种归一化的一阶修正与常数的均值解释。仅组内核查。 |
| [NC-P、NC-T、NC-C、NC-M](proofs/supercritical-window-tail.zh.md) | **候选，待异组复核。** 截断指数相位、固定超临界小值尾、首项系数导数与普通窗的首个逆矩极点。 |
| [ET-S1 与 ET-N](proofs/energy-second-order.zh.md) | 正测度、单侧界、前缀换律、二阶系数区间与能量矩的极点。 |
| [S3](proofs/whole-line-attainment.md#中文) | 仅弱化此前条件札记最后一步的达到条件。 |

[新增索引](data/working-notes.json)分别记录直接输入、局部检查、保留在本地的证据指纹。[验证范围](REVIEW.md) · [贡献](CONTRIBUTIONS.md)

## 第 57–68 期阅读路线

[整线札记](proofs/whole-line.zh.md) · [选录索引](data/whole-line.json)。先读 57–58 期的窗频率和前缀估计，再看 59–60 期的亏损尺度与深度比较、61–64 期的几何与积分近似、65–66 期的局部差距。第 67 期给出典型参数上的达到性，第 68 期用短弦控制下界。17 条记录为主题选录。图中只连接已收录的直接依赖，其他直接输入列在 `other_inputs`。原证路径和指纹指向本地保存的历史材料。S68-OPEN-G 仍然开放。

## 截至第 56 阶段的研究成果

历史依赖图共 815 条。最初登记 9 个候选，后续登记扩充至 20 个，第 56 阶段沿用这 20 个编号。以下成果线同时纳入候选表之外的模型定理与后续加强。各线分别说明已有外审和待核部分。

[Archive graph](data/claim-index.json) · [First archives of the nine](data/original-nine.json) · [Review additions](data/review-additions.json) · [SHA-256](data/provenance.json)

## 优先发表的稿件

1. [临界泊松子和集的随机窗长与覆盖频率](papers/poisson-windows/paper.pdf)　小窗长的双边渐近、临界平均端点与全部有限阶尺度范数的收敛指数。

2. [有限多目标临界命中定理](papers/multitarget-hitting/paper.pdf)　给定有限个目标，在同一个点列中同时命中的概率具有正的一阶系数。

3. [多仿射式素因子联合分布与局部门槛](papers/affine-prime-gates/paper.pdf)　联合赋值的比较定理，以及保留两道实际计数门槛的短区间有符号估计。

4. [随机子和密度的精确能量尾常数](papers/energy-tail/paper.pdf)　对同一环境中的密度重叠作积分，求出平方能量尾概率的显式首项。

## 学术成果线及发表判断

### 带算术权的除数窄窗

前人高斯窗使用不同抽样测度。可将真实算术转移引理单列。

`S24-EDGE-CURVE-EQ`

累计独立审查中逐项核对的代表结论　S24-EDGE-CURVE-EQ

### 子和能量与二阶尾项

第四篇证明首项。二阶系数与有理夹界有单独的历史证明，发表前需另作独立审查。

`S26-TAIL` · `S27-TAIL` · `S27-STRICT` · `S28-MARK` · `S28-TAIL` · `S28-COEFF`

累计独立审查中逐项核对的代表结论　S26-TAIL

### 大能量条件下的移动目标

此处有大能量条件，目标随尺度移动，与第二篇的固定目标不同。属于有待单独外审的成果线。

`S28-HIT-CRITICAL` · `S29-WINDOW` · `S29-WINDOW-UNIFORM` · `S29-MULTI` · `S29-OCCUPATION` · `S30-CLUSTER`

### 相关、薄窗与高频谱

最初九项中的精确维数另有独立复核。周边频谱和相关命题提供历史原证定位。

`S30-THIN-SHARP` · `S31-BALLOT` · `S32-SPECTRUM` · `S32-FRONT` · `S33-LOCALIZATION` · `S33-SPECTRAL-RATE` · `S34-SHAPE` · `S34-SINGULAR` · `S35-DIMENSION`

累计独立审查中逐项核对的代表结论　S35-DIMENSION

### 临界命中与障碍估计

第二篇证明临界点右导数。随后各期得到的系数数值界另属后续成果。

`S35-HIT-CRITICAL` · `S36-COEFFICIENT` · `S37-SLOPE-LOWER` · `S38-BARRIER` · `S39-BARRIER` · `S40-BARRIER`

累计独立审查中逐项核对的代表结论　S35-HIT-CRITICAL, S36-COEFFICIENT

### 路径覆盖与更新计数

条件路径、聚点与更新时钟适合写成频率论文的姊妹篇。

`S41-ENDPOINT` · `S41-CLUSTER` · `S41-FREQUENCY` · `S42-RENEWAL` · `S43-PROB` · `S44-UPPER` · `S45-SPAN` · `S46-TAIL`

累计独立审查中逐项核对的代表结论　S41-ENDPOINT, S41-CLUSTER, S41-FREQUENCY, S42-RENEWAL

### 随机窗长、相位与小阈值

第一篇给出小值概率、有限阶尺度范数及新的逐点常数。

`S49-INTERVAL` · `S50-DENSITY` · `S50-LOGMASS` · `S51-LIMIT` · `S51-UNIFORM` · `S52-FACTOR` · `S52-RATE` · `S54-INVERSE` · `S55-FREQUENCY` · `S56-POINT` · `S56-EXT55-ENDPOINT`

累计独立审查中逐项核对的代表结论　S49-INTERVAL, S50-DENSITY, S50-LOGMASS, S51-LIMIT, S51-UNIFORM, S52-FACTOR, S52-RATE, S54-INVERSE, S55-FREQUENCY, S56-POINT, S56-EXT55-ENDPOINT

### 例外相位与谱障碍

包括模型推论和比较分布反例。真实矩谱能否跨越临界线仍开放。

`S55-MELLIN` · `S56-PHASE` · `S56-TYPICAL` · `S56-PHASE-BARRIER` · `S56-SPECTRAL-BARRIER`

累计独立审查中逐项核对的代表结论　S56-PHASE, S56-TYPICAL, S56-PHASE-BARRIER, S56-SPECTRAL-BARRIER

### 仿射赋值与局部门槛

第三篇证明局部有符号定理。同商尾相位仍有剩余项。

`S54-GATED-SHELL` · `S55-LAW-SCALE` · `S55-SHORT` · `S55-OUTER` · `S56-ARITH-SPLIT` · `S56-ARITH-GATE`

累计独立审查中逐项核对的代表结论　S55-LAW-SCALE, S56-ARITH-SPLIT, S56-ARITH-GATE

### 算术相关归约及其边界

母项目中的条件归约。索引保留原证位置与依赖，完整抵消仍开放。

`S32-ARITH` · `S34-ARITH` · `S37-ARITH` · `S39-CUBE` · `S40-SPECTRUM` · `S43-TRANSFER` · `S44-SIEVE` · `S45-BOX` · `S46-DILATE`

## 20 个登记候选的逐项发表判断

| 编号 | 成果 | 独立判断与发表位置 |
|---|---|---|
| S24-EDGE-CURVE-EQ | 两种算术符号及合计的完整临界命中曲线 | 加权推广。须在整个商壳上转移，固定单行有反例。宜在补齐转移细节后独立成文。 |
| S26-TAIL | 条件能量的大值概率精确首项 | 模型定理。隐更新定理给出极限形式，同环境移位重叠给出数值常数。见第四篇。 |
| S35-DIMENSION | 高能量极限频谱的精确局部维数 | 模型定理。极限谱测度几乎处处的局部维数为 log 2。宜与微观极限构造合刊。 |
| S35-HIT-CRITICAL | Arratia 命中概率的右侧线性阶 | 将定性相变加强为右侧线性阶。与多目标系数合为第二篇。 |
| S36-COEFFICIENT | 固定有限靶集的首项系数 | 模型定理。所有目标共享同一环境，重复目标对应同一个事件。见第二篇。 |
| S41-CLUSTER | 预定二进尺度上的可达比例聚点恰为单位区间 | 条件路径上的几何加强，可与端点振荡和计数定理合刊。 |
| S41-ENDPOINT | 单位间距尾的再现及零端密度的完整振荡 | 正面积构造和重启给出两端振荡。宜作第一篇的姊妹稿。 |
| S41-FREQUENCY | 高占比尺度单时刻概率的精确平方根渐近 | 识别真实覆盖频率的系数。须保留任意正障碍到整数网点的过渡证明。 |
| S42-RENEWAL | 临界子和集高占比尺度计数的逐路径指数与半正态极限 | 将已有更新时钟的极限传给真实计数，须保留条件律、尺度和同一系数。 |
| S49-INTERVAL | 固定深度覆盖率的全支持与分位数唯一性 | 模型专属的正则性，与连续性及绝对连续性合写。 |
| S50-DENSITY | 每个固定深度的窗内覆盖率有概率密度 | 模型专属分布定理，所给密度按几乎处处意义理解。 |
| S50-LOGMASS | 整线子和集对数质量的 BV 密度 | 正则性定理。对象是整线质量的对数，单位窗截取需要另行论证。 |
| S51-BALANCE | 窗端与窗内覆盖率的条件恒等式 | 模型内的条件恒等式，适合作为随机窗合稿引理。 |
| S51-DEPTHSHIFT | 空前缀导致的精确深度转移 | 从空前缀得到的深度转移恒等式，适合作为结构引理。 |
| S51-ENTRANCE | 全深度和在任意实数切口的乘积分解 | 对全深度和的分解定理，切口可以取任意实数。 |
| S51-LIMIT | 归一化深度观测的乘积极限 | 真实观测的模型极限和耦合，作为第一篇频率展开的基础。 |
| S51-THRESHOLD | 小阈值主项和深度一致负矩 | 模型的小阈值主项。后续指数与常数另附源证。 |
| S51-UNIFORM | 均匀对数相位与小阈值常数项 | 均匀相位消除周期项。与反序乘积分解合入第一篇。 |
| S52-FACTOR | 反序耦合内的独立均匀因子 | 与第 51 阶段外审的相位分解等价，登记一次。 |
| S52-RATE | 小阈值频率渐近式的显式幂次误差 | 本系列最早的显式幂误差，后续更强的界作用于同一观测量。 |

## 证据范围与尚待解决的问题

**R55-SMALL**　逐深度一致的小值概率双边渐近　`incoming55/moment/growth.md`

**R56-LP**　有限阶尺度范数的非线性指数　`scale/report.md`

**R56-8400**　全阈值显式常数 8400　`point/explicit.md`

**R56-7900**　保留第九层起算的常数 7900　[proofs/constant-7900.md](proofs/constant-7900.md)

**R55-4500**　较高旧指数的显式常数 4500　`incoming55/frequency/improvement.md`

**R56-PHASE-DIM**　由有限阶范数缩小相位例外集的维数上界　`scale/report.md`

**R56-PHASE-SHARP**　比较概率族实现例外相位的维数上界　`phase/sharpness.md`

**R56-SPECTRAL**　真实矩谱的 Abel 必要条件与光滑边界比较反例　`phase/spectral.md`

**R56-LOCAL-PHASE**　同一商上保留两道门槛和更长的真实相位　`arithmetic/report.md`

**RC-WINDOW-6850**　定稿补遗：扣除虚拟浅层，得到 6850　[proofs/publication-addenda.md](proofs/publication-addenda.md)

**RC-ENERGY-ERROR**　定稿补遗：每个 t ≥ 1 的显式能量误差常数　[proofs/publication-addenda.md](proofs/publication-addenda.md)

**RC-GATE-LOWER**　定稿审稿新推导：门槛变化与双窗平滑的匹配下界　[proofs/referee-arithmetic.md](proofs/referee-arithmetic.md)

**R55-3675**　对数运输预算给出旧指数常数 3675　`formal_lab/review55/transport.md`

外审附件的容器与成员指纹见补充索引。算术稿的两个匹配下界是定稿审稿人的新推导，对这两项新下界的第二次独立复核仍待完成。

完整索引保留历史原命题、命题卡、首次阶段、原件校验值和全部直接依赖。形式引理、条件结果、开放目标和已否决尝试均保留原登记。四篇稿件和具名外审以外的历史记录沿用封存状态。二阶能量常数、移动目标条件谱及其后续加强，在另行投稿前仍需专门独立重建。全球首证均未确认。

[Nine-item review](proofs/original-nine.zh.md) · [Formal scope](REVIEW.md) · [Research line data](data/research-lines.json)
