# Third-Party Notices / 第三方材料声明

第 67–68 期札记沿用下表中的 KaTeX、内嵌字体和构建工具。两个新 HTML 阅读版复用仓库已有的样式与字体文件，未引入新的第三方资源。

本声明适用于 `v0.1.0-rc.2`，覆盖随包材料、PDF 字体及构建工具。表中列明哪些资源随包分发、哪些仅在构建时使用。第三方许可证适用于其各自的内容。

## 已核验的随包资源

| 组件与版本 | 文件与来源 | 许可及条件 |
|---|---|---|
| KaTeX 0.19.1，含 auto-render | `site/vendor/katex/` 中的 `katex.min.js`、`katex.min.css`、`auto-render.min.js`。这三个文件及原始 LICENSE 均与官方 npm 归档字节一致。 | MIT。再分发保留原始版权及完整许可声明。Copyright (c) 2013–2020 Khan Academy and other contributors。[上游版本](https://katex.org/versions.html) · [上游许可](https://github.com/KaTeX/KaTeX/blob/v0.19.1/LICENSE) · [原始发行包](https://registry.npmjs.org/katex/-/katex-0.19.1.tgz) |
| KaTeX 字体，KaTeX 0.19.1 发行版，TTF 内部版本 1.1 | 20 个字形款式，各有 TTF、WOFF、WOFF2，共 60 个字体文件。全部与官方 npm 归档字节一致。独立 HTML 阅读版把其中的 WOFF2 置入 CSS。 | SIL OFL 1.1。按原许可分发并保留版权和许可文本。字体不得单独出售，修改时遵守保留名称条件。字体许可与使用字体排版的文档许可分别适用。[OFL 正文](https://openfontlicense.org/open-font-license-official-text/) · [嵌入与再分发说明](https://openfontlicense.org/ofl-faq/) |

字体版权声明取自 TTF `name` 表。Copyright (c) 2009–2010 Design Science, Inc. and Copyright (c) 2014–2018 Khan Academy。各字体声明所列保留名称为 `KaTeX_AMS`、`KaTeX_Caligraphic`、`KaTeX_Fraktur`、`KaTeX_Main`、`KaTeX_Math`、`KaTeX_SansSerif`、`KaTeX_Script`、`KaTeX_Size1`–`KaTeX_Size4`、`KaTeX_Typewriter`。随包 `site/vendor/katex/fonts/OFL-1.1.txt` 是配套的通用 OFL 正文，官方 npm 归档没有该附加文本；字体二进制本身与官方归档一致。

独立 HTML 阅读版已内置 KaTeX 权利声明和完整 OFL 许可文本。

## 文档字体和外部文献

| 组件 | 实际使用范围及版本证据 | 再分发处置 |
|---|---|---|
| Adobe 思源宋体 Source Han Serif SC 2.003、思源黑体 Source Han Sans SC 2.004 | 四份新中文 PDF 使用这两套字体的字形，公式使用 KaTeX。新英文 PDF 的中文署名使用思源宋体。完整 OTF 由上游获取并校验哈希，发行包只包含排版产物和许可声明。 | SIL OFL 1.1。字体保留原版权、保留名称及许可。[思源宋体发行版](https://github.com/adobe-fonts/source-han-serif/releases/tag/2.003R) · [思源黑体发行版](https://github.com/adobe-fonts/source-han-sans/releases/tag/2.004R) · [宋体许可](licenses/SourceHanSerif-OFL.txt) · [黑体许可](licenses/SourceHanSans-OFL.txt) · [来源与哈希](verification/source-han-fonts.json) |
| Latin Modern、Computer Modern Type 1、AMSFonts | 英文 PDF 的拉丁与数学排版使用 Tectonic v33 默认资源包，并使用 Latin Modern 和 AMSFonts `MSBM10`。窗长和算术论文另用 Computer Modern Type 1。 | Latin Modern 上游 GUST Font License，AMS Type 1 版 CM 和 AMSFonts 适用 OFL。完整字体仅用于构建，PDF 中保留排版字形子集。[Latin Modern](https://ctan.org/pkg/lm) · [AMS Type 1 / AMSFonts](https://ctan.org/pkg/amsfonts) · [Computer Modern 原始源包](https://ctan.org/pkg/cm) |
| Windows 字体 | 历史中文 PDF 曾嵌入 Arial、宋体与微软雅黑。具体嵌入凭据未确认，旧件保存在本地历史发布包。 | rc.2 的四份中文 PDF 已替换并逐页复核。网页 CSS 可调用读者本机字体。[微软嵌入条件](https://learn.microsoft.com/en-us/typography/fonts/font-faq) |
| 数学文献 | 四篇 rc.1 英文稿共有 24 条参考文献条目，含重复引用，另有各研究文档中的比较性引用。 | 保留题名、书目信息、定理位置和作者/期刊/arXiv/NIST 链接，读者按原发布方的适用条款获取全文。链接到 PDF 不传递 PDF 的再分发权。[arXiv 许可说明](https://info.arxiv.org/help/license/index.html) |

## 构建、复验与部署依赖

以下项目由上游安装。版本列反映实际配置，或标记工具未锁定的情况。若将它们加入后续发行产物，需要按各上游许可证和该发行包内的第三方清单处理。

| 依赖 | 版本或引用 | 上游许可及分发边界 |
|---|---|---|
| Lean 4、Lake、elan | Lean 4 与随工具链的 Lake 由 `leanprover/lean4:v4.19.0` 指定。elan 由 apt 安装，包版本未锁定。 | Lean/Lake 为 Apache-2.0，工具链二进制可能含 `LICENSES` 所列组件。elan 为 Apache-2.0 或 MIT 双许可。使用上游安装包。[Lean 许可](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSE) · [Lean 随工具链声明](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSES) · [elan](https://github.com/leanprover/elan) |
| mathlib4 | 两份 `lakefile.toml` 均指向 `c44e0c8ee63ca166450922a373c7409c5d26b00b`。 | Apache-2.0。按提交下载。若将源码、缓存或构建产物纳入发行，按适用范围保留许可、归属、修改及 NOTICE 声明，并核查各传递依赖。[该提交的 LICENSE](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/LICENSE) |
| CPython、Node.js | CI 为 Python 3.12、Node.js 24，补丁版未锁定。 | Python 采用 PSF 及历史许可，Node 核心采用 MIT，两者各有依赖声明。项目 Python 文件仅依赖标准库及本项目模块。Node 与 Python 运行时由用户或 CI 安装。[Python 许可](https://docs.python.org/3.12/license.html) · [Node.js 许可与声明](https://github.com/nodejs/node/blob/v24.x/LICENSE) |
| Marked、Playwright、Chrome | 阅读版构建工具可从调用方环境加载 Marked 和 Playwright，本地验收使用 Marked 17.0.5 和 Playwright 1.62.1。CI 锁定 Playwright 1.55.0，Chrome 版本随系统。 | Marked 为 MIT，Playwright 为 Apache-2.0，Chrome 按服务方条款获取。没有浏览器、npm 依赖目录或运行时随包分发。[Marked](https://github.com/markedjs/marked) · [Playwright 1.55.0 许可](https://github.com/microsoft/playwright/blob/v1.55.0/LICENSE) · [Chrome 条款](https://www.google.com/chrome/terms/) |
| TeX Live / XeLaTeX，或 Tectonic | 两种引擎是英文稿构建选项。rc.2 CI 使用 apt 的 TeX Live 套件，未锁补丁版本。宏包包括 LaTeX base、AMS-LaTeX、hyperref、booktabs、geometry、lmodern 及部分引擎路径用的 fontspec。 | TeX Live 由多许可证组件组成，LaTeX 宏包按各自许可，字体条件见上表。Tectonic 项目采用 MIT，构建使用的 TeX 资源包另有上游许可。ZIP 未包含引擎、宏包源码或完整字体包。[TeX Live 许可说明](https://www.tug.org/texlive/LICENSE.TL) · [Tectonic](https://github.com/tectonic-typesetting/tectonic) · [AMS-LaTeX](https://ctan.org/pkg/amslatex) · [hyperref](https://ctan.org/pkg/hyperref) · [booktabs](https://ctan.org/pkg/booktabs) · [geometry](https://ctan.org/pkg/geometry) · [fontspec](https://ctan.org/pkg/fontspec) |
| GitHub Actions | `checkout@v4`、`setup-python@v5`、`setup-node@v4`、`configure-pages@v5`、`upload-pages-artifact@v4`、`deploy-pages@v4`。 | 六个上游在所引用版本的根许可证均为 MIT。工作流引用外部 Action，未附带其分发代码。若打包 Action，还需检查其附带的传递归属及许可。[checkout](https://github.com/actions/checkout/blob/v4/LICENSE) · [setup-python](https://github.com/actions/setup-python/blob/v5/LICENSE) · [setup-node](https://github.com/actions/setup-node/blob/v4/LICENSE) · [configure-pages](https://github.com/actions/configure-pages/blob/v5/LICENSE) · [upload-pages-artifact](https://github.com/actions/upload-pages-artifact/blob/v4/LICENSE) · [deploy-pages](https://github.com/actions/deploy-pages/blob/v4/LICENSE) |

站点图表由项目 JavaScript 生成，静态页面使用内联 SVG、CSS 和文字字符。包内未发现独立图标库、图库、音视频、外部图片附件或完整上游论文副本。KaTeX 渲染产生的数学标记、样式及字体按以上归属处理。
