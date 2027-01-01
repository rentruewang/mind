# OCaml variants

## Single-constructor variant (newtype pattern)

OCaml: wrap the int. Can't mix IDs, but must unpack and rewrap every time.

```ocaml
type user_id  = User_id of int [@@unboxed]   (* unboxed: same as plain int at runtime, no allocation *)
type order_id = Order_id of int              (* boxed: extra allocation *)

let find_user (User_id id) = Printf.printf "user %d\n" id
let next (User_id id) = User_id (id + 1)   (* unpack, add, rewrap *)

let () = find_user (User_id 1)   (* ok *)
(* find_user (Order_id 1)           compile error *)
(* find_user 1                      compile error *)
(* User_id 1 + Order_id 2           compile error *)
```

Python: subclass the int. No unpacking, but IDs can mix in arithmetic. Type checker only.

```python
class UserId(int): pass
class OrderId(int): pass

def find_user(id: UserId): print(f"user {id}")

find_user(UserId(1))      # ok
find_user(OrderId(1))     # type checker error
UserId(1) + 1             # ok, plain int
UserId(1) + OrderId(2)    # also ok
```

**Operator overloading** hides the unpacking. Written per type. New name, since redefining `+` shadows the int one.

```ocaml
type money = Money of int
let ( +: ) (Money a) (Money b) = Money (a + b)
```

### Alt: `private int`

One-way alias, instead of a variant. Reads as int with `:>`, no unpacking. Create only through the module, so `make` can validate.

```ocaml
module Age : sig
  type t = private int   (* outside: t -> int only *)
  val make : int -> t
  val next : t -> t
end = struct
  type t = int           (* inside: plain int *)
  let make n = if n < 0 then failwith "negative" else n
  let next a = a + 1     (* no unpack, no rewrap *)
end

let a = Age.make 30
let n = (a :> int) + 1   (* ok: t -> int *)
let b = Age.make n       (* int -> t: only via make *)
(* (n :> Age.t)             compile error *)
```

## Keeping variants flexible

Problem: exposed constructors = API, so changing them breaks callers.
No Haskell-style pattern synonyms. Three fixes below.

## Abstract type plus view

Real type hidden, public variant just for matching.
Internals free to change, view is still fixed API.

```ocaml
type shape = Circle of float | Rect of float * float

module Shape : sig
  type t
  val view : t -> shape
  val of_shape : shape -> t
end = struct
  type t = { kind : int; a : float; b : float }
  (* internals change => only update these two *)
  let view s = if s.kind = 0 then Circle s.a else Rect (s.a, s.b)
  let of_shape = function
    | Circle r -> { kind = 0; a = r; b = 0. }
    | Rect (w, h) -> { kind = 1; a = w; b = h }
end

(* Transform here. *)
let area s = match Shape.view s with
  | Circle r -> 3.14 *. r *. r
  | Rect (w, h) -> w *. h
```

`private` types don't fix this: they protect invariants, but still expose the shape.

## Extensible variants

One shared type, anyone can add cases. Same as exceptions.

```ocaml
module A = struct
  type t = ..
  type t += A | B
  (* needs _: must handle D even though it's added by someone else *)
  let f = function A -> "a" | B -> "b" | _ -> "unknown"
end

type A.t += D
let _ = A.f D   (* compiles, returns "unknown" *)
```

## Polymorphic variants

Biggest advantage: tags are open by default. Any tag can be used anywhere, no declaration or import needed. Functions are still closed: they only accept the tags they match (unless `_`).

```ocaml
A.f `A     (* polymorphic: just write the tag, belongs to no module *)
M.f M.A    (* normal variant: constructor belongs to module M *)
```

Types = sets of tags. Ad hoc or named, can combine.

```ocaml
module A = struct
  type t = [ `A | `B ]
  (* with ": t -> string", missed case warns here; without, ad hoc (inferred from cases) *)
  let f : t -> string = function `A -> "a" | `B -> "b"
end

type t2 = [ A.t | `D ]   (* new type, A.t unchanged *)
let f2 : t2 -> string = function
  | `D -> "d"
  | #A.t as x -> A.f x

(* A.f `D   compile error, unless A.f has _ and no closed annotation *)
```

## Polymorphic vs extensible

|                | Polymorphic               | Extensible                |
| -------------- | ------------------------- | ------------------------- |
| Type           | Many sets of tags         | One shared type           |
| Add a case     | New, bigger set           | Same type grows           |
| Existing code  | Unaffected                | May get unknown cases     |
| Unhandled case | Compile error             | `_` or runtime failure    |
| Use when       | Set known where you match | Plugins add unknown cases |

One fixed set: normal variant.
