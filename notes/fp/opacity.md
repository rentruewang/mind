# Opacity (from transparent to opaque to module)

In OOP it's really easy to migrate implementations, because data are usually coupled with behaviors,
and you can easily swap out new objects to get new behaviors.

This is because OOP objects are opaque.

In FP, you don't get the same, because usually data is transparent,
and you need to explicitly call the function associated with it (no methods).

So this page shows an example showing a "spectrum" from transparency to opaque,
then finally to `module`, the official way of polymorphism.

!!! note

    FP can afford to be more transparent because of no mutable state.
    This means you don't need to restrict access because users can't damage your data.

!!! tip

    To myself:

    As an OOP programming new to FP, even though I use frozen dataclasses often,
    right now I "instinctively" hide behavior behind functions (both init & behavior),
    when writing new codebases, because I anticipate changes and want to be flexible.

    This is not needed.

    An `Init x` constructor is essentially same as `init x`, so doing the latter
    only makes you do one extra (clunkier) line when you can do the previous.

    I do random big refactors just becauase I don't like the names anyways,
    this is not worse that that. Things can always be changed later. Relax.
    I also do changes from fields --> properties / functions often,
    hiding a field from a variant is no different than that.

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

- Gives up on exposing data: hidden in closures, functions only (see [closure or data section](./designs.md))
- Need `r`? expose a function, e.g. `radius : unit -> float option`
- Can mix in one list

### Day 5: one module per shape (polymorphic)

Under the hood this is dictionary passing.

Like day 4, but data is separate and keeps its type.
OCaml modules take over the role of both Python's file modules and classes.

```ocaml
module type SHAPE = sig
  type t
  val area : t -> float
  val describe : t -> string
end

module Circle = struct
  type t = { r : float }
  let area c = Float.pi *. c.r *. c.r
  let describe _ = "round"
end

module Rect = struct
  type t = { w : float; h : float }
  let area r = r.w *. r.h
  let describe _ = "boxy"
end

let print (type a) (module S : SHAPE with type t = a) (s : a) =
  Printf.printf "%s: %f\n" (S.describe s) (S.area s)

let c = { Circle.r = 2. }
let r = { Rect.w = 3.; h = 4. }
let () = print (module Circle) c; print (module Rect) r
let w = r.Rect.w   (* extras still accessible *)
```

- `Circle` / `Rect` don't mention `: SHAPE` (duck typing, checked at compile time). If they did, fields / extras would be hidden outside. To hide, better put it in the `.mli`: still accessible inside the file, hidden outside.

- Like a fat pointer: data + its functions
- Module = record of functions (+ types, compile time only)
- Outsider adds a shape: write a new module, library untouched
- `{ Rect.w = 3.; ... }` is nothing special: inside `Rect` it's just `w`,
  outside it needs the module prefix (same as `Rect.area`)

**Why `type t` must stay abstract in `SHAPE`**

Assume `SHAPE` has `type t = { r : float }`, and `Rect` has `type t = { r : float; h : float }`:

- `print` fails first, even for `Circle`: `SHAPE with type t = a` needs an abstract `t`, specific record is not arbitrary `a`.
- `Rect` no longer matches `SHAPE`: a record in a signature means **exactly** these fields, so `h` is an error.
  Extra items are fine for modules (OOP), not for records (FP)

**Compared to OOP**

`module` = both file and class.

A module in python is essentially an object that is polymorphic (`__all__` is the interface).

An OCaml `module` is essentially a class object in python,
functions in it are like methods, but only called on the class,
it's like `Class.method(obj, *args, **kwargs)` in python (think `List.map`).

Here: `Shape` (defined by `shape.ml`) is the file module (`shape.py`), and `Circle` / `Rect` map to classes (`shape.Circle, shape.Rect`).
Since in OCaml modules are both file and classes, you can have a `circle.ml` / `rect.ml` defining `t` `area` `describe` each.

!!! note

    `__init__` gets translated to `classmethod` constructor.

**Mixing in one list**: modules can go in one list, because modules are polymorphic, and `t` is hidden by `: SHAPE`,
since `t` is erased at runtime, and no contract saying how others can access.

```ocaml
(* modules: functions only, add `val data : t` to SHAPE to carry data *)
let modules = [ (module Circle : SHAPE); (module Rect : SHAPE) ]

(* day 4 style record + data: cast to any first, but Any means no recover data. *)
type 'a shape = { area : 'a -> float; data : 'a }
type any = Any : 'a shape -> any
let shapes = [ Any { area = Circle.area; data = c }; Any { area = Rect.area; data = r } ]
```

This is **existential packing**: `'a` is hidden, only `packed` is left (see the section in [designs](./designs.md)).

Circle and rect are erased, but both are pointers, and pointers have a fixed size, so it's the same offset.
The compiler verifies it's correct for every type placeholder `'a`, so it's allowed.

!!! note

    This is a fat pointer.

```ocaml
(* fat pointer: module + data *)
type packed = Packed : { m : (module SHAPE with type t = 'a); data : 'a } -> packed
let packs = [ Packed { m = (module Circle); data = c }; Packed { m = (module Rect); data = r } ]
let area (Packed { m = (module S); data }) = S.area data
```

**Dispatch**

- `Rect.area r`: static, function known by name
- `S.area s`: dynamic, function read from the module
- Generic function = one compiled copy, types checked then erased (like Java)
- No monomorphization (one copy per type, like Rust / C++)

## Fixed data vs fixed behavior

- OOP interface: fixes the **behavior**, data can vary
  - `Rect` can have extra public `w`, `h` and still be a `Shape`
- FP function reading record fields: fixes the **data**
  - Extra fields = different type, compile error
  - Fields are read by position, so the layout must be known

```ocaml
type shape = { area : float; describe : string }
type rect = { area : float; describe : string; w : float; h : float }

let print (s : shape) = print_endline s.describe
let r : rect = { area = 12.; describe = "boxy"; w = 3.; h = 4. }
let () = print r   (* Error: r has type rect, expected shape *)
```

To let data vary:

- Hide the data (day 4)
- Pass data and functions separately (day 5)
- Composition: shape inside, extras outside

```ocaml
type shape = { area : float; describe : string }
type rect = { shape : shape; w : float; h : float }

let print (s : shape) = print_endline s.describe
let r = { shape = { area = 12.; describe = "boxy" }; w = 3.; h = 4. }
let () = print r.shape   (* explicit "upcast" *)
let w = r.w              (* extras *)
```

## Comparison

|                     | Day 1                      | Day 2               | Day 3                                 | Day 4 (OOP like)                 | Day 5 (modules, OOP's class objects)       |
| ------------------- | -------------------------- | ------------------- | ------------------------------------- | -------------------------------- | ------------------------------------------ |
| Internals hidden    | No                         | Yes                 | Yes                                   | Data yes (closures), record no   | Optional (`type t` opaque or not)          |
| Change storage      | Breaks callers             | `shape.ml` only     | `shape.ml` only                       | That shape's constructor only    | That shape's module only, if opaque        |
| Owner adds shape    | Every `match` everywhere   | `shape.ml` + `.mli` | `shape.ml` + `.mli`                   | One function                     | One module                                 |
| Outsider adds shape | No                         | No                  | No                                    | **Yes**                          | **Yes**                                    |
| Add operation       | Easy, anyone               | Easy, owner         | Easy, owner, if stored data is enough | Every constructor                | `SHAPE` + every module                     |
| Dispatch            | `match` on tag             | `match` on tag      | Stored value or `match` on `kind`     | Call stored function             | Call function from passed module           |
| OOP equivalent      | Public data + `isinstance` | Private fields      | Private fields                        | Private fields + virtual methods | Interface + static methods, data passed in |
| Extras accessible   | Yes, by `match`            | No                  | No                                    | No                               | Yes                                        |
| Mix in one list     | Yes                        | Yes                 | Yes                                   | Yes                              | Only if packed                             |

**Expression problem:** variant = easy operations, hard shapes. Record of functions = the reverse.
