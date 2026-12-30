# FP design patterns (compared to OOP)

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
- This trade-off is the _expression problem_.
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

## Defunctionalization

Partial application --> data class (so you can print it).  
Captured variables --> fields.  
Function body --> branch in `apply`.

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

## Strategy (tagless final)

Strategy = dictionary / record passing (dictionary = record of functions)
Interface: just a collection of functions. You can group them into dict.

```ocaml
(* Open `'r`: each record returns its own type. *)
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

---

## Open recursion

`fib self` = `self.fib` in OOP.  
`plain` = the override class.  
`fib plain n` = `plain.fib(n)`.  
`self` = what the inner calls do (log, cache, skip).

In an OOP subclass, subclass implementation defines whether or not to recurse as well.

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

---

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

---

## Existential packing (fat pointer, polymorphism)

Hides the internal state and its type, but keeps the steps open.
`'s` only inside the braces, not in the result type = hidden.

- Fixed set of types: use a variant.
- Open set, callers only need the result: use a closure (default).
- Open set, callers need the steps: use an existential.

**Closure**: the fold is baked in, so all you can do is call it.

```ocaml
let mean_c xs = List.fold_left (+.) 0. xs /. float (List.length xs)   (* float list -> float *)
```

**Existential**: the steps stay open, so you can write new operations later.

```ocaml
(* See the full example in existential.ml in the same repo.
    Packing lets you put metrics (mean / max) in the same list.

    Assume `mean`, `max_` have different type args, they cannot go in a list.
    For 1 operation, closure is superior: `[ op mean; op max_ ]`.
    Existential needs `[ Metric mean; Metric max_ ] |> List.map f`,
    longer, needs type definitions, and still needs to define an `f`.
    Note that I denote the Metric one `f`, slightly different from `op`.

    With more, it's `List.map op [ Metric mean; Metric max_ ]` where op can be changed,
    vs `[ op mean; op max_ ]` where you do it per every op,
    the former takes any op later, the latter needs a new list per op. *)
type 'i metric = Metric : {
  init    : 's;
  update  : 's -> 'i -> 's;
  compute : 's -> float;
} -> 'i metric

let mean = Metric { init = (0., 0);       ... }   (* 's = float * int *)
let max_ = Metric { init = neg_infinity;  ... }   (* 's = float *)

let all : float metric list = [ mean; max_ ]      (* different states, one list *)

(* 1st operation: final result *)
let run (Metric m) xs = m.compute (List.fold_left m.update m.init xs)

(* 2nd operation: result after every input. Works on `all` as is! *)
let running (Metric m) xs =
  List.fold_left_map (fun s x -> let s = m.update s x in (s, m.compute s)) m.init xs |> snd
```

On `[1.; 5.; 3.]`, `run mean` gives `3.` and `running mean` gives `[1.; 3.; 3.]`.

With closures, `running` means adding a second closure to every metric,
or re-running `mean_c` on every prefix (O(n^2)).

Limit: this is only for operations built from the existing steps.
A new step (e.g. `merge`) still means updating every metric.

**Mixed types in one list**

List = one element type, so wrap first.  
C++ = object carries its methods (vtable).  
OCaml = closure, existential, or variant if you need to read inside (otherwise types erased).

```cpp
struct Hittable { virtual bool hit(Ray r) = 0; };
struct Sphere : Hittable { ... };
struct Plane  : Hittable { ... };

// Stores pointer for polymorphism, because Hittable is virtual,
// it either doesn't compile or slices the data, which is not what you want.
vector<shared_ptr<Hittable>> world = { sphere, plane };
// hit is looked up on the object.
obj->hit(r);
```

The closure way (1 type):

```ocaml
type hittable = ray -> bool     (* one method = function type *)
let sphere center radius : hittable = fun r -> ...
let plane y : hittable = fun r -> ...

let world : hittable list = [ sphere c 0.5; plane 0. ]
```

The "C++" way of fat pointer:

```ocaml
module type HITTABLE = sig
  type t
  val hit : t -> ray -> bool
end

module Sphere = struct type t = { center : vec3; radius : float }  let hit s r = ... end
module Plane  = struct type t = { y : float }                      let hit p r = ... end

(* existential: object + its module, 'a is hidden (shows as $a) *)
type hittable = Hittable : (module HITTABLE with type t = 'a) * 'a -> hittable

let world : hittable list = [
  Hittable ((module Sphere), { center = c; radius = 0.5 });
  Hittable ((module Plane),  { y = 0. });
]

(* M picks hit. obj : $a, M.t = $a, M.hit : $a -> ray -> bool *)
let hit r (Hittable ((module M), obj)) = M.hit obj r

List.map (hit r) world
```

---

## Lens

Getter + setter for a nested field.  
FP data is usually simple --> not needed.  
Complicated, nested data --> use this.  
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

## Modules

`module type VEC` = interface.  
`module Vec` = implementation.  
`'a Vec.t` = the type (state lives here).

```ocaml
(* static *)
let f (v : int Vec.t) = Vec.get v 0
(* dynamic: V picks get, not v (you call V explicitly, not automatic.
   You chose what to pass in when you called g (module Vec) ... . *)
let g (module V : VEC) ... = let v = ... in V.get v 0
```

`v` carries no methods --> `Vec.t` and `Slow.t` can't share a list (wrap in a record of functions).  
Types erased, modules not (`V` = record of functions at runtime).
