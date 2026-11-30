open! Core
open! Bonsai_web.Cont
open Bonsai.Let_syntax
module Size_tracker = Bonsai_web_ui_element_size_hooks.Size_tracker
open Factory.Crate
open Factory.Conveyor
open Background

let measure_el graph =
  let size, set_size = Bonsai.state None graph in
  let attr =
    Bonsai.map set_size ~f:(fun set_size ->
        Size_tracker.on_change (fun ~width ~height ->
            set_size (Some (width, height))))
  in
  (size, attr)

(* Font Awesome Free 7.3.1, Copyright 2026 Fonticons, Inc.
   Icons: CC BY 4.0, https://fontawesome.com/license/free
   Original SVGs and license: static/assets/fontawesome/. *)
let svg_icon ?(attrs = []) ~view_box paths =
  let attr = Vdom.Attr.create in
  Vdom.Node.create_svg "svg"
    ~attrs:
      ([
         Vdom.Attr.class_ "icon";
         attr "xmlns" "http://www.w3.org/2000/svg";
         attr "viewBox" view_box;
         attr "fill" "currentColor";
         attr "aria-hidden" "true";
         attr "focusable" "false";
       ]
      @ attrs)
    (Stdlib.List.map
       (fun path -> Vdom.Node.create_svg "path" ~attrs:[ attr "d" path ] [])
       paths)

let github_icon ?(attrs = []) () =
  svg_icon ~attrs ~view_box:"0 0 512 512"
    [
      "M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 \
       24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 \
       3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 \
       24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 \
       491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 \
       255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 \
       26.5-17.5l0-40c-7 3-16 5-24 5-33 \
       0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 \
       20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 \
       32-16c8.5-8.5 15-16 21-21z";
    ]

let linkedin_icon ?(attrs = []) () =
  svg_icon ~attrs ~view_box:"0 0 448 512"
    [
      "M100.3 448l-92.9 0 0-299.1 92.9 0 0 299.1zM53.8 108.1C24.1 108.1 0 83.5 \
       0 53.8 0 39.5 5.7 25.9 15.8 15.8s23.8-15.8 38-15.8 27.9 5.7 38 15.8 \
       15.8 23.8 15.8 38c0 29.7-24.1 54.3-53.8 54.3zM447.9 448l-92.7 0 \
       0-145.6c0-34.7-.7-79.2-48.3-79.2-48.3 0-55.7 37.7-55.7 76.7l0 \
       148.1-92.8 0 0-299.1 89.1 0 0 40.8 1.3 0c12.4-23.5 42.7-48.3 87.9-48.3 \
       94 0 111.3 61.9 111.3 142.3l0 164.3-.1 0z";
    ]

let chevron_down_icon ?(attrs = []) () =
  svg_icon ~attrs ~view_box:"0 0 448 512"
    [
      "M201.4 406.6c12.5 12.5 32.8 12.5 45.3 0l192-192c12.5-12.5 12.5-32.8 \
       0-45.3s-32.8-12.5-45.3 0L224 338.7 54.6 169.4c-12.5-12.5-32.8-12.5-45.3 \
       0s-12.5 32.8 0 45.3l192 192z";
    ]

let render_footer _graph =
  let year = (new%js Js_of_ocaml.Js.date_now)##getFullYear in
  Bonsai.return
    (Vdom.Node.footer
       [
         Vdom.Node.div
           [
             Vdom.Node.p
               [ Vdom.Node.text ("Aaron Hung © " ^ string_of_int year ^ ".") ];
             Vdom.Node.div
               ~attrs:[ Vdom.Attr.class_ "sep" ]
               [
                 Vdom.Node.create "img"
                   ~attrs:[ Vdom.Attr.src "assets/dew.png" ]
                   [];
                 Vdom.Node.create "img"
                   ~attrs:[ Vdom.Attr.src "assets/cherri.png" ]
                   [];
                 Vdom.Node.create "img"
                   ~attrs:[ Vdom.Attr.src "assets/snowy.png" ]
                   [];
               ];
             Vdom.Node.p
               [
                 Vdom.Node.text
                   "All rights reserved. All content on this website, \
                    including text, images, graphics, and design, is the \
                    intellectual property of Aaron Hung unless otherwise \
                    stated. Unauthorized use and/or duplication of this \
                    material without express and written permission from this \
                    site’s author and/or owner is strictly prohibited.";
               ];
           ];
       ])

type experience = {
  title : string;
  company : string;
  duration : string;
  description : string;
}

let render_experience exp graph =
  let dims, attr = measure_el graph in
  let%arr dims and attr in
  let rows, cols =
    match dims with
    | Some (w, h) ->
        ( int_of_float (Float.round_up (h /. 42.)),
          int_of_float (Float.round_up (w /. 32.)) )
    | _ -> (0, 0)
  in
  let h_attr =
    match dims with
    | Some _ -> Vdom.Attr.style (Css_gen.height (`Px (rows * 42)))
    | _ -> Vdom.Attr.empty
  in
  let el =
    Vdom.Node.div ~attrs:[ h_attr ]
      [
        Vdom.Node.div
          ~attrs:[ attr; Vdom.Attr.class_ "experience-content" ]
          [
            Vdom.Node.h3 [ Vdom.Node.text exp.title ];
            Vdom.Node.div
              [
                Vdom.Node.h4 [ Vdom.Node.text exp.company ];
                Vdom.Node.h4 [ Vdom.Node.text exp.duration ];
              ];
            Vdom.Node.p [ Vdom.Node.text exp.description ];
          ];
      ]
  in
  (el, (rows, cols))

let timeline_geometry ~page_width ~container_width =
  let gutter = Float.max 0. ((page_width -. container_width) /. 2.) in
  let left_cols = int_of_float (Float.round_up (gutter /. 32.)) in
  let grid_left = gutter -. Float.of_int (left_cols * 32) in
  let cols =
    Int.max (left_cols + 1)
      (int_of_float (Float.round_up ((page_width -. grid_left) /. 32.)))
  in
  (left_cols, cols)

let timeline_grid (rows, cols, indices, trunk_col) =
  if rows <= 0 || cols <= 0 then [||]
  else
    Array.init (rows + 1) ~f:(fun row ->
        Array.init cols ~f:(fun col ->
            if row = rows then
              if col < trunk_col then Out.Empty
              else if col = trunk_col then Out.UpRight
              else Out.LeftRight
            else if col = trunk_col then
              if row = 0 then Out.LeftDownRight
              else if List.mem indices row ~equal:Int.equal then Out.UpDownRight
              else Out.UpDown
            else if row = 0 && col < trunk_col then Out.LeftRight
            else Out.Empty))

let render_timeline layout graph =
  let grid = Bonsai.map layout ~f:timeline_grid in
  let state, inject =
    Bonsai.state_machine1
      ~default_model:{ tick = 0; running = true; objects = CoordMap.empty }
      ~apply_action:(fun _context input model action ->
        match input with
        | Bonsai.Computation_status.Inactive -> model
        | Bonsai.Computation_status.Active grid -> (
            match action with
            | Tick ->
                let model =
                  if model.running then advance_ticks ~grid ~count:1 model
                  else model
                in
                if model.tick = 0 && Float.(Random.float 1.0 < 0.5) then
                  let crates = [| "✵"; "✦"; "✧"; "✶"; "✴"; "✴" |] in
                  let obj = crates.(Random.int (Array.length crates)) in
                  { model with objects = CoordMap.add (0, 0) obj model.objects }
                else model
            | Toggle -> { model with running = not model.running }
            | Step -> advance_ticks ~grid ~count:1 model
            | Add_char (coord, character) -> add_character coord character model
            | Add_texts texts -> add_texts ~grid texts model))
      grid graph
  in
  let tick_effect = Bonsai.map inject ~f:(fun inject -> inject Tick) in
  let () =
    Bonsai.Clock.every
      ~when_to_start_next_effect:
        `Wait_period_after_previous_effect_finishes_blocking
      ~trigger_on_activate:false
      (Core.Time_ns.Span.of_sec 0.02)
      tick_effect graph
  in
  let view = generate_conveyors ~state ~grid graph in
  let%arr view and layout in
  let _, _, _, left_cols = layout in
  Vdom.Node.div
    ~attrs:
      [
        Vdom.Attr.class_ "timeline-grid";
        Vdom.Attr.style (Css_gen.left (`Px (-left_cols * 32)));
      ]
    [ view ]

let render_experiences ~page_dims experiences graph =
  let container_dims, container_attr = measure_el graph in
  let exp_els =
    List.map experiences ~f:(fun exp -> render_experience exp graph)
  in
  let results = Bonsai.all exp_els in
  let layout =
    Bonsai.map3 results page_dims container_dims
      ~f:(fun results page_dims container_dims ->
        let total_rows, positioned =
          List.fold_map results ~init:0 ~f:(fun offset (el, (rows, _cols)) ->
              let next_offset = offset + rows in
              (next_offset, (el, offset)))
        in
        let elements, indices = List.unzip positioned in
        let left_cols, total_cols =
          match (page_dims, container_dims) with
          | Some (page_width, _), Some (container_width, _) ->
              timeline_geometry ~page_width ~container_width
          | _ -> (0, 0)
        in
        (elements, (total_rows, total_cols, indices, left_cols)))
  in
  let timeline_layout =
    Bonsai.map layout ~f:(fun (_, dimensions) -> dimensions)
    |> Bonsai.cutoff ~equal:Poly.equal
  in
  let timeline = render_timeline timeline_layout graph in
  let%arr layout and timeline and container_attr in
  let elements, _ = layout in
  Vdom.Node.div
    ~attrs:[ container_attr; Vdom.Attr.class_ "experience-container" ]
    [
      Vdom.Node.div ~attrs:[ Vdom.Attr.class_ "experience-desc" ] elements;
      Vdom.Node.div
        ~attrs:[ Vdom.Attr.class_ "experience-timeline" ]
        [ timeline ];
    ]
