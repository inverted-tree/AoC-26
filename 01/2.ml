#!/usr/bin/env ocaml

let get_min_index_and_reset a =
  let min_idx = ref 0 in

  for i = 0 to Array.length a - 1 do
    if a.(i) > 0 && (a.(!min_idx) = 0 || a.(i) < a.(!min_idx)) then
      min_idx := i
  done;

  a.(!min_idx) <- 999;
  !min_idx

let bin_occurences file =
  let input = In_channel.with_open_text file In_channel.input_lines in
  let bins = Array.make 1000 0 in
  let increment x =
    let i = int_of_string x in
      bins.(i) <- bins.(i) + 1 in
        List.iter increment input;
        bins

let () =
  let binned = bin_occurences "./input" in
  let bottom_three = Array.make 3 0 in

  for i = 0 to Array.length bottom_three - 1 do
    bottom_three.(i) <- get_min_index_and_reset binned;
  done;

  let product = Array.fold_left ( * ) 1 bottom_three in
  print_endline (string_of_int product)
