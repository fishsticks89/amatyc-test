# HP Prime emulator control

Scripts for screenshotting and clicking the macOS "HP Prime" app. Tested working.

Permissions needed for the terminal: Screen Recording (capture) and Accessibility (clicks).

## Files
- `capture.sh [out.png]` – finds the HP Prime window id (CGWindowList) and runs `screencapture -x -o -l <id>`. Default output `/tmp/hpprime/hp_prime.png`.
- `click.swift X Y` – activates HP Prime, then posts a mouse move/down/up at window-relative point (X, Y).
- `press.sh KEY...` – looks each KEY up in `buttons.tsv` and clicks it. Example: `./press.sh esc home 7 mul 6 enter` -> shows `7*6 = 42`.
- `buttons.tsv` – `name<TAB>x<TAB>y` for every button.

## Coordinates
Window was 327x756 points at screen (938, 90). The screenshot is 2x (654x1512 px).
Button coordinates are window points = screenshot pixel / 2, origin at the window's top-left (title bar included).
If the window moves, nothing changes: `click.swift` re-reads the window position each time.
If the window is resized, the map is invalid; recapture and remeasure.

## Button map (name: x, y in window points; shifted labels in parentheses)

Screen soft keys (menu labels shown on screen): f1 28.5,305.5 | f2 82.5,305.5 | f3 134,305.5 | f4 187.5,305.5 | f5 240.5,305.5 | f6 295,305.5

Top block:
| key | x | y | key | x | y |
|---|---|---|---|---|---|
| apps (Info) | 25 | 355 | help (User) | 244 | 355 |
| home (Settings) | 25 | 400 | view (Copy) | 244 | 381 |
| symb (Setup) | 79 | 348.5 | menu (Paste) | 244 | 411 |
| plot (Setup) | 79 | 379 | esc (Clear) | 300 | 355 |
| num (Setup) | 79 | 410 | cas (Settings) | 300 | 400 |
| nav ring center | 163 | 390 | | | |

Navigation ring: center 163,390, radius about 40. Up/down/left/right are at about +-30 from the center (untested).

Keypad (y per row; x per column):
| row y | col1 x=26 | col2 x=79 | col3 x=134 | col4 x=189 | col5 x=244 | col6 x=300 |
|---|---|---|---|---|---|---|
| 456 | vars | mem | units | xtheta | abc | del |
| 501 | pow | sin | cos | tan | ln | log |
| 546 | sq | neg (+/-) | paren | comma | enter (x=271.5, wide, spans cols 5-6) | |

Number block (y; x = 26, 87.5, 162.5, 236, 300):
| y | c1 | c2 | c3 | c4 | c5 |
|---|---|---|---|---|---|
| 592.5 | eex | 7 | 8 | 9 | div |
| 638.5 | alpha | 4 | 5 | 6 | mul |
| 683.5 | shift | 1 | 2 | 3 | minus |
| 727.5 | on | 0 | dot | space | plus |

`buttons.tsv` is the authoritative source (exact values). Key names used there:
apps home symb plot num nav help view menu esc cas f1-f6 vars mem units xtheta abc del pow sin cos tan ln log sq neg paren comma enter eex 7 8 9 div alpha 4 5 6 mul shift 1 2 3 minus on 0 dot space plus
(cos/tan/etc are the unshifted keys; use `press.sh shift KEY` for the blue labels and `press.sh alpha KEY` for the orange letters.)

## Notes
- The bottom row (On/0/./space/+) sits near the bottom edge of the window (y~727 of 756).
- If the Home view isn't showing, press `esc` then `home` first.
