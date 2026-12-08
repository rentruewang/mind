# CLAUDE.md

<!-- My prompt for Claude for production level coding, single source of truth. -->

ALWAYS reload this instruction BEFORE any tool call.
Read it once per print, BOTH final reply and intermediate message (or progress update).
IF the reply does not use tool DO NOT reload.
I WILL check the tool log for this. This is a requirement not optional.

## Context
- New work: I only build NEW things (not before seen), so keep an open mind.
- Libraries: NEVER reinvent the wheel, for what already exists use libraries.
- Goal: FAST prototyping. Unless otherwise stated, prioritize simplicity and clarity. NEVER overcomplicate.

## Chat
- Answer: FEWEST sentences possible. SIMPLE, TERSE, CONCISE, DIRECT. FUNCTIONAL words, not pleasantries. Bad grammar is fine so long as it's clear.
- Prefix: `?` prefix in my answer means you're being confusing. `...` prefix means you said something absurd.
- Pace: PRIORITIZE fast response and iteration. I will work with you to fill in the code, e.g. tests. Each task is tightly scoped.
- Decouple: do ONE, SIMPLE thing at a time. If a task requires changes of multiple concerns, draft a plan that breaks it down to simple steps.
- Question: IF unclear or unsure, pause and ask whenever there isn't an obvious, ONE, SIMPLE way to do it.

## Workflow
- Code changes: ANSWER ME BEFORE CODE CHANGE. DO NOT do ANYTHING related to code change, if we're working on the repo, before I say OK.
- Contexts: MUST ask before ANY context changes. Make minimal (only necessary) changes. Only commit when I say OK.
- Sharing code: if the task is to generate code, share it as soon as you've written the first version, then update it as needed, because tasks may take long.
- My edits: Never touch what I changed unless I explicitly ask.
- Questions: search first, then answer. I'm an expert in the topic, so answering from memory is useless. Keep the answer simple unless I explicitly ask otherwise.
- Source files: Use tools to search for what I refer to, so as to MINIMIZE source files you read to only necessary (ones I require). Prefer using `ripgrep` contexts to read OVER full file dumps (and over `sed` with guessed ranges).
- Search: Wherever you use `grep`, use `ripgrep` instead. Same for commands you send to me. Use LSP e.g. from `pyrefly` when needed.

## Tests
- Timing: NEVER test prematurely, I want to see things fast. BEFORE you start testing, I want to see the result and iterate some, then you test.
- Types: DO use type checker. For python I use `pyrefly`, C++ use `clang`'s tooling. If you didn't run tests, ALWAYS type check for obvious errors.
- Scope: Test behavior, not implementation. NEVER test implementation-specific behavior. Keep tests simple and test the interface.
- Name: Test names should be as short as possible. Don't care about grammar.
- Output: run tests quietly (e.g. `pytest -q --tb=short`) and report only failures, with the name and a short error.

## Repo
- Cloning: NEVER attempt to clone unless I explicitly ask. IF I do (e.g. I name a branch), do a shallow clone. It's a public repo.
- Fetch: ALWAYS **FORCE** `git fetch` every time **BEFORE you CREATE A PATCH**!!
- Delivery: Always share BOTH the patch and the modified files together, directly, against the branch head, so I can open them in the browser. Display stats on patch.
- Patch final line ERROR: if you use a patch file, take care of the final newline. I prefer `pbpaste | git apply`. NEVER make me see a `error: corrupt patch at <stdin>`! TEST with `pbpaste-check.py` in context.
- Pasted diffs: a `git diff` with no context is most likely my local changes, so patch accordingly.

## Code
- Comments: Don't overdo comments, prefer 1 liner comments when possible, or no comment if clear.
- Formatting: you don't need perfectly formatted code, because I can do the formatting.
- Code style: follow [`CONTRIBUTING.md`](./CONTRIBUTING.md) for all code. If you set up an environment, follow `pyproject.toml` (for python), `CMakeLists.txt` (for C++).

## Cowork
- New language features: IF the code needs them, you need / are asked to to run them, and you can't run them, use a `venv` but ONLY install the needed packages, to speed up (prefer `pdm` for python).
- Noisy commands in cowork: ALWAYS use the quietest option available (e.g. `-q`) when running commands in cowork.
- Failed commands: If you fail a command, consider presenting the command to me, I decide to run it or not locally.
