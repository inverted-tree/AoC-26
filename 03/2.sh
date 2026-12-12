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

      x_dist=0
      y_dist=0
      for ((l = i + 1; l < ${#grid[@]}; l++)) do
        (( y_dist++ ))
        for ((k = j + 1; k < ${#grid[l]}; k++)) do
          (( x_dist++ ))
          if [[ i+y_dist -lt ${#grid[@]} && ${grid[i+y_dist]:k:1} = "#" ]]; then
            if [[
              i+x_dist -lt ${#grid[@]} &&
              j-y_dist -ge 0 &&
              i+x_dist+y_dist -lt ${#grid[@]} &&
              j+x_dist-y_dist -ge 0 &&
              ${grid[i+x_dist]:j-y_dist:1} = "#" &&
              ${grid[i+x_dist+y_dist]:j+x_dist-y_dist:1} = "#"
            ]]; then
              (( squares++ ))
            fi
          fi
        done
        x_dist=0
      done
    fi
  done
done

echo $squares
