# 离散概率与算术

署名 **三色堇（@LorinAvis）**（项目发起人） · 仓库 `LorinAvis/mathematical-research-lab` · [许可范围](LICENSE.md) · [AI 贡献](CONTRIBUTIONS.md)

四篇论文版本 **v0.1.0-rc.2** 以第 56 阶段封存档案和最新独立审查为基线。打开[双语网站](index.html)可阅读四篇英文论文和中文阅读版，检索各阶段、查看直接依赖、比较历次收敛界，或运行有限泊松子和模拟。[四篇全文与源码](README.md)

## 新增研究札记与工作稿补遗

[纯符号串中四次峰的下降间隔与峰形](proofs/sign-peaks.zh.md) · [构造、勘误与指定移位证明](proofs/sign-construction.zh.md) · [English](proofs/sign-peaks.md)

固定峰降和统一预算时，间隔系数有正下界。不同构造各自选择峰高等常数时，下确界可为零。加强的峰形误差只适用于指定移位。

[第一、二篇的积分关系](proofs/poisson-bridge.zh.md)给出两种层截断界。[第四篇的单侧尾界与第二项](proofs/energy-second-order.zh.md)附有理数核验。[整线札记的双序列推论](proofs/whole-line-attainment.md#中文)仍依赖深度比较与短弦等输入。原稿均保留。

[临界覆盖频率与超临界窗长](proofs/near-critical-window.zh.md)给出理论猫的全阈值相对近似、两种尺度的一阶修正，以及研究组对常数 $c$ 的均值解释。[固定超临界小值尾与首个逆矩极点](proofs/supercritical-window-tail.zh.md)单列为候选。两稿均已组内核查，待异组复核。

[依赖与来源指纹](data/working-notes.json) · [验证范围](REVIEW.md) · [贡献说明](CONTRIBUTIONS.md)

## 第 67–68 期研究札记

[整线随机子和长度的两个精确下极限](proofs/whole-line.zh.md) · [English](proofs/whole-line.md) · [第 57–68 期选录的 17 条记录](data/whole-line.json)

在列明的三项模型输入下，归一化斜率和差距的下极限分别为 **3/2** 和 **9/8**。全参数收敛仍待证明。安装 Marked 17 后，运行 `node tools/build_readers.cjs --notes` 可重新生成双语离线阅读版。

## 四篇工作论文

第一篇给出真实随机窗的小值概率双边渐近、绝对平均临界端点、逐点指数和有限阶尺度范数。ChatGPT 提交的 7900 推论已经两种求和预算验证，使用第 56 期独立审查的逐层常数。第二篇考察同一环境中的有限多目标命中。第三篇保留同一个真实商与两道计数门槛，列出尚未控制的剩余相位。第四篇计算平方能量尾的显式首项。[7900 复核](proofs/chatgpt-7900.zh.md)

最初九项的详报逐一列明假设、推导缺口、补证、反例和相近文献。20 个历史候选另有发表位置建议。归档登记、外审新增定理、已知结果和开放问题均有各自的来源。完整模型的部分推导依靠纸笔证明，Lean 范围以逐条编译收据为准。[九项审查](proofs/original-nine.zh.md) · [累计成果索引](RESULTS.zh.md) · [形式化范围](verification/lean.json)

定稿交叉复核另取得两项改善。随机窗误差可取 6850，能量尾误差项的系数可取小于 6.518 的显式值。两项均有证明与有理数收据。第一篇还明确标出 Green–Sawhney 的整数入口律与本文所用入口律的精确对应。[定稿补证](proofs/publication-addenda.md) · [定稿数值收据](verification/review_corollaries.json)

本地复验可运行 `python -B tools/verify.py --full` 和 `node tools/test_simulation.cjs`。需要核对原件时，可将封存文件交给只读档案核对程序。发布库只保存原件定位、摘要和精选的证明源码。项目许可已按发起人授权范围登记。[来源指纹](data/provenance.json) · [贡献披露](CONTRIBUTIONS.md) · [发布说明](PUBLICATION.md)
