open Conveyor.Out

let rec get_free_cell ~free ~reached =
  let rows = Array.length free in
  let cols = Array.length free.(0) in
  let r = Random.int rows in
  let c = Random.int cols in
  if (not free.(r).(c)) || reached.(r).(c) then get_free_cell ~free ~reached
  else (r, c)

let random_direction () =
  let all = [| (-1, 0); (1, 0); (0, -1); (0, 1) |] in
  all.(Random.int (Array.length all))

let rec pop_until ~stack ~tbl ~el =
  if Stack.top stack <> el then (
    let removed = Stack.pop stack in
    Hashtbl.remove tbl removed;
    pop_until ~stack ~tbl ~el)

let rec extend_path ~free ~reached ~path ~in_path =
  let is_valid r c =
    let rows = Array.length free in
    let cols = Array.length free.(0) in
    r >= 0 && r < rows && c >= 0 && c < cols && free.(r).(c)
  in
  let r, c = Stack.top path in
  let dr, dc = random_direction () in
  let nr, nc = (r + dr, c + dc) in
  if is_valid nr nc then (
    let el = (nr, nc) in
    if Hashtbl.mem in_path el then pop_until ~stack:path ~tbl:in_path ~el
    else (
      Stack.push el path;
      Hashtbl.add in_path el ());
    if reached.(nr).(nc) then Stack.fold (fun acc x -> x :: acc) [] path
    else extend_path ~free ~reached ~path ~in_path)
  else extend_path ~free ~reached ~path ~in_path

let generate_path ~free ~reached =
  let r, c = get_free_cell ~free ~reached in
  let path = Stack.create () in
  Stack.push (r, c) path;
  let in_path = Hashtbl.create 0 in
  Hashtbl.add in_path (r, c) ();
  extend_path ~free ~reached ~path ~in_path

type direction = Up | Down | Left | Right

let ( -: ) (x1, y1) (x2, y2) = (x1 - x2, y1 - y2)

let move_dir cur next =
  match next -: cur with
  | 1, 0 -> Down
  | -1, 0 -> Up
  | 0, 1 -> Right
  | 0, -1 -> Left
  | _ -> failwith "Not a valid direction"

let arr_like arr value =
  Array.map (fun row -> Array.make (Array.length row) value) arr

let rec add_edges tree = function
  | cur :: (next :: _ as rest) ->
      let r, c = cur in
      tree.(r).(c) <- move_dir cur next :: tree.(r).(c);
      add_edges tree rest
  | _ -> tree

let fill_map ~free ~reached =
  let tree = arr_like free [] in
  let rec fill () =
    if free <> reached then (
      let path = generate_path ~free ~reached in
      List.iter (fun (r, c) -> reached.(r).(c) <- true) path;
      ignore (add_edges tree path);
      fill ())
  in
  fill ();
  tree

let generate_tree ~free =
  let reached = arr_like free false in
  let visited = arr_like free false in
  (* Seed each connected region so a random walk always has a tree to reach. *)
  Array.iteri
    (fun r row ->
      Array.iteri
        (fun c available ->
          if available && not visited.(r).(c) then (
            reached.(r).(c) <- true;
            let pending = Stack.create () in
            visited.(r).(c) <- true;
            Stack.push (r, c) pending;
            while not (Stack.is_empty pending) do
              let r, c = Stack.pop pending in
              List.iter
                (fun (dr, dc) ->
                  let nr, nc = (r + dr, c + dc) in
                  if
                    nr >= 0
                    && nr < Array.length free
                    && nc >= 0
                    && nc < Array.length free.(nr)
                    && free.(nr).(nc)
                    && not visited.(nr).(nc)
                  then (
                    visited.(nr).(nc) <- true;
                    Stack.push (nr, nc) pending))
                [ (-1, 0); (1, 0); (0, -1); (0, 1) ]
            done))
        row)
    free;
  fill_map ~free ~reached

let conveyor_of_sides entrance exit =
  match (entrance, exit) with
  | Up, Down -> UpDown
  | Down, Up -> DownUp
  | Left, Right -> LeftRight
  | Right, Left -> RightLeft
  | Left, Down -> LeftDown
  | Left, Up -> LeftUp
  | Right, Down -> RightDown
  | Right, Up -> RightUp
  | Up, Left -> UpLeft
  | Up, Right -> UpRight
  | Down, Left -> DownLeft
  | Down, Right -> DownRight
  | _ -> invalid_arg "A conveyor must have distinct entrance and exit sides"

let conveyors_of_tree ~free ~tree =
  let rows = Array.length free in
  let cols = if rows = 0 then 0 else Array.length free.(0) in
  let next = Array.make_matrix (rows * 2) (cols * 2) None in
  Array.iteri
    (fun r row ->
      Array.iteri
        (fun c available ->
          if available then (
            let r, c = (r * 2, c * 2) in
            next.(r).(c) <- Some (r, c + 1);
            next.(r).(c + 1) <- Some (r + 1, c + 1);
            next.(r + 1).(c + 1) <- Some (r + 1, c);
            next.(r + 1).(c) <- Some (r, c)))
        row)
    free;
  let join_right r c =
    next.(r).(c + 1) <- Some (r, c + 2);
    next.(r + 1).(c + 2) <- Some (r + 1, c + 1)
  in
  let join_down r c =
    next.(r + 1).(c + 1) <- Some (r + 2, c + 1);
    next.(r + 2).(c) <- Some (r + 1, c)
  in
  Array.iteri
    (fun r row ->
      Array.iteri
        (fun c edges ->
          List.iter
            (function
              | Right -> join_right (r * 2) (c * 2)
              | Left -> join_right (r * 2) ((c - 1) * 2)
              | Down -> join_down (r * 2) (c * 2)
              | Up -> join_down ((r - 1) * 2) (c * 2))
            edges)
        row)
    tree;
  let previous = Array.make_matrix (rows * 2) (cols * 2) None in
  Array.iteri
    (fun r row ->
      Array.iteri
        (fun c -> function
          | None -> () | Some (nr, nc) -> previous.(nr).(nc) <- Some (r, c))
        row)
    next;
  Array.mapi
    (fun r row ->
      Array.mapi
        (fun c -> function
          | None -> Empty
          | Some successor ->
              let predecessor = Option.get previous.(r).(c) in
              (* The entrance side points toward the predecessor. *)
              conveyor_of_sides
                (move_dir (r, c) predecessor)
                (move_dir (r, c) successor))
        row)
    next

type layout = {
  rows : int;
  cols : int;
  content_top : int;
  content_bottom : int;
  content_left : int;
  content_right : int;
}

let layout_of_dimensions content_w content_h bg_w bg_h =
  (* A tree cell expands into 2 x 2 conveyor tiles, each 32 x 42 CSS pixels. *)
  let w, h = (64., 84.) in
  let cols = max 0 (int_of_float (ceil (bg_w /. w))) in
  let rows = max 0 (int_of_float (ceil (bg_h /. h))) in
  let content_cols = int_of_float (ceil (content_w /. w)) in
  let content_rows = int_of_float (ceil (content_h /. h)) in
  let get_bounds bg content =
    let round2 a b = if a mod 2 = b mod 2 then a else a + 1 in
    let keep = (bg - round2 content bg) / 2 in
    keep, bg - keep
  in
  let content_left, content_right = get_bounds cols content_cols in
  let content_top, content_bottom = get_bounds rows content_rows in
  { rows; cols; content_top; content_bottom; content_left; content_right }

let generate_grid_from_layout layout =
  let should_fill r c =
    r < layout.content_top - 1 || r > layout.content_bottom
    || c < layout.content_left - 1 || c > layout.content_right
  in
  let free =
    Array.init layout.rows (fun r ->
      Array.init layout.cols (fun c -> should_fill r c))
  in
  let tree = generate_tree ~free in
  conveyors_of_tree ~free ~tree

let generate_grid content_w content_h bg_w bg_h =
  generate_grid_from_layout
    (layout_of_dimensions content_w content_h bg_w bg_h)

let () = Random.init 124
