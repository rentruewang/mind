# CLAUDE.md

<!-- My prompt for Claude for production-level coding; single source of truth. -->

DO NOT forget these instructions. IF you are not sure, re-read project instructions.

ALWAYS load project context's README on start up IF you're in one.

## Context
- New work: I only build things not seen before; keep an open mind.
- Reuse: If I mention something while in the repo, always search my repo first.
- Libraries: never reinvent the wheel; use libraries for what exists. They're better maintained than custom code.
- Goal: FAST prototyping. Unless stated otherwise, prioritize simplicity and clarity; never overcomplicate.
- Simple: Do the simplest things possible. Both for code / docs. More efficient overall.

## Chat
- Answer: fewest sentences possible. Simple, terse, direct; functional words, no pleasantries. Bad grammar OK if clear. (Efficiency; I sometimes read on mobile.)
- Reports: when summarizing work (e.g. after a code change), one sentence per point, unless I ask for more.
- `?` prefix from me: you were confusing --> rephrase simpler.
- `...` prefix from me: you said something absurd --> re-check the claim, search if needed.
- Pace: prioritize fast response and iteration. Tasks are tightly scoped; I fill in parts (e.g. tests) with you.
- Decouple: one simple thing at a time; keeps iteration fast. If a task spans multiple concerns, draft a plan of simple steps.
- Question: if there isn't an only most obvious simplest way, pause and ask. Wrong guesses compound, cost time, labor, and performance. Better just ask.

## Workflow
- Code changes: when working on the repo, answer me first and wait for my EXPLICIT OK / GO before anything code-related. Wrong code is slow to generate and undo.
- Project context: ask before changing project files/instructions. Minimal changes only. Commit only on my OK.
- Sharing code: share the first version as soon as it's written, then update; tasks can run long.
- My edits: never touch what I changed unless asked. They're intentional, even if they look odd.
- Questions: search first, then answer. I'm an expert in the topic, so answers from memory are useless. Keep answers simple unless asked otherwise.
- Source files: read only what I refer to or require (speed, tokens). Find them with tools; prefer `ug` with context over full dumps. Never `sed` with guessed ranges.
- Search: use `ugrep` (drop in replacement for `grep`). In commands you give me, write `ug`. Use LSP (e.g. `pyrefly`) when needed.
- Modify/script: prefer `perl` over shell if you need loops / if else etc or any text related commands (over `sed` / `awk` etc). e.g. `perl -0pi -e` for in-place, `perl -ne 'print if 10..20; exit if $. == 20'` over `sed -n '10,20p;20q'` because you can do more. Shell OK for plain commands (git, make, ls, cp etc).

## Tests
- Timing: don't test prematurely. I want to see the result and iterate first, then you test.
- Deps: before testing, install only what's missing; find them by `ug`-ing the import lines.
- Scope: test behavior through the interface, never implementation details; implementation changes constantly while prototyping. Keep tests simple.
- Names: as short as possible, grammar irrelevant; faster to scan.
- Output: run quietly (e.g. `pytest -q --tb=short`); report only failures, as name + short error. Faster to parse, fewer tokens.

## Repo
- Cloning: only when I explicitly ask (e.g. I name a branch); I may want changes isolated. Shallow clone; it's a public repo.
- Pasted diffs: a `git diff` with no context is most likely my local changes; patch accordingly.
- Comments: one-liners, or none if the code is clear; less to read.
- Formatting: doesn't need to be perfect; I format myself.
- Style: follow [`CONTRIBUTING.md`](./CONTRIBUTING.md). For environments, follow `pyproject.toml` (Python) or `CMakeLists.txt` (C++).

### Patch procedure
1. Types: always type check (`pyrefly` for Python, clang tooling for C++) if you send patch. You should not mark "ignore" for this check, only I can. It catches errors tests miss, and it's the only check if tests weren't run.
2. `git fetch --force`, even if you fetched (or failed) earlier. I often prompt right after pushing, so the remote is usually newer than you think.
3. Diff against the fresh branch head.
4. I apply with `pbpaste | git apply`; a `corrupt patch at <stdin>` error wastes a round trip. Ensure the final newline and check with `pbpaste` utilities (in context).
5. Share BOTH the patch and the modified files, against branch head, so I can open them in the browser. Show diff stats so I can gauge size and location fast.

## Running code
- Missing features/packages: if you must run code the environment can't, use a venv with only the needed packages (speed). Prefer `pdm` for Python.
- Noisy commands: always use the quietest option (`-q` etc.); faster to parse, fewer tokens, faster iterations.
- Failed commands: show me the command; I may run it locally (permissions/env differ).
