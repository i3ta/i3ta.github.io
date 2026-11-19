open Conveyor

module Coord = struct
  type t = int * int

  let compare = Stdlib.compare
end

module CoordMap = Map.Make (Coord)

let conveyor_update = function
  | Dir.LeftRight | Dir.DownRight | Dir.UpRight -> (0, 1)
  | Dir.RightLeft | Dir.DownLeft | Dir.UpLeft -> (0, -1)
  | Dir.UpDown | Dir.LeftDown | Dir.RightDown -> (1, 0)
  | Dir.DownUp | Dir.LeftUp | Dir.RightUp -> (-1, 0)
  | Dir.None -> (0, 0)

let update_state ~state ~conveyors =
  CoordMap.fold
    (fun k v acc ->
      let r, c = k in
      let dr, dc = conveyor_update conveyors.(r).(c) in
      CoordMap.add (r + dr, c + dc) v acc)
    state CoordMap.empty
