#!/usr/bin/env bash

# Restart cava if it dies
cava_config="$HOME/.config/waybar/cava_config"

# Bar characters for levels 0-7
bar="▁▂▃▄▅▆▇█"
dict="s/;//g"

# Build sed dictionary mapping 0-7 to block chars
i=0
while [ $i -lt ${#bar} ]; do
  dict="${dict};s/$i/${bar:$i:1}/g"
  i=$((i + 1))
done

# Run cava and transform each line
cava -p "$cava_config" | while read -r line; do
  echo "$line" | sed "$dict"
done
