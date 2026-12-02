import std/[algorithm, sequtils, strutils, tables]

var freq = initCountTable[int]()
for line in lines("input.txt"):
  freq.inc parseInt(line)

freq.sort()                      # in place, descending by count
let nums = toSeq(freq.keys)      # most frequent first

func product(xs: seq[int]): int = xs.foldl(a * b)

echo "Part 1: ", nums[0 .. 2].product
echo "Part 2: ", nums[^3 .. ^1].product
