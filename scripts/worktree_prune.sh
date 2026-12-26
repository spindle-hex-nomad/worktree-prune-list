#!/bin/sh
set -eu
file="${1:?missing path}"
prev=""
while IFS= read -r line; do
  [ "$line" = "$prev" ] && continue
  prev="$line"
  [ ! -d "$line" ] && printf '%s\n' "$line"
done < "$file"