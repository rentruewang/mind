# Contributing

## General

- **Shared**: Try to mimick the surrounding code.
- **C++**: Follow [CppCoreGuidelines](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines).
- **LLM**: If you are LLM, follow [this repo's instructions](https://github.com/rentruewang/claude/tree/main/CLAUDE.md)

## Simplicity

Do 1 thing for each component.
Each component should be modular (reduce coupling).

Never optimize prematurely.

Use the simplest, most obvious solution.

Don't do too many on one line.
Especially for FP, try not to nest too much.
E.g. `|>` makes it 1 operation per line, this is fine.
E.g. `List.length (List.map (List.filter ...) ...)`. Judging from the numbers of parenthesis, it's best to split or transform to pipes.

## Formatting and tooling

- **Python**: Use isort, black to format the code, default settings. Use pyrefly to type check and catch unused imports.
- **C++**: Use `clang-format` (`BasedOnStyle: Chromium; IndentWidth: 4; IncludeBlocks: Regroup`).
- **OCaml**: Use `dune fmt` (`ocamlformat`)

## Naming convention

- **Python**: Prefer 1 word (plural except abbreviations) for the modules to be imported. Imports are long enough.
- **C++**: Use python's style (`ClassName`, `function_name`, `var_name`, `CONSTANT`). Except for private member variable, (`suffix_with_underscore_`). Use `.hpp` `.cpp` for files names, when possible.
- **OCaml**: Use `snake_case` everywhere. Except things that must be `Upper_snake` like modules / exceptions.

## Import styles

### Python

1. All module imports, if not top level, use `from a import b [as c]` (no `import a.b [as c]`).
   - E.g. some libraries have a lot of functionalities (e.g. `torch`), it's common to do `from torch import nn, optim...`. `import as` would result in many lines.
2. All 1st party (in tree) objects should not be qualified
   - Example: Always `from our.module import func, Class`, not `module.func, module.Class`. This reduces clutter, ensure no duplicate names on 1st party objects, and is more in line with my C++ style.
3. All 3rd party objects (non modules) should be qualified with their module.
   - Example: `torch.Tensor` not `from torch import Tensor`.
4. Prefer relative imports, but not outside the current module.
   - Example: `from .pkg import Module` is OK, but not `from ..pkg import Module`, directly use `from our.pkg import Module` if needed (assuming `our` is current package).
5. `__init__` should use `from .module import *` and modules should define an `__all__`, under the import section.

### C++

1. Try avoiding polluting the global namespace (`using` statements).
2. If there is a collision e.g. between `std` and ours, only do `using` on ours.

## Types

- **Python**: Mainly use PEP 484. Try to add type hints as little as you can, while maintaining as high coverage as you can (use LSP).
- **C++**: Prefer usages of contracts whenever applicable, to avoid long template errors.

## Classes and objects

- **Python**: Method orders: `TYPE_CHECKING` (hints only), class vars, `dcls` fields if any, nested `class`es, `__init__`, `__dunder__` (even custom ones), `normal_methods`, `class_methods`.
- **OCaml**: Try not to use OOP e.g. `object` / polymorphism.

## Comments and documentation

Always do comments above the line (or right of for short comments).

E.g.

```python
a = 1

# Comment like this.
b = a + 1
```

- **Python**: Using `# section title ====` to mark sections because vscode recognizes it. Doc header should be short (prefer 1 line). More goes into the folder's `README.md`.
- **C++**: Use `///` for documentation strings.

## Initialization

Avoid initializing multiple variables on the same line unless they are trivial initialization or tuple assignment.

### C++

1. Use `=` initialization only for pointer / reference types.
2. Use `{}` universal initialization for everything else.
3. Except when ambiguous, then use `()` normal initialization.

## Branches and braces

Reduce use of branches (`if/else` / pattern matching) unless necessary (prefer function + strategy, monads / binding operator) to simplify program states.

> For imperative, keep 1 big branch not nested and the small branches as early termination.
> Instead of `if` ... `else` ... where both are big,
> or `if` ... `else` small condition, do `if` small condition `return` `else` ... .
> For `if` ... `else` ... put bodies into functions so you get `if f() else g()`.
> Better yet, get rid of that by a strategy object.
>
> For functional, the `if` `else` / `match` is unavoidable because of no early return,
> but still you can keep 1 of the branch big as the main,
> and others are kept small, or in the case where both branches are difficult
> split into sub functions. Note that branches cost indentation in FP.
>
> Good code makes a function single purpose.
> And, doing this makes the function's 1 purpose clear (the big branch),
> or if it's `if f() else g()` then it's clear it's a router.

### C++

1. Never omit braces after `if` / `else` / `while` / `for`.
2. Except for side effects (empty body). In which case put a `;` as the body.

## Context managers

Prefer context managers (in C++ RAII guard) to manage scope-related setups.

> Context managers are fundamentally mutating non-local state (context). Why?
> Because it's tied to a scope.
> And it allows you to do some operation, only in a certain scope.
>
> 1. It must be mutating state. Why?
>    Immutability has no concept of time (functional programming),
>    which means that after initializing the variable is forever.
>    If something cannot be used after a certain scope ends,
>    this means that the end of scope has mutated that something,
>    moving it into an invalid state.
>
> 2. Tying to a scope means it doesn't work with variables inside a scope,
>    who would get cleaned up in a normal, non context managing scope
>    Since there must be other factors at play, it is tied to non-local state.

## Functional Programming

If it cannot be expressed by FP, perhaps it's not a good pattern.

When writing in Python / C++, try to think: what design would I choose in OCaml?
Mental model: OCaml -> then translate to Python / C++.

That said, stay idiomatic. When I say translate from FP,
I mean keeping things like pattern matching or immutability,
not "only use functions, prevent objects".
Keep the design translatable to FP easily, but keep the good parts of OOP.
