(* Copyright (c) RenChu Wang - All Rights Reserved *)

module type Ord = sig
  type t

  val compare : t -> t -> int
end

type 'a sorter = (module Ord with type t = 'a) -> 'a list -> 'a list
