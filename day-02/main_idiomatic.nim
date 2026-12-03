## Idiomatic rewrite of main.nim. Comments tagged "CHANGED" explain what differs
## from the original solution, and why.

# CHANGED (imports): `math` is new (floorMod) and `strformat` is new (the `&` string
# interpolation used in `parse`). `strutils` is needed for `isEmptyOrWhitespace`/`strip`.
# Nim only imports what you list, so a missing module shows up as "undeclared field".
import std/[algorithm, math, sequtils, strformat, strutils, tables]

type
  Waypoint = enum
    # The order matters for calculating the distance: R-O-Y-G-B-V.
    Red, Orange, Yellow, Green, Blue, Violet

# CHANGED (named constant): the original had `modLimit` buried inside `distance`, and
# part 2 recomputed the same number as `next.distance(next)`. A top-level `const` is
# evaluated at compile time and gives the magic number one name, one definition.
const lap = ord(high(Waypoint)) + 1

func distance(w, other: Waypoint): int =
  ## Steps clockwise from `w` to `other`; staying put costs a full lap.
  # CHANGED (if/else as an expression): in Nim the last expression of a routine is its
  # value, and `if`/`else` is itself an expression, so no `return` is needed. Reserve
  # `return` for genuine early exits.
  if w == other: lap
  # CHANGED (floorMod): Nim's `mod` keeps the sign of the dividend, so it can be
  # negative, which is why the original did `(x mod n + n) mod n`. `floorMod` from
  # std/math always gives a result in 0..<n for a positive divisor: that dance, built in.
  else: floorMod(ord(other) - ord(w), lap)

func parse(c: char): Waypoint =
  case c # CHANGED: no trailing colon after the case subject; `of` branches need one.
  of 'r': Red
  of 'o': Orange
  of 'y': Yellow
  of 'g': Green
  of 'b': Blue
  of 'v': Violet
  # CHANGED (strformat): `&"...{c}"` interpolates the char directly, instead of
  # concatenating with `&`. (`&"..."` interpolates; `fmt"..."` is the raw-string variant.)
  else: raise newException(ValueError, &"Not a valid waypoint: {c}")

func parse(line: string): seq[Waypoint] =
  # CHANGED (mapIt on any iterable): `mapIt` works on anything with an `items` iterator,
  # and a `string` iterates over its chars. The original's `.toSeq` built a throwaway
  # `seq[char]` first. (Overloading `parse` on `char` and `string` is fine; Nim picks by type.)
  line.mapIt(parse(it))

proc parseInput(filename: string): seq[Waypoint] =
  # Stays a `proc` (not `func`) because reading a file is a side effect.
  # CHANGED (small): `not x.isEmptyOrWhitespace` drops the `()` on a no-arg call and
  # inverts the test instead of using `continue`. If no line matches, the implicit
  # `result` (an empty seq) is returned, same as the original.
  for line in lines(filename):
    if not line.isEmptyOrWhitespace:
      return parse(line.strip)

# CHANGED (inferred types): `: seq[Waypoint]` was redundant, since Nim infers it.
# `-Red.distance(it)` replaces `-1 * ...` (the dot binds tighter than unary minus).
# `sortedByIt` only sorts ascending, so negating the key sorts descending.
# It is a `const`, so it runs at compile time; that works because `distance` is a `func`.
# Order: Red first, then the rest counter-clockwise (largest distance from Red first).
const checkOrder = Waypoint.toSeq.sortedByIt(-Red.distance(it))

# CHANGED (func + openArray + result): computation is now a pure `func` that takes data
# and returns a value, instead of a `proc` that reads a file and prints. The compiler
# verifies there are no side effects, and it can be called without any files.
# `openArray[T]` accepts a `seq`, an array or a slice, so the signature doesn't force
# callers to hold a `seq`. `result` is the implicit return variable every routine has,
# which replaces the local `steps` counter and the final return.
func part1(waypoints: openArray[Waypoint]): int =
  var current = Red # CHANGED: `: Waypoint` annotation dropped, it's inferred.
  for next in waypoints:
    result += current.distance(next)
    current = next

func part2(waypoints: openArray[Waypoint]): int =
  # CHANGED (let): the original was `var frequencies`, but it is never mutated. `let`
  # says so and the compiler enforces it.
  let counts = waypoints.toCountTable
  var current = Red
  for next in checkOrder:
    # CHANGED (CountTable default): indexing a CountTable with a missing key returns 0
    # instead of raising, so the `notin` check becomes `freq == 0`. Pitfall: a plain
    # `Table[K, int]` raises KeyError on a missing key, so this only holds for CountTable.
    let freq = counts[next]
    if freq == 0: continue
    # CHANGED: `(freq - 1) * lap` instead of `next.distance(next)`; same value, clearer intent.
    result += current.distance(next) + (freq - 1) * lap
    current = next

# These two procs do the I/O (read file, print). The solving logic above stays pure.
proc runPart1(filename: string) =
  echo "[", filename, "] Part 1: ", part1(parseInput(filename))

proc runPart2(filename: string) =
  echo "[", filename, "] Part 2: ", part2(parseInput(filename))

# Optional here: this file is never imported, so the guard changes nothing.
# It only matters if another module imports this one and shouldn't run the solution.
when isMainModule:
  runPart1("sample-1-1.txt")
  runPart1("sample-1-2.txt")
  runPart1("sample-1-3.txt")
  runPart1("sample-1-4.txt")
  runPart1("input.txt")

  echo "====="

  runPart2("sample-2-1.txt")
  runPart2("sample-2-2.txt")
  runPart2("sample-2-3.txt")
  runPart2("sample-2-4.txt")
  runPart2("input.txt")
