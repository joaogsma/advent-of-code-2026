---
name: next-day
description: Start the next Advent of Code day — creates day-NN/ with main.nim boilerplate and empty sample.txt and input.txt. Use when the user says "next day", "start day N", or invokes /next-day.
argument-hint: "[day number]"
disable-model-invocation: true
allowed-tools: Bash(ls *), Bash(mkdir *), Bash(touch *), Bash(cp *)
---

# next-day

Scaffold a new Advent of Code day in the repo root (`2026/`).

## Steps

1. Determine the day number `N`:
   - If an argument was given, use it. It must be an integer from 1 to 25; otherwise stop and tell the user.
   - If not, list `day-*` directories in the repo root and use the highest number plus one (or 1 if none exist).
2. Zero-pad to two digits: `NN`, e.g. `03`.
3. If `day-NN/` already exists, **stop and report it**. Never overwrite anything.
4. Create `day-NN/` and put these in it:
   - `main.nim` — copy of [assets/main.nim](assets/main.nim), unchanged
   - `sample.txt` — empty
   - `input.txt` — empty
5. Tell the user the folder was created and that the three files are ready for them to fill in.

## Rules

- Do **not** populate `sample.txt` or `input.txt`, and do not fetch puzzle data. The user fills those in.
- Do **not** add solution logic, hints, or algorithms to `main.nim`; the template is stubs only (see the project `CLAUDE.md`).
- Do not compile or run anything; the empty input files would make the template fail.
- If the puzzle later needs different samples per part, the user renames them (e.g. `sample-1.txt` / `sample-2.txt`) and edits the calls themselves.
