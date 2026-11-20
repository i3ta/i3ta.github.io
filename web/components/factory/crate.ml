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
  | Dir.Empty -> (0, 0)

let update_state ~state ~conveyors =
  let valid r c =
    r >= 0
    && r < Array.length conveyors
    && c >= 0
    && c < Array.length conveyors.(r)
    && conveyors.(r).(c) != Dir.Empty
  in
  CoordMap.fold
    (fun (r, c) v acc ->
      if valid r c then
        let dr, dc = conveyor_update conveyors.(r).(c) in
        CoordMap.add (r + dr, c + dc) v acc
      else acc)
    state CoordMap.empty
