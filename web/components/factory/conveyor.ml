open! Bonsai_web.Cont

module Dir = struct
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
    | None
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

let component ~dir ~tick ~obj _graph =
  Bonsai.map2 tick obj ~f:(fun tick obj ->
      let ascii =
        match dir with
        | Dir.LeftRight -> conveyor_left_right tick
        | Dir.RightLeft -> conveyor_right_left tick
        | Dir.UpDown -> conveyor_up_down tick
        | Dir.DownUp -> conveyor_down_up tick
        | Dir.LeftDown -> conveyor_left_down tick
        | Dir.DownLeft -> conveyor_down_left tick
        | Dir.RightDown -> conveyor_right_down tick
        | Dir.DownRight -> conveyor_down_right tick
        | Dir.LeftUp -> conveyor_left_up tick
        | Dir.UpLeft -> conveyor_up_left tick
        | Dir.RightUp -> conveyor_right_up tick
        | Dir.UpRight -> conveyor_up_right tick
        | Dir.None -> [ "     "; "     "; "     " ]
      in
      let raw_text = String.concat "\n" ascii in
      let regex = Str.regexp "A" in
      let text =
        match obj with
        | None -> Str.global_substitute regex (fun _ -> " ") raw_text
        | Some o -> Str.global_substitute regex (fun _ -> o) raw_text
      in
      Vdom.Node.pre
        ~attrs:[ Vdom.Attr.class_ "conveyor" ]
        [ Vdom.Node.text text ])
