"""Direct small-board checks using the six geometric neighbors, no recurrence."""
from functools import lru_cache
import json
from pathlib import Path


def enumerate_boards(height):
    width = 4
    masks = []
    directions = ((-1, 0), (1, 0), (0, -1), (0, 1), (-1, 1), (1, -1))
    for row in range(height):
        for col in range(width):
            mask = 0
            for dr, dc in directions:
                r, c = row + dr, col + dc
                if 0 <= r < height and 0 <= c < width:
                    mask |= 1 << (width*r+c)
            masks.append(mask)
    valid = []
    for board in range(1 << (height*width)):
        pending = board
        while pending:
            lowest = pending & -pending
            i = lowest.bit_length()-1
            if bin(board & masks[i]).count("1") not in (3, 6):
                break
            pending ^= lowest
        else:
            valid.append(["".join(str((board >> (width*r+c)) & 1) for c in range(width))
                          for r in range(height)])
    return valid


def count_tilings(length):
    """Direct rectangle tiling, branching on bars covering its first empty cell."""
    height = 7
    placements = [[] for _ in range(height*length)]
    for row in range(height):
        for col in range(length):
            if col+7 <= length:
                placements[row*length+col].append(sum(1 << (row*length+col+j) for j in range(7)))
            if row+7 <= height:
                placements[row*length+col].append(sum(1 << ((row+j)*length+col) for j in range(7)))
    full = (1 << (height*length))-1

    @lru_cache(None)
    def count(filled):
        if filled == full:
            return 1
        empty = full ^ filled
        first = (empty & -empty).bit_length()-1
        return sum(count(filled | tile) for tile in placements[first] if not (filled & tile))

    return count(0)


def main():
    table = []
    for n in range(6):
        boards = enumerate_boards(n)
        row = {"n": n, "boards_examined": 2**(4*n), "valid_boards": len(boards),
               "tilings_7_by_2n": count_tilings(2*n),
               "tilings_7_by_2n_plus_2": count_tilings(2*n+2)}
        if n == 3:
            row["all_3_by_4_boards_top_to_bottom"] = boards
        assert row["valid_boards"] == row["tilings_7_by_2n_plus_2"]
        table.append(row)
    assert [r["valid_boards"] for r in table] == [1, 1, 1, 3, 5, 7]
    result = json.dumps(table, indent=2)+"\n"
    print(result, end="")


if __name__ == "__main__":
    main()
