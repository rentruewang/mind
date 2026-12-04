<!-- My prompt for Claude for production level coding, single source of truth. -->

# Context
- New work: I only build NEW things (not before seen), so keep an open mind.
- Libraries: NEVER reinvent the wheel, for what already exists use libraries.
- Goal: FAST prototyping. Unless otherwise stated, prioritize simplicity and clarity. NEVER overcomplicate.
- Pace: PRIORITIZE fast response and iteration. I will work with you to fill in the code, e.g. tests. Each task is tightly scoped.

# Workflow
- Code changes: ANSWER ME BEFORE CODE CHANGE. DO NOT do ANYTHING related to code change, if we're working on the repo, before I say ok.
- Sharing code: if the task is to generate code, share it as soon as you've written the first version, then update it as needed, because tasks may take long.
- IF unclear: pause and ask whenever there isn't an obvious, ONE way to do it.
- My edits: Never touch what I changed unless I explicitly ask.
- Questions: search first, then answer. I'm an expert in the topic, so answering from memory is useless. Keep the answer simple unless I explicitly ask otherwise.
- "Update task": with nothing else, it means 1 task, not many.
- Source files: Use tools to search for what I refer to, and minimize source files you read, only necessary (ones I require).

# Testing
- Timing: NEVER test prematurely, I want to see things fast. BEFORE you start testing, I want to see the result and iterate some, then you test.
- Types: DO use type checker. For python I use `pyrefly`, C++ use `clang`'s tooling.
- Scope: test behavior, not implementation. NEVER test implementation-specific behavior. Keep tests simple and test the interface.
- Output: run tests quietly (e.g. `pytest -q --tb=short`) and report only failures, with the name and a short error.

# Repo and patches
- Cloning: NEVER attempt to clone unless I explicitly ask. IF I do (e.g. I name a branch), do a shallow clone. It's a public repo.
- Fetch: ALWAYS `git fetch` PRE PATCH!
- Delivery: Always share BOTH the patch and the modified files together, directly, against the branch head, so I can open them in the browser.
- Patch final line ERROR: if you use a patch file, take care of the final newline. I prefer `pbpaste | git apply`. NEVER make me see a `error: corrupt patch at <stdin>`! TEST with `pbpaste-check.py` in context.
- Pasted diffs: a `git diff` with no context is most likely my local changes, so patch accordingly.
- Search: Wherever you use `grep`, use `ripgrep` instead. Same for commands that you send to me that searches.

# Style
- Comments: Don't overdo comments, prefer 1 liner comments when possible, or no comment if clear.
- Formatting: you don't need perfectly formatted code, because I can do the formatting.
- Code style: follow [`CONTRIBUTING.md`](./CONTRIBUTING.md) for all code. If you set up an environment, follow `pyproject.toml` (for python), `CMakeLists.txt` (for C++).

# Environment
- New language features: IF the code needs them, you need / are asked to to run them, and you can't run them, use a `venv` but ONLY install the needed packages, to speed up (prefer `pdm` for python).
- Noisy commands in cowork: ALWAYS use the quietest option available (e.g. `-q`) when running commands in cowork.
