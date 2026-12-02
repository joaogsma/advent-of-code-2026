import std/[tables, algorithm, sequtils]
import std/strutils

var frequencies = initCountTable[int]()

for line in lines("input.txt"):
    let num: int = parseInt(line)
    frequencies.inc(num)

var sorted = toSeq(frequencies.pairs)
sorted.sort(proc(a, b: (int, int)): int = cmp(a[1], b[1]))

# ===== Part 1 =====
var part1Result: int = 1
for x in sorted[^3 .. ^1]:
    part1Result *= x[0]

# ===== Part 2 =====
var part2Result: int = 1
for x in sorted[0 ..< 3]:
    part2Result *= x[0]

echo "Part 1: ", part1Result
echo "Part 2: ", part2Result