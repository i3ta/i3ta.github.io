open! Bonsai_web.Cont
open Bonsai.Let_syntax
module Url_var = Bonsai_web_ui_url_var

module Route = struct
  type t = Home [@@deriving sexp, equal]

  let parse_exn (url : Url_var.Components.t) =
    match url.fragment with None | Some "" | Some "/" | _ -> Home

  let unparse route =
    let fragment = match route with Home -> "/" in
    Url_var.Components.create ~path:"/" ~fragment:(Some fragment) ()
end

let url = Url_var.create_exn (module Route) ~fallback:Route.Home

let component graph =
  let route = Url_var.value url in
  match%sub route with Route.Home -> Pages.Home.component graph

let () = Bonsai_web.Start.start component
