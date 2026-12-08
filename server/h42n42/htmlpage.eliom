(* ************************************************************************** *)
(*                                                                            *)
(*                                                        :::      ::::::::   *)
(*   htmlpage.eliom                                     :+:      :+:    :+:   *)
(*                                                    +:+ +:+         +:+     *)
(*   By: Leka Uïla <liam.flandrinck.58@gmail.com    +#+  +:+       +#+        *)
(*                                                +#+#+#+#+#+   +#+           *)
(*   Created: 2026/02/03 16:55:37 by Leka Uïla         #+#    #+#             *)
(*   Updated: 2026/12/08 14:54:10 by Leka Uïla        ###   ########.fr       *)
(*                                                                            *)
(* ************************************************************************** *)

module Echd = Eliom.Content.Html.D

let page svg_elt button =
  (Echd.html 
    (Echd.head 
      (Echd.title
        (Echd.txt "Home")) 
      [Echd.css_link
        ~uri:
          (Echd.make_uri
            ~service:(Eliom.Service.static_dir ())
              ["css"; "h42n42.css"]
          )
        ()
      ]
    )
    (Echd.body
      [Echd.div
        [
          Echd.h1
            ~a:[Echd.a_style "margin:auto; display:block; text-align:center"]
            [Echd.txt "H42N42"];
          button;
        ];
        svg_elt
      ]
    )
  )