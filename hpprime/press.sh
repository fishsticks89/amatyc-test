#!/bin/zsh
# Usage: press.sh KEY [KEY ...]   e.g. press.sh 1 plus 2 enter
# Looks up each key in buttons.tsv (name, x, y in window points) and clicks it.
dir="${0:A:h}"
for k in "$@"; do
  read -r x y <<< "$(awk -F'\t' -v k="$k" '$1==k {print $2, $3}' "$dir/buttons.tsv")"
  [[ -z "$x" ]] && { echo "unknown key: $k"; exit 1; }
  swift "$dir/click.swift" "$x" "$y"
  sleep 0.3
done
