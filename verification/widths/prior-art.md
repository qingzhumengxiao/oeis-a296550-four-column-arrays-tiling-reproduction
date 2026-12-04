# 三角格结构定理的既有工作

2026 年 12 月 2 日补订。四列棋盘已经有块分类、递推式、修正铺砖尺寸的双射与 Lean 验证；另有十状态与生成函数推导。这两份工作均取固定宽度四。本稿第三、四节另外证明宽度六以内的花形分类，并据此推导五列和六列的已有经验公式。对 A296551、A296552、A296554 的仓库、文献与实现检索，尚未定位这两项从邻接规则出发的在先一般证明。[BI1XLN 与 GPT-6.2 Astra，11 月 26 日](https://github.com/Leonhard-BI1XLN/oeis-a296550-proof) · [Chain.Ren，11 月 27 日](https://github.com/Asakitan/oeis-a296550/blob/main/PROOF.md)

检索日期为 2026 年 12 月 1 日。宽度取某个格线方向上容纳点集所需的连续平行格线数，两侧边界格线都计入。所查文献明确包含宽七的三正则构形。本次检索未找到证明任意有限高度的六列条带容不下三正则分量的文献，也未找到把任意宽度、有六度点的合法连通分量分类为单个七点轮图的既有证明。

## 宽七构形已发表

1. A. Karabegov 在 1976 年莫斯科数学奥林匹克竞赛提出：平面上能否取有限个点，使每个点都有恰好三个最近邻？《Квант》1976 年第 6 期第 28 页刊出 M388，1977 年第 2 期第 26 页刊出 N. B. Vasiliev 的解答。该期刊档案确认了题目、解答署名和日期。以下坐标比对使用有矢量顶点的现代重绘。[《Квант》M388 的期刊档案](https://www.kvant.digital/problems/m388/)
2. 在本题所属的同一个棋盘家族中，R. H. Hardin 于 2017 年发布的 A296553 已明确给出这个构形。其高度 14 的三个示例中，最左例第 8 至 14 行逐位等于下面的七行掩码。第 7 行全零，所以这个 24 点分量与上方部分分开。A296553 的 OEIS 数据镜像文件 Git blob 为 `550d95194c258fd0d9780e3a1f959a199e537406`。[OEIS 镜像原文及示例](https://github.com/oeis/oeisdata/blob/main/seq/A296/A296553.seq)
3. T. Khovanova 于 2025 年 12 月刊出该奥赛题的 24 点三角格构形，并描述六个菱形的连接方式。A. Karabegov 与 T. Khovanova 于 2026 年论文第 1 节图 1 再次给出同一构形。该文证明任意平面三正则等圆接触图至少需要 16 个顶点，允许圆心离开三角格。该顶点数结论与格线宽度是两个独立的极值问题。[2025 年作者原文](https://blog.tanyakhovanova.com/2025/12/each-point-has-three-closest-neighbors/) · [2026 年论文第二版](https://arxiv.org/html/2602.01287v2#S1.F1)

从预印本第二版 PDF 的第 2 页提取图 1 的 24 个实心圆点中心。PDF 坐标以左上为原点，近似横向格距为 22.68，纵向行距为 19.64。取 `r=round((y-130.92)/19.64)`，`q=round((x-271.11)/22.68-(y-130.92)/(2*19.64))`，再平移使最小 `q` 为零。得到下列七行，与本项目见证逐位相同。所核 PDF 的 SHA-256 为 `b7e252ce39ace106fe90eb4f28d11074865583de36625caaa294d00b1b19310e`。[预印本 PDF，第 2 页图 1](https://arxiv.org/pdf/2602.01287v2#page=2)

```text
0001111
0011011
0100001
1100011
1000010
1101100
1111000
```

## 化学图论与格图的相关定理

Bhatti、Baloch、Malik 与 Ragheb 研究相邻六角单元中心之间全部连边所得的内对偶图。2022 年论文对最大度三的度数列给出可实现条件，讨论三正则内对偶图的顶点数，并在图 25(a) 给出含 24 点的构造族。其纯三次情形的结果对**点数**施加限制。本文的条带界对高度任意的**列数**施加限制。该论文将最大的度限定为三，因此有六度点的分量超出它的分类范围。[论文原文，第 136–140 页](https://nja.pastic.gov.pk/journals/index.php/JPRM/article/download/41831/40789/45777) · [期刊索引](https://psa.pastic.gov.pk/SearchArticleView.aspx?articledetailId=150134)

三角格上一点及其六个邻点诱导出七点轮图，这是已见于文献的局部事实。这里还需要在度数限于 3 和 6、点集有限的前提下排除所有与该轮图相连的外部顶点。Kurz 与 Mazzuoccolo 的三正则火柴图论文研究顶点数与围长，其定义允许在平面选择其他单位边嵌入。Harary 与 Read 的树状多六边形按邻接数使用“度”，其构造限制排除了本例的环。[闭邻域轮图，命题 1](https://www.mdpi.com/1999-4893/19/8/649#sec3-algorithms-19-00649) · [Kurz 与 Mazzuoccolo 原文](https://arxiv.org/abs/1401.4360) · [Harary 与 Read 原文](https://hrcak.srce.hr/file/201643)

检索词覆盖 `induced cubic subgraph of the triangular lattice`、`regular triangular grid graph strip width`、`3-regular penny graph`、`3-regular matchstick graph`、`hexagonal system inner dual degree sequence`、`polyhex`、`coronoid`、`degrees 3 or 6`、`B/S36H`、`each coin touches exactly three others`、`три ближайших`，并交叉核对 Hardin 的宽 5、6、7 序列示例。上述表述仅反映可访问和可检索来源的内容。
