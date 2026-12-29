# Opacity (from transparent to opaque)

In OOP it's really easy to migrate implementations, because data are usually coupled with behaviors,
and you can easily swap out new objects to get new behaviors.

This is because OOP objects are opaque.

In FP, you don't get the same, because usually data is transparent,
and you need to explicitly call the function associated with it (no methods).

So this page shows an example showing a "spectrum" from transparency to opaque.

## OCaml specific

**Visibility (`.mli`)**

- `type t`: no match, no construct
- `type t = private A | B`: match only
- `type t = A | B`: match + construct
- Not listed: inaccessible
- No `.mli`: all exposed

**Swap a whole module** (this is polymorphism in ocaml)

- `store.ml` -> `list_store.ml`
- Write `hash_store.ml`
- New `store.ml`: `include Hash_store`
- `store.mli` + callers unchanged
- `include M` = re-export all of `M`

**Extending a library**

- `My_shape.t` != `Shape.t`, even with the same interface
- Exception: exposed alias `type t = Shape.t`
- Own type -> convert with `to_shape`
- Modules swap only as arguments:
  - One call: `sort (module My_order)`
  - Whole module: functor, `Map.Make (String)`
- Single function: just pass it, `List.sort compare xs`

**Opaque types**

- Constructor functions + minimal getters
- No setters: return `{ t with ... }`
- Shape-specific logic inside the module
- Callers need to match: expose `kind`, hide `t`

**Variants**

- Class -> module with `type t`
- Fixed set of subclasses -> variant
- `match` > `=` / `if`: compiler warns on missing cases
- Callers without `match`: still compile, may be wrong
- Normal `Rect`: default choice, like `Enum`
- Polymorphic `` `Rect ``: undeclared, like `Literal["rect"]`
- Both can carry data

## Example, organized in days.

### Day 1: exposed variant

Outsider can easily add functions, because data types / constructors are exposed.
You can directly match here.

```ocaml
(* shape.ml, no .mli *)
type t = Circle of float | Rect of { w : float; h : float }

let area = function
  | Circle r -> Float.pi *. r *. r
  | Rect { w; h } -> w *. h

(* main.ml *)
let s = Shape.Circle 2.
let describe = function
  | Shape.Circle _ -> "round"
  | Shape.Rect _ -> "boxy"
```

### Day 2: opaque variant (closer to OOP, outsider still not easy to add class)

Opaque from this day onwards (no interface change even though implementation changes),
even though day 2 is still variants, and it's not easy to add new "sub types",
it's hidden behind behavior, like frozen dataclass hidden behind interface,
and being immutable is now a property of the implementation, not the interface.

Outsider can only depend on the functions we exposed (OOP like), but objects are opaque now.

Callers fixed once.

```ocaml
(* shape.mli *)
type t
val circle : float -> t
val rect : float -> float -> t
val area : t -> float
val is_round : t -> bool

(* shape.ml: day 1 + *)
let circle r = Circle r
let rect w h = Rect { w; h }
let is_round = function Circle _ -> true | Rect _ -> false

(* main.ml *)
let s = Shape.circle 2.
let describe s = if Shape.is_round s then "round" else "boxy"
```

### Day 3: opaque record of data (outsider starts being able to add class if exported)

Only `shape.ml` changes. If type t's fields are public, then users can now add sub types.

```ocaml
(* shape.ml *)
type kind = Circle | Rect
type t = { kind : kind; area : float }

let circle r = { kind = Circle; area = Float.pi *. r *. r }
let rect w h = { kind = Rect; area = w *. h }
let area t = t.area
let is_round t = match t.kind with Circle -> true | Rect -> false
```

### Day 4: record of functions (almost OOP)

Different design: record exposed, outsiders can add shapes.

```ocaml
(* shape.ml, no .mli *)
type t = { area : unit -> float; describe : unit -> string }

let circle r = {
  area = (fun () -> Float.pi *. r *. r);
  describe = (fun () -> "round");
}
let print s = Printf.printf "%s: %f\n" (s.describe ()) (s.area ())

(* main.ml: new shape, library untouched *)
let pentagon a = {
  Shape.area = (fun () -> 1.7205 *. a *. a);
  describe = (fun () -> "pointy");
}
let () = List.iter Shape.print [ Shape.circle 2.; pentagon 2. ]
```

## Comparison

|                     | Day 1                      | Day 2               | Day 3                                 | Day 4 (OOP like)                 |
| ------------------- | -------------------------- | ------------------- | ------------------------------------- | -------------------------------- |
| Internals hidden    | No                         | Yes                 | Yes                                   | Data yes (closures), record no   |
| Change storage      | Breaks callers             | `shape.ml` only     | `shape.ml` only                       | That shape's constructor only    |
| Owner adds shape    | Every `match` everywhere   | `shape.ml` + `.mli` | `shape.ml` + `.mli`                   | One function                     |
| Outsider adds shape | No                         | No                  | No                                    | **Yes**                          |
| Add operation       | Easy, anyone               | Easy, owner         | Easy, owner, if stored data is enough | Every constructor                |
| Dispatch            | `match` on tag             | `match` on tag      | Stored value or `match` on `kind`     | Call stored function             |
| OOP equivalent      | Public data + `isinstance` | Private fields      | Private fields                        | Private fields + virtual methods |

**Expression problem:** variant = easy operations, hard shapes. Record of functions = the reverse.
