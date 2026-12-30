# FP vs OOP

## Style

Insturctions are imperative, hence, I will focus on FP because it's the less "natural".

### FP's interesting properties

I think in general imperative programming is much more greedy, maintaining a state in your mind, and keep executing eagerly. Functional programming on the other hand operates on the abstraction of functions. It's lazy in nature and can enable optimization.

Furthermore, FP favors data structures like linked lists and trees, where it's a node / data pattern rather than hashmaps / arrays, where data is grouped together and acting like a unit. This is because immutability makes it s.t. you need to create rather than mutate, making a wholistic data structure like array expensive to change.

Assumes call stack is free. Because linked lists are built more often than arrays,
you have to do a "foldr" pattern where you recurse to the bottom then reconstruct,
to make linked list construction fast (appending to tail is O(n)).
This includes process head :: recurse tail which is implicitly a foldr of process ::.
Therefore the computation order is often the opposite.

Lists are more like loops than a piece of data you store,
because you cannot access it in O(1) anyways.
It's quite interesting that when taking in a list, FP's mindset doesn't think about the whole list,
but because what you really only have is a node, you think of how you travese the node structure and keeping the loop invariant.

Because of the immutability constraints, FP is very constrainted compared to imperative.
And since it translates to imperative under the hood, imperative is more "powerful",
whereas FP is cleaner due to being less flexible.

### OOP

Oop restrict access to data (encapsulation). Fp restrict mutation / allow easy composition of computation, to quote some random strangers:

> Oop makes core understandable by encapsulating moving parts, and fp makes code understandable by minimizing moving parts. Moving parts = mutating states.

Now this is not to say that FP has no side effects, things like: time, space, energy are inherent to all programs, but FP aims to abstract it away.

## What to abstract and represent

In OOP data is hidden, and functions are exposed (as interface)
In FP, functions are hidden, but data need to be exposed (as interface)
In fp, instructions are implicit (using input dependency to constrain executing order)

In FP, a side effect can be thought of as taking state as input and returning additional updated state.

OOP is about coupling different functions together into a single abstraction

## Expression problem (visitor pattern)

See this amazing [link](https://craftinginterpreters.com/representing-code.html) to see how visitor pattern in OOP simulates FP.

!!! info

   What crafting interpreter said:
   Think of (class, method) as row / column in a table.
   Then adding a subclass = add 1 row (easy for OOP).
   Then adding a method = add 1 column (easy for FP).
   Visitor pattern = a fixed column that you can fill.
   In FP you add row by type class (dictionary passing).

## Simulate OOP in FP; how to migrate a codebase?

1. Make the code mostly immutable. Try not to use polymorphism that inherits data -> FP works best.
2. Variant of known types + a Custom constructor (you can read inside variants not closures).
3. Dictionary passing for strategy pattern / interface.
4. Single function interface -> just a function type.

Note that dictionary can be created by a `let f a b c = ...` where a b c are `__init__`.

## Type information at runtime

FP often erases the type info at runtime, because there is no point carrying the type info.
OOP gets it for free, because the methods require a vtable, so you can get those for free.
For FP, a lot of functions are generic, so carrying info makes no sense.

In OOP, switching an implementation is thus easy (every object has the choice).
In FP, a "method" call is _explicit_ e.g. `Hashtbl.find` is not opaque.

## What each is good at

Since purest FP doesn't have the notion of time,
it has no side effects and mutation,
so it favors creation,
which makes big data structures difficult,
so it favors small data structures,
so it doesn't work well with adding new things,
because each implementation is simple in nature.

Since OOP is just normal programming,
it goes into the other direction,
and had to do encapsulation and access control to keep development sane.

> FP is good at adding new transformation at a fixed set of things,
> OOP is good at adding new thing for a fixed set of transformations.

## Good code in each

I feel like good = simple. Easy to understand, elegant, minimizing information exchange unless absolutely necessary (modular).

Compared to each other

- OOP relaxes:

  Mutation. Sometimes good and simplest OOP code use this, and can mutate global state. (Contexts, command line parser, global variables etc).
  Easy polymorphism. This means objects can be as complicated as possible. This means you can write libraries that capture only high level business logic.

- FP relaxes:

  Places where you can use the functions. This means instead of if-else, you can use function pointers and don't hard code the decision boundary.
  Relation between objects. This means you can use them however you like, each are going to be isolated for the most part.

## FP keeps the code simple / elegant

OOP: easy to add objects, difficult to add functions.
--> A base function is usually be very abstract, and you add implementations by adding objects.
--> Functions are few but abstract and big (bigger than FP) and generic, and many implementations.
Note that here abstract means "working with different data".

FP: passing in and directly calling different functions is idiomatic.
--> 1 data need to work with many functions (to keep functions simple), writing new function and passing in is common.
--> Data are simple but many functions.
--> If data are complex, very few functions can be used on it.
--> Usually no bundled interface, just functions on plain data.
--> Downside: difficult to add variants, since every `match` must be updated.
Note that here abstract means "working with different functions".

## FP's bad code is more visible.

FP's good code is ugly enough :), it's bad code is apparent,
because complicated branching logic shows up in the syntax itself,
state passing is explicit because no hidden mutable state you can use,
and you can't easily bundle too much behavior in 1 function because syntax suffer.

Though it's precisely this reason it makes certain things very ugly,
like memoization is pretty much impossible to do without turning function IO in Haskell. (MemoTrie exists I know but it's complicated solution compared to hashmap).
This is why OCaml is better because it's practical (imperative) when needed.

FP also punishes you for premature optimization. Because it's less flexible,
if you made a wrong assumption early on you regret it a lot later in fixing it.
Where imperative code often allows you to comment specific lines out and "switch" implementation,
FP you have no such flexibility (because of **abstraction** and **branches**).

## FP vs OOP abstraction

FP abstracts functions and OOP abstracts objects (duh!)
OOP -> interface hiding behavior
FP -> function takes complex functions as parameters.
Who picks the implementation: the object in OOP, the caller in FP.

Both are tag + data: OOP groups code by tag, FP groups code by function.

## Problem with FP (sum types)

!!! note

   This is not wrong, but sum types, when it's not abused, is very nice.
   But it gets abused a decent bit in Haskell (esp. GHC).

I personally feel that immutability aspect of FP is very nice,
but sum types (tagged union)... they make code easy to write but difficult to verify.
Hurts readability (too much branching).

Let me explain.

Stemming from the fact that FP favors working with smaller data types,
sum types are added (smaller kinds, switching over a few cases).

In FP languages like haskell, sum types are very easy to write and very expressive,
making abusing this very easy (not to say I don't love it for writing, just reading).
Lots of code does `data rec = a | b | c | ...`.

This has the following downside:

1. Too easy to depend on specific data (kind of leaky).
   Lacking **cohesion** between different members of the sum types is quite common.
   If OOP wants to emulate the same style, polymorphism + visitor pattern is required,
   forcing the items in the "sum types" to behave commonly.
2. Too many code paths (many transformations on **specific** things).
   Now you need to verify the product of input -> output kinds of code paths.
   And since output type might also be defined **adhoc**, they lack clear cohesion.
   It's simply more complex, from what I have seen.
3. Worse intermediate representation (too low level).
   Due to how flexible the sum type is, a lot of times intermediate representation is defined as sum type.
   Due to how restricted / weak OOP compares, the intermediate would be designed to be much simpler and abstract.
   As an added bonus, OOP has fewer methods (vs FP, as OOP is better at adding instances) as well!
   So less complexity overall for the intermediate types.
   Without a cohesive theme for those types, you need to verify many code paths, rather than one (more abstract) code path.
   Having to verify each individual, more concrete, code path, rather than a single path where you can verify symbolically / with mock data types.
4. Coupled with the fact that compared to OOP,
   FP "methods" can be anywhere in the library, possibly in another file,
   making it quite difficult to find.
   More functional also means that it's more concise, where a function takes up physically less space than a statement, and syntax highlight.

OOP's methods are part of their contracts (objects are the main cast),
and FP's data types are part of the contracts (functions are the main cast).

This means that usually better OOP design (simpler) has fewer methods,
and better FP design (simpler) has fewer data types.

> This means that compilers are usually FP's killer application.

... According to some strangers on stack overflow.

## Examples to demonstrate FP's problem

I did take a look at GHC's implementation, but I notice that,
in a lot of the sum types, the data types are one time use (only 1-2 functions operate on them),
and there are more members in the sum types than there are functions,
and then `case` is used in those functions liberally (just if-elses essentially),
which have the problems mentioned above.
This means it might have been clearer written in an OOP fashion.

Scala I think did a very good job of mixing. When I was reading spark's source code (specifically the sql compiler part), I noticed that even though a lot of matching take place in the code, the intermediate representation is alwasy to some very well defined / used types like `SparkPlan`, probably due to Scala's OOP support.

## No inheritance

FP modules have no parent class, so there's no implicit reuse through `super()`. Data operations are reused explicitly: redefine them in each module, or `include` them.

```ocaml
module Account = struct
  type t = { id : int; balance : float }
  let deposit x a = { a with balance = a.balance +. x }
  let withdraw x a = { a with balance = a.balance -. x }
end

module Savings = struct
  include Account                       (* explicit reuse *)
  let withdraw x a =                    (* no overdraft *)
    if x > a.balance then invalid_arg "insufficient funds"
    else Account.withdraw x a           (* not super() *)
end

module Checking = struct
  include Account
  let overdraft = 500.
  let withdraw x a =                    (* overdraft up to 500 *)
    if x > a.balance +. overdraft then invalid_arg "over limit"
    else Account.withdraw x a
end
```
