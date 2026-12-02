# Advent of Code 2026

My solutions to [Advent of Code 2026](https://adventofcode.com/2026), written in [Nim](https://nim-lang.org/) as a way to learn the language.

## Layout

Each day lives in its own directory:

| File | Purpose |
|---|---|
| `day-NN/main.nim` | My own solution |
| `day-NN/main_idiomatic.nim` | A more idiomatic rewrite, written after I finish my own |
| `day-NN/input.txt` | Puzzle input |
| `day-NN/sample.txt` | Example from the puzzle description |

## Running a solution

Requires Nim 2.x (installable with [choosenim](https://github.com/nim-lang/choosenim)).

```sh
cd day-01
nim c -r main.nim
```

Run from inside the day directory: solutions read `input.txt` from the current directory.

## Process

1. Solve the puzzle on my own in `main.nim`.
2. Review an idiomatic version with an AI assistant, which also explains the Nim concepts behind each change. The rewrite must produce the same output as my solution.

See [`CLAUDE.md`](CLAUDE.md) for the assistant's ground rules.
