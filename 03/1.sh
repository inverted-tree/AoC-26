#! /usr/bin/env bash

mapfile -t grid < input

squares=0

for ((i = 0; i < ${#grid[@]}; i++)) do
  for ((j = 0; j < ${#grid[i]}; j++)) do
    row=${grid[i]}
    char=${row:j:1}

    if [[ $char = "#" ]]; then
      dist=0
      for ((k = j + 1; k < ${#grid[i]}; k++)) do
        (( dist++ ))
        if [[ ${row:k:1} = "#" ]]; then
          if [[
            i+dist -lt ${#grid[@]} &&
            j+dist -lt ${#grid[0]} &&
            ${grid[i+dist]:j:1} = "#" &&
            ${grid[i+dist]:j+dist:1} = "#"
          ]]; then
            (( squares++ ))
          fi
        fi
      done
    fi
  done
done

echo $squares
