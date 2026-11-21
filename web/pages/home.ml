open! Bonsai_web.Cont
open Components.Factory
open Components.Factory.Crate
open Components.Factory.Generator
module Size_tracker = Bonsai_web_ui_element_size_hooks.Size_tracker

let measure_el graph =
  let size, set_size = Bonsai.state None graph in
  let attr =
    Bonsai.map set_size ~f:(fun set_size ->
        Size_tracker.on_change (fun ~width ~height ->
            set_size (Some (width, height))))
  in
  (size, attr)

type model = { tick : int; running : bool; objects : string CoordMap.t }
type action = Tick | Toggle | Step | Add_char of (int * int) * char

let generate_conveyors ~state ~grid graph =
  Bonsai.map2 state grid ~f:(fun state grid ->
      let tick = state.tick in
      let objects = state.objects in
      let v =
        Array.mapi
          (fun rowi row ->
            let row_components =
              Array.mapi
                (fun coli dir ->
                  let obj = CoordMap.find_opt (rowi, coli) objects in
                  Conveyor.component ~dir ~tick ~obj graph)
                row
              |> Array.to_list
            in
            Vdom.Node.div
              ~attrs:[ Vdom.Attr.class_ "conveyor-grid-row" ]
              row_components)
          grid
        |> Array.to_list
      in
      Vdom.Node.div ~attrs:[ Vdom.Attr.class_ "conveyor-grid" ] v)

let inject_text str inject =
  let char_effects =
    str |> String.to_seq |> List.of_seq |> List.rev
    |> List.concat_map (fun c ->
        inject (Add_char ((0, 0), c)) :: List.init 15 (fun _ -> inject Tick))
  in
  let extra_ticks = List.init 150 (fun _ -> inject Tick) in
  Effect.Many (char_effects @ extra_ticks)

let background content_dims bg_dims graph =
  let grid =
    Bonsai.map2 content_dims bg_dims ~f:(fun content_dims bg_dims ->
        match (content_dims, bg_dims) with
        | Some (content_w, content_h), Some (bg_w, bg_h) ->
            generate_grid content_w content_h bg_w bg_h
        | _ -> [||])
  in
  let state, inject =
    Bonsai.state_machine1
      ~default_model:{ tick = 0; running = true; objects = CoordMap.empty }
      ~apply_action:(fun _context input model action ->
        match input with
        | Bonsai.Computation_status.Inactive -> model
        | Bonsai.Computation_status.Active grid -> (
            let increment_state model =
              {
                model with
                tick = (model.tick + 1) mod 15;
                objects =
                  (match model.tick with
                  | 14 -> update_state ~state:model.objects ~conveyors:grid
                  | _ -> model.objects);
              }
            in
            match action with
            | Tick -> if model.running then increment_state model else model
            | Toggle -> { model with running = not model.running }
            | Step -> increment_state model
            | Add_char ((r, c), char) ->
                {
                  model with
                  objects =
                    CoordMap.add (r, c) (String.make 1 char) model.objects;
                }))
      grid graph
  in
  let tick_effect = Bonsai.map inject ~f:(fun inject -> inject Tick) in
  let ready =
    Bonsai.map grid ~f:(fun grid ->
        Array.length grid > 0
        && Array.length grid.(0) > 0
        && grid.(0).(0) <> Conveyor.Out.Empty)
  in
  let on_ready =
    Bonsai.map inject ~f:(fun inject ->
        fun ready ->
         if ready then
           Effect.Many
             (List.map
                (fun str -> inject_text str inject)
                [
                  "C++";
                  "Ocaml";
                  "Python";
                  "ML";
                  "TS/JS";
                  "gRPC";
                  "Cmake";
                  "PyTorch";
                  "OpenMP";
                  "Cuda";
                ])
         else Effect.Ignore)
  in
  let () =
    Bonsai.Clock.every
      ~when_to_start_next_effect:
        `Wait_period_after_previous_effect_finishes_blocking
      ~trigger_on_activate:false
      (Core.Time_ns.Span.of_sec 0.02)
      tick_effect graph;
    Bonsai.Edge.on_change ~equal:Bool.equal ready ~callback:on_ready graph
  in
  generate_conveyors ~state ~grid graph

let component graph =
  let content_dims, content_attr = measure_el graph in
  let bg_dims, bg_attr = measure_el graph in
  let bg = background content_dims bg_dims graph in
  Bonsai.map3 content_attr bg_attr bg ~f:(fun content_attr bg_attr bg ->
      Vdom.Node.div
        ~attrs:[ Vdom.Attr.class_ "banner" ]
        [
          Vdom.Node.div
            ~attrs:[ content_attr; Vdom.Attr.id "banner-content" ]
            [
              Vdom.Node.h1 [ Vdom.Node.text "Aaron Hung" ];
              Vdom.Node.h2
                [ Vdom.Node.text "Problem Solver. Engineer. Programmer." ];
            ];
          Vdom.Node.div ~attrs:[ bg_attr; Vdom.Attr.class_ "banner-bg" ] [ bg ];
          Vdom.Node.div
            ~attrs:[ bg_attr; Vdom.Attr.class_ "banner-bg-overlay" ]
            [];
        ])
