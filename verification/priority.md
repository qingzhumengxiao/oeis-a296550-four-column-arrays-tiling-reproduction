# 既有结果与检索记录

2026 年 12 月 2 日订正。12 月 1 日初稿漏列了两份公开的四列证明。A296550 的递推、修正为 $7\times(2n+2)$ 的铺砖解释、具体双射及四列 Lean 验证均有先例。

| 资料 | 核查结果 |
|---|---|
| [BI1XLN 与 GPT-6.2 Astra，2026-11-26](https://github.com/Leonhard-BI1XLN/oeis-a296550-proof/tree/aa21475ac14ee0af4499db3870523f05b851d641)；[Lean 源码](https://github.com/Leonhard-BI1XLN/oeis-a296550-proof/blob/aa21475ac14ee0af4499db3870523f05b851d641/A296550.lean) | 按末尾补空行后的空行划块，分类得到两个七格图案及其相接情形，推出递推；短文构造了到修正尺寸铺砖的双射。其 Lean 4.36 源码含合法棋盘枚举、递推、分类表及修正条带的计数恒等式。该提交时刻为 11 月 26 日 13:05:16 UTC。 |
| [Chain.Ren，署稿日期 2026-11-27（悉尼）](https://github.com/Asakitan/oeis-a296550/blob/85944b7ee86813f7058018c43a02ad830feff56c/PROOF.md)；[公开版本](https://github.com/Asakitan/oeis-a296550/releases/tag/proof-v1.0.1) | 从原始邻接规则筛出十个可行边界状态，给出向量恒等式、递推和生成函数，再比较铺砖生成函数的偶次项，证明修正后的计数相等，附 Python 证书。所引提交时刻为 11 月 26 日 16:24:43 UTC，对应悉尼 11 月 27 日。 |
| [OEIS A296550](https://oeis.org/A296550)；[OEIS 镜像原文](https://github.com/oeis/oeisdata/blob/main/seq/A296/A296550.seq) | Hardin 于 2017 年提交计数，序号从 1 开始。镜像的第 14 次修订标记为 2022-01-21，递推与 Barker 的 2019 年生成函数均标记为经验公式；2021 年 Torcuk 的评论写的是宽度为 $2n$ 的铺法。镜像文件 Git blob 为 `3794a8ecff6f7aa57671c5c98ea929d0cf4f0202`。 |
| [Sequence Machine 单序列页](https://sequencedb.net/s/A296550)；[列出匹配的检索快照](https://sequencedb.net/index.html?p=2698&s=rexp) | 从 $j=0$ 起列出了 $a(j)=A005709(2(j+2))$，并标记已核对 506 项。换回 OEIS 的 $n=j+1$ 即 $A005709(2n+2)$。正确偏移已被公开写出。页面给出数项匹配，未见任意高度的证明；506 项也不能据此认定为 506 次独立的棋盘穷举。 |
| [OEIS A005709](https://oeis.org/A005709)；[Aggarwal 与 Ram，2023](https://cs.uwaterloo.ca/journals/JIS/VOL26/Ram/ram3.html) | 宽为 $m$ 的七行长条铺法与部件为 1 和 7 的整数组合是已知对象。论文处理一般的窄矩形长条铺法。 |
| [jOEIS 的 A296550 实现](https://github.com/archmageirvine/joeis/blob/master/src/irvine/oeis/a296/A296550.java)；[LODA 的递推程序](https://github.com/loda-lang/loda-programs/blob/main/oeis/296/A296550.asm) | jOEIS 的 Java 类直接输入经验生成函数并显式实现 `Conjectural` 接口。LODA 从初值迭代相同的递推；两份代码都没有从棋盘定义推出公式。 |
| [同族 A296549](https://oeis.org/A296549)、[A296551](https://oeis.org/A296551)、[A296552](https://oeis.org/A296552)、[A296553](https://oeis.org/A296553) 和 [A296554](https://oeis.org/A296554) | 这些记录提供方阵数据、其他固定宽度的数值或经验公式及示例。检索到的条目中未见花形分类的一般证明。 |
| [Bhatti、Baloch、Malik 与 Ragheb，2022](https://nja.pastic.gov.pk/journals/index.php/JPRM/article/view/41831) | 论文研究六角系统内对偶图度序列，明确构造了 24 个顶点的三正则三角格点图（图 25 及其前文）。24 点三正则图的存在已见文献。该文按度序列及点数分类，本文使用的界是棋盘列数，并允许度数六。 |
| [OpenAI 数学手稿目录](https://github.com/openai/math/blob/main/CONTENTS.md)；[目录说明](https://github.com/openai/math) | 查阅手稿标题及摘要，检索 A296550、A005709、heptomino、four-column 和相关描述，未定位同一结果。所查目录文件的 Git blob 为 `7d4a8770643439016a70f23a4524d0ebacc78900`。 |
| [DeepMind AlphaProof Nexus 发布物](https://github.com/google-deepmind/alphaproof-nexus-results)；[492 个 OEIS 题的对应表](https://github.com/google-deepmind/formal-conjectures/blob/auto_oeis/FormalConjectures/OEIS/Auto/THEOREM_MAPPING.txt) | 对应表中没有 A296550、A296554 或 A005709，亦未出现检索词 heptomino、antidiagonal。 |

检索包括序列编号及初值、准确递推、两种下标的 A005709 关系，以及三角格诱导子图、连通块、polyhex 与 penny graph 等术语。此次补查还检索了 GitHub 仓库名称、README、代码及提交中的 A296551、A296552、A296554。已定位的两项近似题名手稿均处理四列。五、六列的公式已见 OEIS，且有 jOEIS、LODA 实现；在已查阅的材料中未定位从其邻接规则推导这两项公式的先行证明。关于六列排除纯三次分量的宽度界，以及达到七列的既有图形，另见[宽度查新记录](widths/prior-art.md)。此结论只反映所查资料。

独立小规模核查使用 `python exhaustive.py`。它直接检查每个棋盘和每个占用格的六种邻接，再按第一个空格枚举长条铺法。输出保存在 `small-cases.json`。
