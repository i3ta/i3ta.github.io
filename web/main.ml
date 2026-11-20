open! Bonsai_web.Cont
open Components.Factory
open Components.Factory.Crate
open Components.Factory.Conveyor.Dir

let grid =
  [
    [
      Empty;
      Empty;
      RightDown;
      RightLeft;
      RightLeft;
      RightLeft;
      RightLeft;
      RightLeft;
      RightLeft;
      DownLeft;
      Empty;
      Empty;
    ];
    [
      Empty;
      Empty;
      UpRight;
      LeftRight;
      LeftRight;
      LeftRight;
      LeftDown;
      DownRight;
      LeftRight;
      LeftUp;
      Empty;
      Empty;
    ];
    [
      RightDown;
      RightLeft;
      RightLeft;
      DownLeft;
      RightDown;
      RightLeft;
      UpLeft;
      DownUp;
      RightDown;
      RightLeft;
      RightLeft;
      DownLeft;
    ];
    [
      UpDown;
      DownRight;
      LeftDown;
      DownUp;
      UpDown;
      DownRight;
      LeftRight;
      LeftUp;
      UpDown;
      DownRight;
      LeftDown;
      DownUp;
    ];
    [
      UpDown;
      DownUp;
      UpDown;
      RightUp;
      UpLeft;
      DownUp;
      Empty;
      Empty;
      UpDown;
      DownUp;
      UpDown;
      DownUp;
    ];
    [
      UpRight;
      LeftUp;
      UpDown;
      DownRight;
      LeftDown;
      DownUp;
      Empty;
      Empty;
      UpDown;
      DownUp;
      UpRight;
      LeftUp;
    ];
    [
      RightDown;
      RightLeft;
      UpLeft;
      DownUp;
      UpDown;
      RightUp;
      RightLeft;
      RightLeft;
      UpLeft;
      RightUp;
      RightLeft;
      DownLeft;
    ];
    [
      UpRight;
      LeftRight;
      LeftDown;
      DownUp;
      UpRight;
      LeftRight;
      LeftDown;
      DownRight;
      LeftRight;
      LeftRight;
      LeftRight;
      LeftUp;
    ];
    [
      Empty;
      Empty;
      UpDown;
      DownUp;
      RightDown;
      RightLeft;
      UpLeft;
      RightUp;
      RightLeft;
      DownLeft;
      Empty;
      Empty;
    ];
    [
      Empty;
      Empty;
      UpRight;
      LeftUp;
      UpRight;
      LeftRight;
      LeftRight;
      LeftRight;
      LeftRight;
      LeftUp;
      Empty;
      Empty;
    ];
  ]
  |> List.map Array.of_list |> Array.of_list

let conveyors ~tick ~objects graph =
  let grid_components =
    Array.mapi
      (fun rowi row ->
        let row_components =
          Array.mapi
            (fun coli dir ->
              let obj =
                Bonsai.map objects ~f:(fun objects ->
                    CoordMap.find_opt (rowi, coli) objects)
              in
              Conveyor.component ~dir ~tick ~obj graph)
            row
          |> Array.to_list
        in
        Bonsai.map (Bonsai.all row_components) ~f:(fun v ->
            Vdom.Node.div ~attrs:[ Vdom.Attr.class_ "conveyor-grid-row" ] v))
      grid
    |> Array.to_list
  in
  Bonsai.map (Bonsai.all grid_components) ~f:(fun v ->
      Vdom.Node.div ~attrs:[ Vdom.Attr.class_ "conveyor-grid" ] v)

type model = { tick : int; running : bool; objects : string CoordMap.t }
type action = Tick | Toggle | Step

let component graph =
  let objects_init =
    CoordMap.empty |> CoordMap.add (0, 3) "✺" |> CoordMap.add (0, 6) "☒"
  in
  let state, inject =
    Bonsai.state_machine0
      ~default_model:{ tick = 0; running = true; objects = objects_init }
      ~apply_action:(fun _context model action ->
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
        | Step -> increment_state model)
      graph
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
  let tick = Bonsai.map state ~f:(fun s -> s.tick) in
  let objects = Bonsai.map state ~f:(fun s -> s.objects) in
  let c = conveyors ~tick ~objects graph in
  Bonsai.map3 c state inject ~f:(fun c state inject ->
      let running_text =
        match state.running with false -> "Play" | true -> "Pause"
      in
      Vdom.Node.div
        [
          c;
          Vdom.Node.text
            (String.concat "" [ "state: "; string_of_int state.tick ]);
          Vdom.Node.div
            ~attrs:[ Vdom.Attr.class_ "button-container" ]
            [
              Vdom.Node.button
                ~attrs:[ Vdom.Attr.on_click (fun _evt -> inject Toggle) ]
                [ Vdom.Node.text running_text ];
              Vdom.Node.button
                ~attrs:[ Vdom.Attr.on_click (fun _evt -> inject Step) ]
                [ Vdom.Node.text "Step forward" ];
            ];
        ])

let () = Bonsai_web.Start.start component
