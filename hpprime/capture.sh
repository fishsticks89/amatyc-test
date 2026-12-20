#!/bin/zsh
# Capture the HP Prime emulator window to a PNG (default /tmp/hpprime/hp_prime.png).
# Needs Screen Recording permission for the terminal running it.
out="${1:-/tmp/hpprime/hp_prime.png}"
mkdir -p "$(dirname "$out")"
pid=$(pgrep -f "HP Prime.app/Contents/MacOS/HP Prime" | head -1)
wid=$(swift -e "import CoreGraphics
let l = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as! [[String:Any]]
for w in l where (w[\"kCGWindowOwnerPID\"] as? Int) == $pid { print(w[\"kCGWindowNumber\"]!); break }")
screencapture -x -o -l "$wid" "$out" && echo "$out"
