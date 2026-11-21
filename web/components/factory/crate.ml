open Conveyor

module Coord = struct
  type t = int * int

  let compare = Stdlib.compare
end

module CoordMap = Map.Make (Coord)

let conveyor_update = function
  | Out.LeftRight | Out.DownRight | Out.UpRight -> (0, 1)
  | Out.RightLeft | Out.DownLeft | Out.UpLeft -> (0, -1)
  | Out.UpDown | Out.LeftDown | Out.RightDown -> (1, 0)
  | Out.DownUp | Out.LeftUp | Out.RightUp -> (-1, 0)
  | Out.Empty -> (0, 0)

let update_state ~state ~conveyors =
  let valid r c =
    r >= 0
    && r < Array.length conveyors
    && c >= 0
    && c < Array.length conveyors.(r)
    && conveyors.(r).(c) != Out.Empty
  in
  CoordMap.fold
    (fun (r, c) v acc ->
      if valid r c then
        let dr, dc = conveyor_update conveyors.(r).(c) in
        CoordMap.add (r + dr, c + dc) v acc
      else acc)
    state CoordMap.empty
