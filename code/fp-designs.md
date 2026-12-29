# FP design patterns

Design patterns = extend where langauge itself cannot easily write.

Non-obvious ones only. A pattern here is a trick for something the language doesn't give you directly. Examples are in OCaml, with `type tensor = float array`.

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

## 1. Escape hatch

A fixed type with one `Custom` case, to make it "extensible". It's the visitor pattern mirrored: visitor lets you add new functions where that isn't easy, this lets you add new objects where that isn't easy.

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

*Limit:* a custom op only supports the functions in its record.

## 2. Strategy (tagless final)

Just strategy, also known as dictionary passing: pass in a record of functions.

```ocaml
type 'r spec = {
  lower : float -> 'r;
  upper : float -> 'r;
  both  : 'r -> 'r -> 'r;
}

let unit_range s = s.both (s.lower 0.0) (s.upper 1.0)

let check = {
  lower = (fun lo t -> Array.for_all (fun x -> x >= lo) t);
  upper = (fun hi t -> Array.for_all (fun x -> x <= hi) t);
  both  = (fun a b t -> a t && b t);
}

let show = {
  lower = Printf.sprintf "x >= %g";
  upper = Printf.sprintf "x <= %g";
  both  = Printf.sprintf "(%s & %s)";
}

let _ = unit_range check [| 0.5 |]   (* true *)
let _ = unit_range show              (* "(x >= 0 & x <= 1)" *)
```

*Note:* `'r` is open, so each record can return a different type.

## 3. Open recursion

`self` in `fib self` is `self.fib` in OOP. If `plain` is an override, `plain.fib(n)` is `fib plain n`.

```ocaml
let fib self n =
  if n < 2 then n
  else self (n - 1) + self (n - 2)

let rec plain n  = fib plain n
let rec logged n = print_int n; fib logged n
```

`fib` itself isn't recursive. `self` decides what the inner calls do, so you can log, cache or skip them.

## 4. Recursion schemes

It's a visitor, but it's only useful because `fold` already defines the recursion. Otherwise just use `match`, it's easier and better.

```ocaml
type expr =
  | Num of int
  | Add of expr * expr
  | Mul of expr * expr

let rec fold ~num ~add ~mul expr =
  let go = fold ~num ~add ~mul in
  match expr with
  | Num n      -> num n
  | Add (a, b) -> add (go a) (go b)
  | Mul (a, b) -> mul (go a) (go b)

let eval = fold
  ~num:(fun n -> n)
  ~add:(fun a b -> a + b)
  ~mul:(fun a b -> a * b)

let show_expr = fold
  ~num:string_of_int
  ~add:(fun a b -> "(" ^ a ^ " + " ^ b ^ ")")
  ~mul:(fun a b -> "(" ^ a ^ " * " ^ b ^ ")")
```

`fold` is the `accept`, `num` / `add` / `mul` are the branches, and `eval` is a visitor. By the time a branch runs, its children are already finished results.

### How it connects to open recursion

These two are close relatives. `fib` does two things: recurse, then add. Each pattern opens up a different half.

```ocaml
(* open recursion: the recursive call is open, the + is fixed *)
let fib self n =
  if n < 2 then n
  else self (n - 1) + self (n - 2)

(* fold style: the recursion is fixed, what happens after it is open *)
let rec fib_fold ~base ~combine n =
  let go = fib_fold ~base ~combine in
  if n < 2 then base n
  else combine (go (n - 1)) (go (n - 2))

let plain_fold  = fib_fold ~base:(fun n -> n) ~combine:(fun a b -> a + b)
let count_calls = fib_fold ~base:(fun _ -> 1) ~combine:(fun a b -> 1 + a + b)
```

In OOP terms:
- **Open recursion:** the subclass defines whether and how to recurse.
- **Fold:** the subclass defines the extra processing after the recursion.

## 5. Defunctionalization

Transforming a partial application into a data class, so we can print it.

```ocaml
(* before *)
let clamp low high = fun t -> Array.map (fun x -> min high (max low x)) t

(* after *)
type init =
  | Constant of float
  | Clamp of { low : float; high : float }

let apply init t =
  match init with
  | Constant v          -> Array.map (fun _ -> v) t
  | Clamp { low; high } -> Array.map (fun x -> min high (max low x)) t
```

*Limit:* only works for a fixed set of cases.

## 6. Church encoding

It's an `accept`: the caller passes in the branches, which are the visitor.

```ocaml
let none   = fun ~on_none ~on_some:_ -> on_none
let some x = fun ~on_none:_ ~on_some -> on_some x

let _ = (some 3) ~on_none:"empty" ~on_some:string_of_int   (* "3" *)
let _ = none     ~on_none:"empty" ~on_some:string_of_int   (* "empty" *)
```

## 7. Free monad

A way of implementing imperative programming: the steps are data, and nothing happens until you run them.

```ocaml
type 'a prog =
  | Done of 'a
  | Say  of string * (unit -> 'a prog)
  | Ask  of string * (string -> 'a prog)

let greet =
  Ask ("Name?", fun name ->
  Say ("Hi " ^ name, fun () ->
  Done (String.length name)))

let rec run = function                    (* for real *)
  | Done x       -> x
  | Say (msg, k) -> print_endline msg; run (k ())
  | Ask (q, k)   -> print_endline q; run (k (read_line ()))

let rec test answer = function            (* fake input *)
  | Done x     -> x
  | Say (_, k) -> test answer (k ())
  | Ask (_, k) -> test answer (k answer)
```

## 8. Applicative

A description of a type: you can change the value inside, and you can combine two into one. Use it when the steps don't depend on each other, so you can see them all before running.

```ocaml
type 'a term = { names : string list; run : (string -> string) -> 'a }

let arg name = { names = [ name ]; run = (fun env -> env name) }

let return x = { names = []; run = (fun _ -> x) }           (* wrap a plain value *)

let ( let+ ) t f =                                          (* change the value inside *)
  { names = t.names; run = (fun env -> f (t.run env)) }

let ( and+ ) a b = {                                        (* combine two into one *)
  names = a.names @ b.names;
  run   = (fun env -> (a.run env, b.run env));
}

let full_name =
  let+ first = arg "first"
  and+ last  = arg "last" in
  first ^ " " ^ last

let _ = full_name.names    (* ["first"; "last"], nothing ran *)
```

*Example:* `option` is an applicative too. With its own `let+` and `and+`, `let+ x = Some 1 and+ y = Some 2 in x + y` gives `Some 3`, and `None` if either is missing.

*Versus a monad:* in a monad, the next step can use the last result, so it's hidden until you run it. `term` can't be a monad, because it couldn't list the names of a step that doesn't exist yet.

## 9. Existential packing

A way of hiding the internal state while keeping some of its structure open. You can easily do this with a closure, but then you can't see `init` and `update`.

```ocaml
type 'i metric =
  | Metric : {
      init    : 's;
      update  : 's -> 'i -> 's;
      compute : 's -> float;
    } -> 'i metric                        (* 's is hidden *)

let mean = Metric {
  init    = (0., 0);
  update  = (fun (sum, n) x -> (sum +. x, n + 1));
  compute = (fun (sum, n) -> sum /. float n);
}

let max_ = Metric {
  init    = neg_infinity;
  update  = Float.max;
  compute = Fun.id;
}

let all : float metric list = [ mean; max_ ]   (* different states, one list *)

let run_metric (Metric m) xs = m.compute (List.fold_left m.update m.init xs)
```

## 10. Zipper

Nodes only store children, so you carry the parent along as you go down. Same idea as the LeetCode water problem (trapping rain water): you pass in the previously computed state.

```ocaml
type tree = Leaf | Node of tree * int * tree

type step =
  | Went_left  of int * tree     (* parent value, right sibling *)
  | Went_right of tree * int     (* left sibling, parent value *)

type zipper = { focus : tree; path : step list }

let left z =
  match z.focus with
  | Node (l, v, r) -> { focus = l; path = Went_left (v, r) :: z.path }
  | Leaf           -> z

let up z =
  match z.path with
  | Went_left (v, r) :: rest  -> { focus = Node (z.focus, v, r); path = rest }
  | Went_right (l, v) :: rest -> { focus = Node (l, v, z.focus); path = rest }
  | []                        -> z
```

*Difference:* the water problem only carries a summary (the highest wall so far). The zipper carries enough to go back up and rebuild.

## 11. Lens

A getter/setter pair for a nested field, where set returns a copy with one part changed. Data in functional programming is usually simple, so this is a way to interact with it.

```ocaml
type ('s, 'a) lens = { get : 's -> 'a; set : 'a -> 's -> 's }

let compose outer inner = {
  get = (fun s -> inner.get (outer.get s));
  set = (fun a s -> outer.set (inner.set a (outer.get s)) s);
}

type opt   = { lr : float }
type model = { name : string; opt : opt }

let opt = { get = (fun m -> m.opt); set = (fun o m -> { m with opt = o }) }
let lr  = { get = (fun o -> o.lr);  set = (fun x _ -> { lr = x }) }

let model_lr = compose opt lr
let m  = { name = "net"; opt = { lr = 0.1 } }
let m2 = model_lr.set 0.01 m     (* a new model, m is unchanged *)
```

## 12. Annotated tree (small note)

Just a way to put data on a tree. The annotation can sit outside or inside the expression:

```ocaml
type 'a outside = { ann : 'a; node : 'a node } and 'a node = Lit of int | Plus of 'a outside * 'a outside
type 'a inside  = Lit_in of 'a * int | Plus_in of 'a * 'a inside * 'a inside
```

To the compiler there's basically no difference: it's the same data at different offsets.
