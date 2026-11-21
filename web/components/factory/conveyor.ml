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
    | Empty -> [ "     "; "     "; "     " ]
  in
  let raw_text = String.concat "\n" ascii in
  let children =
    Str.full_split (Str.regexp "A") raw_text
    |> List.map (function
      | Str.Text text -> Vdom.Node.text text
      | Str.Delim _ ->
          Vdom.Node.span
            ~attrs:[ Vdom.Attr.class_ "crate" ]
            [ Vdom.Node.text (Option.value obj ~default:" ") ])
  in
  Vdom.Node.pre ~attrs:[ Vdom.Attr.class_ "conveyor" ] children
