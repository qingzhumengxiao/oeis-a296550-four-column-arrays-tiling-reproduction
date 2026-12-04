# 四列棋盘的三邻格或六邻格计数

[中文报告（PDF）](output/pdf/report-zh.pdf) · [English manuscript (PDF)](output/pdf/paper.pdf) · [论文引用与源码](manuscript/README.md) · [Lean 证明及公理审计](lean/README.md)

初稿 2026 年 12 月 1 日，既有工作说明订正于 12 月 2 日。在有边界的黑白棋盘上，水平、竖直及右上到左下方向共给出六个可能的邻格。每个黑格恰有三个或六个黑邻格，白格不受限制。本稿用几何方法重证四列的既有结果，并推导五列和六列的经验递推式。[OEIS A296550](https://oeis.org/A296550)

## 结果

1. 任意高的四列棋盘均唯一分解为若干互不接触的七格花。将中心位置按行、列顺序编号，同时选用的编号必须相隔至少七。把每个选中的编号作为连续七格的起点，剩余位置各填一格，即得总和为 $2n+2$、部件大小为 $1$ 或 $7$ 的有序分拆。该变换可逆。
2. 因此 $n$ 行棋盘与 $7\times(2n+2)$ 矩形的长条铺法一一对应。恰含 $7k$ 个黑格的棋盘有 $\binom{2n+2-6k}{k}$ 种，$0\le k\le\lfloor(2n+2)/7\rfloor$。相加即得总数，且 $a_n=a_{n-1}+2a_{n-4}+a_{n-7}$ 对 $n\ge7$ 成立，采用空棋盘初值 $a_0=1$。前三个正高度的总数为 $1,1,3$。
3. 六列及以下的非空连通块全是七格花。七列可容纳一个已有文献记载的 24 点三次连通图，因而该宽度界恰好达到。利用中心间距可继续证明 [A296551](https://oeis.org/A296551) 和 [A296552](https://oeis.org/A296552) 的生成函数及其十阶、十三阶递推式。[纯几何证明](structural/width-threshold.md) · [完整生成函数](verification/widths/generating-functions.md)

## 已有记录

2026 年 11 月 26 日，BI1XLN 与 GPT-6.2 Astra 给出四列棋盘的块分类、递推、通往 $7\times(2n+2)$ 长条铺法的双射，以及递推和条带计数的 Lean 验证。Chain.Ren 于悉尼时间 11 月 27 日给出十状态转移与生成函数证明。12 月 1 日初稿遗漏了这两份公开证明。[四列组合与 Lean 证明](https://github.com/Leonhard-BI1XLN/oeis-a296550-proof) · [十状态证明](https://github.com/Asakitan/oeis-a296550/blob/main/PROOF.md)

五列和六列的公式早已记录于 OEIS。本稿证明宽度不超过六时的连通块分类，并由中心间距推出这两项公式。七列的 24 点实例已见 Hardin 的七列示例，以及 Karabegov、Khovanova 的图 1。此次检索未定位从原始规则推导五、六列公式的既有证明。[序列查新记录](verification/priority.md) · [宽度问题查新记录](verification/widths/prior-art.md)

## 复现

在项目根目录执行以下命令。两份 Lean 源文件仅依赖 Lean 4.15.0 的标准环境。四列文件从棋盘定义验证所有高度，五、六列文件验证中心间距模型对应的多项式恒等式，几何分类另有书面证明。

~~~sh
lean lean/BoardCount.lean
lean lean/WidthCounts.lean
python structural/verify_bijection.py
python verification/exhaustive.py
python verification/widths/check.py
python verification/widths/generating_functions.py
~~~

前三份 Python 核验脚本仅用标准库，最后一份使用 SymPy 并将矩阵公式与原始邻接规则直接给出的前 40 项比较。小棋盘程序检查高度零至五的全部 1,118,481 个候选棋盘。宽度证书的独立核验覆盖所有高度，包含七阶方阵反例的连通性与度数检查。[有限状态证书说明](verification/widths/README.md) · [四列状态表的另一种证明](structural/bijection.md)

使用带有 pdfLaTeX、XeLaTeX、ctex 和 Fandol 字体的 TeX Live，在项目根目录运行以下命令即可重建两份五页报告。中间文件保存在本地临时目录，成果位于 output/pdf。

~~~sh
python manuscript/build.py
~~~
