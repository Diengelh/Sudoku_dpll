open Proposition
open Formule

(* Adapteurs de code *)

(** Création d'une formule équivalente à UnSeul xs depuis une liste de formule xs  *)
let unSeul xs =
  let couples_dist =
    List.concat_map
      (fun a ->
        List.concat_map
          (fun b -> if a = b then [] else [ Ou (Non a, Non b) ])
          xs)
      xs
  in
  Et (disj_of_list xs, conj_of_list couples_dist)

(** Création d'une formule équivalente à Tous xs depuis une liste de formule xs  *)
let tous xs = conj_of_list xs
