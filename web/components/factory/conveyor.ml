open! Bonsai_web.Cont

module Out = struct
  type t =
    | UpDown
    | DownUp
    | LeftRight
    | RightLeft
    | LeftDown
    | LeftUp
    | RightDown
    | RightUp
    | UpLeft
    | UpRight
    | DownLeft
    | DownRight
    | Empty
    | UpDownRight
    | LeftDownRight
end

let conveyor_up_down tick =
  let step = tick / 5 mod 3 in
  match step with
  | 0 -> [ "┃ A ┃"; "┣ ⌄ ┫"; "┃   ┃" ]
  | 1 -> [ "┃   ┃"; "┃ A ┃"; "┣ ⌄ ┫" ]
  | 2 -> [ "┣ ⌄ ┫"; "┃   ┃"; "┃ A ┃" ]
  | _ -> []

let conveyor_left_right tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "━━┳━━"; "A ›  "; "━━┻━━" ]
  | 1 -> [ "━━━┳━"; " A › "; "━━━┻━" ]
  | 2 -> [ "━━━━┳"; "  A ›"; "━━━━┻" ]
  | 3 -> [ "┳━━━━"; "›  A "; "┻━━━━" ]
  | 4 -> [ "━┳━━━"; " ›  A"; "━┻━━━" ]
  | _ -> []

let conveyor_left_down tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "━━┳━┓"; "A › ┃"; "╋   ┃" ]
  | 1 -> [ "━━━━┓"; " A⌄ ┫"; "┳   ┃" ]
  | 2 -> [ "━━━━┓"; "  A ┃"; "┳ ⌄ ┫" ]
  | 3 -> [ "┳━━━┓"; "›   ┃"; "┫ A ┃" ]
  | 4 -> [ "━┳━━┓"; " ›  ┃"; "┫ A ┃" ]
  | _ -> []

let conveyor_right_down tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "┏━┳━━"; "┃ ‹ A"; "┃   ╋" ]
  | 1 -> [ "┏━━━━"; "┣ ⌄A "; "┃   ┳" ]
  | 2 -> [ "┏━━━━"; "┃ A  "; "┣ ⌄ ┳" ]
  | 3 -> [ "┏━━━┳"; "┃   ‹"; "┃ A ┣" ]
  | 4 -> [ "┏━━┳━"; "┃  ‹ "; "┃ A ┣" ]
  | _ -> []

let conveyor_left_up tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "╋   ┃"; "A › ┃"; "━━┻━┛" ]
  | 1 -> [ "┻   ┃"; " A⌃ ┫"; "━━━━┛" ]
  | 2 -> [ "┻ ⌃ ┫"; "  A ┃"; "━━━━┛" ]
  | 3 -> [ "┫ A ┃"; "›   ┃"; "┻━━━┛" ]
  | 4 -> [ "┫ A ┃"; " ›  ┃"; "━┻━━┛" ]
  | _ -> []

let conveyor_right_up tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "┃   ╋"; "┃ ‹ A"; "┗━┻━━" ]
  | 1 -> [ "┃   ┻"; "┣ ⌃A "; "┗━━━━" ]
  | 2 -> [ "┣ ⌃ ┻"; "┃ A  "; "┗━━━━" ]
  | 3 -> [ "┃ A ┣"; "┃   ‹"; "┗━━━┻" ]
  | 4 -> [ "┃ A ┣"; "┃  ‹ "; "┗━━┻━" ]
  | _ -> []

let conveyor_down_up tick =
  let step = tick / 5 mod 3 in
  match step with
  | 0 -> [ "┃   ┃"; "┣ ⌃ ┫"; "┃ A ┃" ]
  | 1 -> [ "┣ ⌃ ┫"; "┃ A ┃"; "┃   ┃" ]
  | 2 -> [ "┃ A ┃"; "┃   ┃"; "┣ ⌃ ┫" ]
  | _ -> []

let conveyor_right_left tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "━━┳━━"; "  ‹ A"; "━━┻━━" ]
  | 1 -> [ "━┳━━━"; " ‹ A "; "━┻━━━" ]
  | 2 -> [ "┳━━━━"; "‹ A  "; "┻━━━━" ]
  | 3 -> [ "━━━━┳"; " A  ‹"; "━━━━┻" ]
  | 4 -> [ "━━━┳━"; "A  ‹ "; "━━━┻━" ]
  | _ -> []

let conveyor_down_left tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "━━┳━┓"; "  ‹ ┃"; "╋ A ┃" ]
  | 1 -> [ "━┳━━┓"; " ‹  ┃"; "┫ A ┃" ]
  | 2 -> [ "┳━━━┓"; "‹ A ┃"; "┫   ┃" ]
  | 3 -> [ "━━━━┓"; " A  ┃"; "┳ ⌃ ┫" ]
  | 4 -> [ "━━━━┓"; "A ⌃ ┫"; "┳   ┃" ]
  | _ -> []

let conveyor_down_right tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "┏━┳━━"; "┃ ›  "; "┃ A ╋" ]
  | 1 -> [ "┏━━┳━"; "┃  › "; "┃ A ┣" ]
  | 2 -> [ "┏━━━┳"; "┃ A ›"; "┃   ┣" ]
  | 3 -> [ "┏━━━━"; "┃  A "; "┣ ⌃ ┳" ]
  | 4 -> [ "┏━━━━"; "┣ ⌃ A"; "┃   ┳" ]
  | _ -> []

let conveyor_up_left tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "╋ A ┃"; "  ‹ ┃"; "━━┻━┛" ]
  | 1 -> [ "┫ A ┃"; " ‹  ┃"; "━┻━━┛" ]
  | 2 -> [ "┫   ┃"; "‹ A ┃"; "┻━━━┛" ]
  | 3 -> [ "┻ ⌄ ┫"; " A  ┃"; "━━━━┛" ]
  | 4 -> [ "┻   ┃"; "A ⌄ ┫"; "━━━━┛" ]
  | _ -> []

let conveyor_up_right tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "┃ A ╋"; "┃ ›  "; "┗━┻━━" ]
  | 1 -> [ "┃ A ┣"; "┃  › "; "┗━━┻━" ]
  | 2 -> [ "┃   ┣"; "┃ A ›"; "┗━━━┻" ]
  | 3 -> [ "┣ ⌄ ┻"; "┃  A "; "┗━━━━" ]
  | 4 -> [ "┃   ┻"; "┣ ⌄ A"; "┗━━━━" ]
  | _ -> []

let conveyor_up_down_right tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "┃ A ┗"; "┣ ›  "; "┃   ┏" ]
  | 1 -> [ "┃ A ┗"; "┣ ⌄› "; "┃   ┏" ]
  | 2 -> [ "┃   ┣"; "┃ A ›"; "┣ ⌄ ╋" ]
  | 3 -> [ "┣ ⌄ ┻"; "┃  A "; "┃ A ┏" ]
  | 4 -> [ "┣ ⌄ ┻"; "┃   A"; "┃ A ┏" ]
  | _ -> []

let conveyor_left_down_right tick =
  let step = tick / 3 mod 5 in
  match step with
  | 0 -> [ "━━┳━━"; "A ›  "; "┓   ┏" ]
  | 1 -> [ "━━━┳━"; " A⌄› "; "┓   ┳" ]
  | 2 -> [ "━━━━┳"; "  A ›"; "┳ ⌄ ╋" ]
  | 3 -> [ "┳━━━━"; "›  A "; "┫ A ┃" ]
  | 4 -> [ "━┳━━━"; " ›  A"; "┓ A ┃" ]
  | _ -> []

let crate_placeholder = Str.regexp "A"
let conveyor_attrs = [ Vdom.Attr.class_ "conveyor" ]
let crate_attrs = [ Vdom.Attr.class_ "crate" ]
let empty_tile = Vdom.Node.pre ~attrs:conveyor_attrs []

let render ~dir ~tick ~obj =
  let ascii =
    match dir with
    | Out.LeftRight -> conveyor_left_right tick
    | Out.RightLeft -> conveyor_right_left tick
    | Out.UpDown -> conveyor_up_down tick
    | Out.DownUp -> conveyor_down_up tick
    | Out.LeftDown -> conveyor_left_down tick
    | Out.DownLeft -> conveyor_down_left tick
    | Out.RightDown -> conveyor_right_down tick
    | Out.DownRight -> conveyor_down_right tick
    | Out.LeftUp -> conveyor_left_up tick
    | Out.UpLeft -> conveyor_up_left tick
    | Out.RightUp -> conveyor_right_up tick
    | Out.UpRight -> conveyor_up_right tick
    | Out.UpDownRight -> conveyor_up_down_right tick
    | Out.LeftDownRight -> conveyor_left_down_right tick
    | Empty -> [ "     "; "     "; "     " ]
  in
  let raw_text = String.concat "\n" ascii in
  let children =
    Str.full_split crate_placeholder raw_text
    |> List.map (function
      | Str.Text text -> Vdom.Node.text text
      | Str.Delim _ ->
          Vdom.Node.span ~attrs:crate_attrs
            [ Vdom.Node.text (Option.value obj ~default:" ") ])
  in
  Vdom.Node.pre ~attrs:conveyor_attrs children

(* There are only twelve belt shapes and fifteen ticks per animation cycle.
   Cache nodes without crates; the shared nodes have no state or DOM hooks. *)
let empty_tiles = Hashtbl.create 180

let component ~dir ~tick ~obj _graph =
  match (dir, obj) with
  | Out.Empty, _ -> empty_tile
  | _, Some _ -> render ~dir ~tick ~obj
  | _, None -> (
      let key = (dir, tick mod 15) in
      match Hashtbl.find_opt empty_tiles key with
      | Some node -> node
      | None ->
          let node = render ~dir ~tick ~obj in
          Hashtbl.add empty_tiles key node;
          node)
