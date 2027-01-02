type 'a lru

val create : int -> 'a lru
val get : int -> 'a lru -> 'a option * 'a lru
val put : int -> 'a -> 'a lru -> 'a lru
