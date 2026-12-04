"""Independent, standard-library checks of the two-shape bijection."""
import json


SHAPES = ((6,7,3),(12,14,6))
TABLE = {(0,0):{0,6,12}, (3,0):{0,6,12}, (6,0):{0,6,12},
         (0,6):{7}, (0,12):{14}, (3,12):{14}, (6,7):{3},
         (12,14):{6}, (7,3):{0,12}, (14,6):{0}}
OFFSETS = ((0,1),(0,-1),(1,0),(-1,0),(1,-1),(-1,1))


def row_valid(a,b,c):
    for j in range(4):
        if b & (1<<j):
            bits=((row>>k)&1 for row,k in ((a,j),(a,j+1),(b,j-1),
                                          (b,j+1),(c,j),(c,j-1)) if 0<=k<4)
            if sum(bits) not in (3,6):
                return False
    return True


def verify_table():
    for (a,b),expected in TABLE.items():
        result={c for c in range(16) if row_valid(a,b,c)
                and any(row_valid(b,c,d) for d in range(16))}
        assert result==expected
        assert all((b,c) in TABLE for c in result)


def literal_arrays(n):
    neighbors=[]
    for i in range(n):
        for j in range(4):
            adjacent=[(i+di,j+dj) for di,dj in OFFSETS
                      if 0<=i+di<n and 0<=j+dj<4]
            neighbors.append(sum(1<<(4*r+c) for r,c in adjacent))
    def valid(word):
        remaining=word
        while remaining:
            b=remaining&-remaining
            if bin(word&neighbors[b.bit_length()-1]).count("1") not in (3,6):
                return False
            remaining-=b
        return True
    return {w for w in range(1<<(4*n)) if valid(w)}


def encode(n,starts):
    rows=[0]*n
    for s in starts:
        r,kind=divmod(s,2)
        assert 0<=r<=n-3 and not any(rows[r:r+3])
        rows[r:r+3]=SHAPES[kind]
    return sum(value<<(4*j) for j,value in enumerate(rows))


def strip_tilings(width):
    # Enumerate literal cell coverings without assuming a one-dimensional
    # decomposition. The first uncovered cell must start its bar.
    full=(1<<(7*width))-1
    def visit(bits,horizontal):
        if bits==full:
            starts=sorted({column for row,column in horizontal})
            assert set(horizontal)=={(row,column) for column in starts for row in range(7)}
            yield tuple(starts)
            return
        first=(full^bits) & -(full^bits)
        row,col=divmod(first.bit_length()-1,width)
        if row==0:
            vertical=sum(1<<(r*width+col) for r in range(7))
            if not bits & vertical:
                yield from visit(bits|vertical,horizontal)
        if col+7<=width:
            mask=127<<(row*width+col)
            if not bits & mask:
                yield from visit(bits|mask,horizontal+[(row,col)])
    return list(visit(0,[]))


def main():
    verify_table()
    counts=[]
    for n in range(6):
        words=literal_arrays(n)
        tilings=strip_tilings(2*n+2)
        image={encode(n,starts) for starts in tilings}
        assert len(image)==len(tilings) and words==image
        counts.append(len(words))
    assert counts==[1,1,1,3,5,7] and len(strip_tilings(6))==1
    print(json.dumps({"table_states":len(TABLE),"literal_array_max_height":5,
                      "literal_array_masks_examined":sum(16**n for n in range(6)),
                      "literal_complete_tiling_counts":counts,"unshifted_width_6_tilings":1}))


if __name__=="__main__":
    main()
