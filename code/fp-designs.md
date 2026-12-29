# FP design patterns

Design pattern = trick for what the language can't easily write.  
Non-obvious only.  
OCaml. `type tensor = float array`.

## Closure or data?

|                   | New types | Data readable | OOP equivalent                            |
| ----------------- | --------- | ------------- | ----------------------------------------- |
| Closure           | open      | no            | object with private fields and one method |
| Class (OOP)       | open      | yes           | class                                     |
| Variant + `match` | fixed     | yes           | sealed classes                            |

- **Unlimited types, fixed operations:** closure or class.
- **Fixed types, unlimited operations:** data + `match`.
- This trade-off is the *expression problem*.
- Strategy disappears once functions are values. Visitor mostly disappears once you have `match`.

## Escape hatch

Fixed type + `Custom` case = "extensible".  
Visitor = add functions.  
Escape hatch = add objects (mirrored visitor).

```ocaml
type op =
  | Relu
  | Softmax of { dim : int }
  | Custom of { name : string; forward : tensor -> tensor }

let name = function
  | Relu      -> "relu"
  | Softmax _ -> "softmax"
  | Custom c  -> c.name
```

Limit: `Custom` only has the functions in its record.

## Strategy (tagless final)

Strategy = dictionary passing.  
Dictionary = record of functions.  
Open `'r` = each record returns its own type.

```ocaml
type 'r spec = {
  lower : float -> 'r;
  upper : float -> 'r;
  both  : 'r -> 'r -> 'r;
}

let unit_range s = s.both (s.lower 0.0) (s.upper 1.0)

let check = { lower = ...; upper = ...; both = ... }   (* 'r = tensor -> bool *)
let show  = { lower = ...; upper = ...; both = ... }   (* 'r = string *)

unit_range check   (* checks a tensor *)
unit_range show    (* prints the spec *)
```

## Open recursion

`fib self` = `self.fib` in OOP.  
`plain` = the override class.  
`fib plain n` = `plain.fib(n)`.  
`self` = what the inner calls do (log, cache, skip).

```ocaml
let fib self n =
  if n < 2 then n
  else self (n - 1) + self (n - 2)

let rec plain n  = fib plain n
let rec logged n = print_int n; fib logged n
```

## Recursion schemes

`fold` = `accept` + the recursion.  
`num` / `add` / `mul` = visitor branches.  
`eval`, `show_expr` = visitors.  
No recursion = just use `match`.

```ocaml
type expr =
  | Num of int
  | Add of expr * expr
  | Mul of expr * expr

let rec fold ~num ~add ~mul expr =
  let go = fold ~num ~add ~mul in
  match expr with
  | Num n      -> num n
  | Add (a, b) -> add (go a) (go b)     (* children already done *)
  | Mul (a, b) -> mul (go a) (go b)

let eval      = fold ~num:Fun.id ~add:( + ) ~mul:( * )
let show_expr = fold ~num:... ~add:... ~mul:...
```

### Versus open recursion

`fib` = recurse, then add.  
Open recursion = subclass picks how to recurse.  
Fold = subclass picks what happens after.

```ocaml
(* the recursion is fixed, base and combine are open *)
let rec fib_fold ~base ~combine n =
  let go = fib_fold ~base ~combine in
  if n < 2 then base n
  else combine (go (n - 1)) (go (n - 2))

let plain_fold  = fib_fold ~base:Fun.id ~combine:( + )
let count_calls = fib_fold ~base:... ~combine:...
```

## Church encoding

Value = `accept` (the caller passes in the visitor's branches).

```ocaml
let none   = fun ~on_none ~on_some:_ -> on_none
let some x = fun ~on_none:_ ~on_some -> on_some x

(some 3) ~on_none:"empty" ~on_some:string_of_int   (* "3" *)
none     ~on_none:"empty" ~on_some:string_of_int   (* "empty" *)
```

## Defunctionalization

Partial application → data class (so you can print it).  
Captured variables → fields.  
Function body → branch in `apply`.

```ocaml
(* before: closure *)
let clamp low high = fun t -> ...

(* after: data + apply *)
type init =
  | Constant of float
  | Clamp of { low : float; high : float }

let apply init t =
  match init with
  | Constant v          -> ...
  | Clamp { low; high } -> ...
```

Limit: fixed set of cases.

## Free monad

Imperative steps as data (nothing happens until `run`).  
Each step holds the next one (`k`).  
`run` = imperative, done by recursion.

```ocaml
type 'a prog =
  | Done of 'a
  | Say  of string * (unit -> 'a prog)
  | Ask  of string * (string -> 'a prog)

let rec run = function
  | Done x       -> x
  | Say (msg, k) -> print_endline msg; run (k ())
  | Ask (q, k)   -> print_endline q; run (k (read_line ()))
```

## Applicative

Description of a type.  
`let+` = change the value inside.  
`and+` = combine two into one.  
Steps are independent (so you can see them all before running).  
Monad = next step uses the last result (hidden until you run it).

```ocaml
(* option is an applicative *)
let ( let+ ) o f = Option.map f o

let ( and+ ) a b =
  match a, b with
  | Some x, Some y -> Some (x, y)
  | _              -> None

let+ x = Some 1
and+ y = Some 2 in
x + y                (* Some 3 *)
```

## Existential packing

Hides the internal state, keeps some structure open.  
Closure = hides everything (can't see `init`, `update`).  
`'s` only inside the braces = hidden.

```ocaml
type 'i metric =
  | Metric : {
      init    : 's;
      update  : 's -> 'i -> 's;
      compute : 's -> float;
    } -> 'i metric

let mean = Metric { init = (0., 0);       ... }   (* 's = float * int *)
let max_ = Metric { init = neg_infinity;  ... }   (* 's = float *)

let all : float metric list = [ mean; max_ ]      (* different states, one list *)

(* fold can still use what's inside *)
let run_metric (Metric m) xs = m.compute (List.fold_left m.update m.init xs)
```

## Lens

Getter + setter for a nested field.  
FP data is usually simple → not needed.  
Complicated, nested data → use this.  
`set` = copy with one part changed (data is immutable).

```ocaml
type ('s, 'a) lens = { get : 's -> 'a; set : 'a -> 's -> 's }

let compose outer inner = {
  get = (fun s -> inner.get (outer.get s));
  set = (fun a s -> outer.set (inner.set a (outer.get s)) s);
}

let opt = { get = (fun m -> m.opt); set = (fun o m -> { m with opt = o }) }
let lr  = { get = ...; set = ... }

let model_lr = compose opt lr
let m2 = model_lr.set 0.01 m     (* m2.opt.lr = 0.01, m is unchanged *)
```

## Annotated tree

Extra data on every node of a tree (each pass swaps `'a`).  
Same as a generic field on `expr` (to the compiler: same offset, if every `expr` is the same size).

```ocaml
type line = int
type ty = TInt | TFloat

type 'a expr = { ann : 'a; node : 'a node }
and 'a node =
  | Int   of int
  | Float of float
  | Add   of 'a expr * 'a expr

let rec infer (e : line expr) : ty expr =
  match e.node with
  | Int n      -> { ann = TInt;   node = Int n }
  | Float x    -> { ann = TFloat; node = Float x }
  | Add (a, b) ->
    let a = infer a and b = infer b in
    { ann = (if a.ann = b.ann then a.ann else TFloat); node = Add (a, b) }
```
