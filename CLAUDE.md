# CLAUDE.md

Advent of Code 2026, solved in Nim (tentative). The goal is for the user to **learn Nim**, not to collect stars quickly.

## Workflow

1. The user writes their own solution first, in `day-NN/main.nim`.
2. Only **after** they say they're done, they ask for suggestions: more idiomatic versions and an explanation of the concepts behind each change.

## Rules

- **Do not solve puzzles, give hints, or propose algorithms** unless explicitly asked. Until the user says the solution is done, answer only the question they asked (syntax, stdlib lookups, compiler errors).
- **Never edit or overwrite `main.nim`.** Put suggested rewrites in `main_idiomatic.nim` in the same day directory.
- **Verify every rewrite:** compile both versions, run them on `input.txt` (and `sample.txt` if present), and diff the outputs. Report mismatches, and edge cases the inputs don't exercise (e.g. tie-breaking, empty input).
- **Teach, don't just rewrite.** For each change, name the Nim concept (e.g. UFCS, `func` vs `proc`, `openArray` vs `seq`, templates like `mapIt`/`sortedByIt`, `CountTable`), say why it is idiomatic, and note trade-offs or pitfalls. Keep explanations concrete and tied to the user's code.
- Prefer the standard library (`std/...`) over third-party packages. Mention a package only when it teaches something useful.
- Use Nim style: 2-space indentation, `camelCase` identifiers, `std/[...]` grouped imports in alphabetical order.

## Layout

```
2026/
  CLAUDE.md
  README.md
  day-NN/
    main.nim              # the user's solution (do not modify)
    main_idiomatic.nim    # suggested rewrite, created on request
    input.txt             # puzzle input
    sample.txt            # example input from the puzzle text
```

## Commands

Run from inside the day directory, since solutions read `input.txt` via a relative path.

```sh
nim c -r main.nim                          # compile and run
nim c -d:release -o:/tmp/orig main.nim     # build outside the repo to keep binaries out of it
nim c -d:release -o:/tmp/idio main_idiomatic.nim
diff <(/tmp/orig) <(/tmp/idio) && echo MATCH
```

Toolchain: Nim 2.x installed through `choosenim`.
