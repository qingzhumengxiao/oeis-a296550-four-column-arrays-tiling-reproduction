# The sharp width threshold for decomposition into seven-vertex wheels

Mark finitely many sites of the triangular lattice. In coordinates $(r,j)$, the six neighbours are $(r,j\pm1)$, $(r-1,j)$, $(r-1,j+1)$, $(r+1,j)$ and $(r+1,j-1)$. Call a marking admissible if every marked site has three or six marked neighbours. All sites outside the given array are unmarked. A **wheel** is one site together with its six neighbours.

**Theorem.** In a strip of at most six columns, every nonempty connected component of an admissible finite marking is a wheel. A seven-by-seven marking already admits a component that is not a wheel.

## A degree-six vertex separates off a wheel

Let $o$ be a marked site of degree six, and write $p_0,\ldots,p_5$ for the six surrounding marked sites in cyclic order. Each $p_i$ has exactly three neighbours in the wheel, namely $o,p_{i-1},p_{i+1}$. If a $p_i$ has any marked neighbour outside this wheel, it must therefore have degree six. In that case the rim site $p_{i+1}$ also has degree six: the two rim sites share a neighbour outside the wheel (in coordinates relative to $o$ this is $p_i+p_{i+1}$), and that neighbour is marked. It supplies a fourth neighbour of $p_{i+1}$. Continuing around the rim shows that one degree-six rim site forces all six.

Suppose two adjacent marked sites have degree six. Apply the preceding argument with either site as centre. Every neighbour of both sites also has degree six. The same conclusion propagates along every marked path from them, so every vertex of their component has all six lattice neighbours in the component. Following a fixed lattice direction would then give infinitely many marked sites. Finiteness excludes this possibility. Consequently all rim sites of any degree-six centre have degree three. Their three neighbours all belong to its wheel, making the wheel an entire component. This part applies at every width.

## A cubic component needs seven columns

Any other component has degree exactly three at every site. Consider such a component, pad its strip to six columns with zeros on the right, and number columns $0,\ldots,5$. We may discard the other components since none of their sites is adjacent to this one. Translate the row index so its highest occupied row is row zero. Write $b_j,c_j,d_j$ for occupancy in rows zero, one and two. Missing rows and out-of-range columns contribute zero.

Take any maximal run of ones in $b$, in columns $s,\ldots,s+\ell-1$. A singleton has no horizontal or upward neighbour and at most two downward ones, so $\ell\ge2$. Its left endpoint has one horizontal neighbour and no upward one, hence $c_{s-1}=c_s=1$. In particular $s\ge1$. The right endpoint similarly requires $c_{s+\ell-2}=c_{s+\ell-1}=1$. Each strict interior column $k=s+1,\ldots,s+\ell-2$ already has two horizontal neighbours, so it requires $c_{k-1}+c_k=1$. Thus the row-one values alternate from $c_s=1$ up to $c_{s+\ell-2}=1$. The $\ell-2$ intervening steps must be even, so $\ell$ is even. This argument also includes the empty sequence of steps when $\ell=2$.

If $\ell=2$, both endpoints force $c_{s-1},c_s,c_{s+1}$ to be marked. Then $(1,s)$ has two horizontal neighbours and two upward neighbours, namely $(0,s)$ and $(0,s+1)$. This contradicts degree three. Every run consequently has even length at least four. Only five columns remain available in row zero, since column zero cannot start a run. The top row therefore has exactly one run, of length four, beginning at $s=1$ or $s=2$.

**Run in columns 1–4.** The endpoint and alternating conditions give
$$c_0=c_1=c_3=c_4=1,\qquad c_2=0.$$
Site $(1,0)$ has just two possible marked neighbours outside row two: $(0,1)$ and $(1,1)$. Its only downward site inside the strip is $(2,0)$, forcing $d_0=1$. But site $(1,1)$ already has the three neighbours $(0,1),(0,2),(1,0)$. Its downward neighbours must be unmarked, including $(2,0)$. This is a contradiction independent of $c_5$.

**Run in columns 2–5.** This time
$$c_1=c_2=c_4=c_5=1,\qquad c_3=0.$$
If $c_0=1$, site $(1,0)$ has no upward neighbour and has at most $(1,1)$ and $(2,0)$ as marked neighbours. Hence $c_0=0$. Site $(1,2)$ already has $(0,2),(0,3),(1,1)$ as neighbours, forcing $d_1=d_2=0$. Site $(1,4)$ likewise has $(0,4),(0,5),(1,5)$, forcing $d_3=d_4=0$. Site $(1,1)$ now has $(0,2)$ and $(1,2)$ marked and must also have $(2,0)$ marked, since $c_0=d_1=0$. But $(2,0)$ itself has at most $(1,1)$ and $(3,0)$ as marked neighbours: $c_0=d_1=0$ and column $-1$ is outside. This again contradicts degree three.

## Sharpness

The following rows describe a seven-by-seven admissible marking. Columns are displayed left to right.

~~~text
0001111
0011011
0100001
1100011
1000010
1101100
1111000
~~~

To see its degrees geometrically, take the hexagonal shell of graph radius three about $(3,3)$ and add the six corner sites of the concentric shell of radius two. The outer shell is an 18-cycle. Each of its six corners is adjacent to its inset corner. The two other sites on each outer side are each adjacent to the nearer inset corner, one on either end. Thus each outer site receives exactly one additional neighbour. Each inset corner meets exactly three outer sites, and no two inset corners are adjacent. The resulting 24 sites are connected and all have degree three. There is no wheel centre.
