open! Bonsai_web.Cont
open Factory
open Factory.Crate
open Factory.Generator

type action =
  | Tick
  | Toggle
  | Step
  | Add_char of (int * int) * char
  | Add_texts of string list

let inject_text str inject = inject (Add_texts [ str ])

type model = { tick : int; running : bool; objects : string CoordMap.t }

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

let advance_ticks ~grid ~count model =
  let total = model.tick + count in
  let rec move remaining objects =
    if remaining = 0 then objects
    else move (remaining - 1) (update_state ~state:objects ~conveyors:grid)
  in
  { model with tick = total mod 15; objects = move (total / 15) model.objects }

let add_character coord character model =
  {
    model with
    objects = CoordMap.add coord (String.make 1 character) model.objects;
  }

let add_texts ~grid texts model =
  let advance count model =
    if model.running then advance_ticks ~grid ~count model else model
  in
  List.fold_left
    (fun model text ->
      let model =
        text |> String.to_seq |> List.of_seq |> List.rev
        |> List.fold_left
             (fun model character ->
               add_character (0, 0) character model |> advance 15)
             model
      in
      advance 150 model)
    model texts

let background content_dims bg_dims graph =
  let layout =
    Bonsai.map2 content_dims bg_dims ~f:(fun content_dims bg_dims ->
        match (content_dims, bg_dims) with
        | Some (content_w, content_h), Some (bg_w, bg_h) ->
            Some (layout_of_dimensions content_w content_h bg_w bg_h)
        | _ -> None)
    |> Bonsai.cutoff ~equal:( = )
  in
  (* Pixel changes within the same layout do not regenerate the random tree. *)
  let grid =
    Bonsai.map layout ~f:(function
      | Some layout -> generate_grid_from_layout layout
      | None -> [||])
  in
  let state, inject =
    Bonsai.state_machine1
      ~default_model:{ tick = 0; running = true; objects = CoordMap.empty }
      ~apply_action:(fun _context input model action ->
        match input with
        | Bonsai.Computation_status.Inactive -> model
        | Bonsai.Computation_status.Active grid -> (
            match action with
            | Tick ->
                if model.running then advance_ticks ~grid ~count:1 model
                else model
            | Toggle -> { model with running = not model.running }
            | Step -> advance_ticks ~grid ~count:1 model
            | Add_char (coord, character) -> add_character coord character model
            | Add_texts texts -> add_texts ~grid texts model))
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
           inject
             (Add_texts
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
