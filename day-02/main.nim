import std/[algorithm, sequtils, strutils, tables]

type
  Waypoint = enum
    # The order matters for calculating the distance. These need to be defined as R-O-Y-G-B-V
    Red, Orange, Yellow, Green, Blue, Violet

func distance(w, other: Waypoint): int =
  const modLimit = ord(high(Waypoint)) + 1
  if w == other:
    return modLimit
  let signedOffsetFromOther = (ord(other) - ord(w)) mod modLimit
  (signedOffsetFromOther + modLimit) mod modLimit

func parse(c: char): Waypoint =
  case c:
  of 'r': Red
  of 'o': Orange
  of 'y': Yellow
  of 'g': Green
  of 'b': Blue
  of 'v': Violet
  else: raise newException(ValueError, "Not a valid waypoint: " & c)

func parse(line: string): seq[Waypoint] =
  line.toSeq.mapIt(parse(it))

proc parseInput(filename: string): seq[Waypoint] =
  for line in lines(filename):
    if line.isEmptyOrWhitespace(): continue
    return parse(line.strip())

proc part1(filename: string) =
  let waypoints = parseInput(filename)
  
  var current: Waypoint = Red
  var steps = 0
  for next in waypoints:
    steps += current.distance(next)
    current = next

  echo "[", filename, "] Part 1: ", steps

proc part2(filename: string) =
  let waypoints = parseInput(filename)
  
  var frequencies = waypoints.toCountTable  
  const checkOrder: seq[Waypoint] = Waypoint.toSeq.sortedByIt(-1 * Red.distance(it))

  var current = Waypoint.Red
  var steps = 0
  for next in checkOrder:
    if next notin frequencies: continue
    let freq = frequencies[next]
    steps += current.distance(next) + (freq - 1) * next.distance(next)
    current = next

  echo "[", filename, "] Part 2: ", steps


part1("sample-1-1.txt")
part1("sample-1-2.txt")
part1("sample-1-3.txt")
part1("sample-1-4.txt")
part1("input.txt")

echo "====="

part2("sample-2-1.txt")
part2("sample-2-2.txt")
part2("sample-2-3.txt")
part2("sample-2-4.txt")
part2("input.txt")