proc parseLine(line: string): string =
  line

proc parseInput(filename: string): seq[string] =
  for line in lines(filename):
    result.add parseLine(line)

proc part1(filename: string) =
  let input = parseInput(filename)
  echo "[", filename, "] Part 1: ", input.len

proc part2(filename: string) =
  let input = parseInput(filename)
  echo "[", filename, "] Part 2: ", input.len

when isMainModule:
  part1("sample.txt")
  part1("input.txt")

  echo "====="

  part2("sample.txt")
  part2("input.txt")
