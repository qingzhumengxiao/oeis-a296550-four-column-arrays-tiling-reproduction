# A bijection from degree-constrained arrays to straight-bar tilings

For each integer $n\ge0$, the valid $n\times4$ arrays of OEIS A296550 are in bijection with tilings of a $7\times(2n+2)$ rectangle by straight $7\times1$ bars. Rotations of a bar are allowed. The convention for $n=0$ is the single empty array.

## The two shapes

The four-column recurrence, the two allowed seven-cell shapes, the corrected strip bijection and a Lean verification already appear in the 26 November 2026 proof by BI1XLN and GPT-6.2 Astra. Chain.Ren obtained the strip count with ten transfer states and even coefficients on 27 November (Sydney date). This note gives an encoding by the ordered positions of the centres. [Block proof and Lean files](https://github.com/Leonhard-BI1XLN/oeis-a296550-proof) · [Transfer proof](https://github.com/Asakitan/oeis-a296550/blob/main/PROOF.md)

Columns are numbered $j=0,1,2,3$ from left to right. A row's decimal mask is $\sum_j 2^j b_j$. The two three-row patterns, displayed in physical column order, are

```text
A              B
0 1 1 0        0 0 1 1
1 1 1 0        0 1 1 1
1 1 0 0        0 1 1 0
```

Their masks are $A=(6,7,3)$ and $B=(12,14,6)$. Every valid array has a unique decomposition into empty rows and these patterns. Consecutive patterns may touch in row order only when an $A$ is followed by a $B$. An intervening empty row allows every pair of types.

Here is a finite proof of that description. Pad the rows by zeros both above and below. Write $V(a,b,c)$ for the condition that every occupied bit $b_j$ has

$$a_j+a_{j+1}+b_{j-1}+b_{j+1}+c_j+c_{j-1}\in\{3,6\},$$

where out-of-range bits are zero. For a row pair $(a,b)$, the table lists first all masks $c$ satisfying $V(a,b,c)$ and then those for which $V(b,c,d)$ also holds for some $d$. The numbers in each column follow directly by substituting the 16 four-bit masks into the two conditions.

| Current $(a,b)$ | $c$ passes the current row | $c$ also permits the next row |
|---|---|---|
| $(0,0),(3,0),(6,0)$ | $0,\ldots,15$ | $0,6,12$ |
| $(0,6)$ | $7,15$ | $7$ |
| $(0,12),(3,12)$ | $14,15$ | $14$ |
| $(6,7)$ | $3,11$ | $3$ |
| $(12,14)$ | $6$ | $6$ |
| $(7,3)$ | $0,4,8,12$ | $0,12$ |
| $(14,6)$ | $0,8$ | $0$ |

Starting at $(0,0)$, all successors in the last column stay in the displayed pairs. A nonempty row after a blank is either 6 or 12. In the first case the next rows are forced to be 7 and 3. In the second they are 14 and 6. After the end of $A$ one may continue immediately with 12, and after $B$ a blank is forced. Padding below ensures that a truncated pattern cannot end a finite array. Conversely each concatenation allowed by this rule stays on edges satisfying $V$. Checking all its padded triples proves validity. The first nonempty mask at each step fixes the type, proving uniqueness.

## The bijection

For a shape starting at zero-based row $r$, assign the site $2r$ for type $A$ and $2r+1$ for type $B$. The range is $0,\ldots,2n-5$, empty for $n<3$. The shape rule is equivalent to site differences at least seven. Row-start differences of at most two always give site differences at most five. At a difference of three rows, only $A$ followed by $B$ attains seven. With at least four rows the minimum possible difference is seven. Conversely a separated site set specifies the row and type by division by two and parity.

In a strip of $2n+2$ columns these are exactly the possible starts of disjoint blocks of seven consecutive columns. At each chosen block tile its seven rows with seven parallel horizontal bars. Tile every remaining column with a vertical bar. To invert the construction, inspect the leftmost remaining column. If it contains a vertical bar, delete that column. Otherwise all seven cells must start horizontal bars, forcing the identical seven-column block in all rows. Repeat on the remaining rectangle. This proves bijectivity and handles the endpoints, including $n=0,1,2$.

## The formula and the index correction

If $a_n$ counts these arrays, a strip tiling is a composition of $2n+2$ into parts 1 and 7. Choosing the $k$ long parts gives

$$ a_n=\sum_{k=0}^{\lfloor (2n+2)/7\rfloor}{2n+2-6k\choose k}. $$

Writing $f_m$ for the number of compositions of $m$ into 1 and 7 yields $\sum_m f_m t^m=(1-t-t^7)^{-1}$. Its even part is $(1-t^2-2t^8-t^{14})^{-1}$. Since $a_n=f_{2n+2}$, write $D(x)=1-x-2x^4-x^7$ to obtain

$$\sum_{n\ge0}a_n x^n=\frac{1+2x^3+x^6}{D(x)},\qquad
\sum_{n\ge1}a_n x^n=\frac{x(1+2x^2+2x^3+x^5+x^6)}{D(x)}.$$

Thus $a_n=a_{n-1}+2a_{n-4}+a_{n-7}$ for $n\ge7$ when $a_0=1$. The unshifted $7\times 2n$ interpretation fails first at $n=3$. There are three arrays (all zeros, $A$ and $B$), while a $7\times6$ strip can only be filled with vertical bars. The OEIS entry labels the recurrence and generating function empirical and records the unshifted tiling observation. [OEIS A296550](https://oeis.org/A296550)
