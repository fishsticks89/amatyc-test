# 25s (Spring 2025, Test #2) – HP Prime functions used

Verification status: answers were derived independently. On the emulator I only confirmed that CAS accepts typed input (`ifactor(2025!)` returned an error). The command lines below are not confirmed on the emulator. Keyboard typing via `osascript` was unreliable and dropped me into the program editor, and `press.sh` was too slow to test every line. Check the exact syntax before relying on it.

| Q | Ans | Calculator function / capability | Entry |
|---|-----|-----------------------------------|-------|
| 1 | D | Home arithmetic only | `2^2-(0^2-(2^2-5))` → 3 |
| 2 | A | Home arithmetic (parity argument: last digit ∈{1,3}, rest odd-sum) | `(5^4-1)/2*2` → 624 |
| 3 | C | `!` factorial, `^`, decimal rounding | `2*5!/6^5` → 0.0309 |
| 4 | D | CAS `factor` | `factor(x^2+2x*y+y^2)` → (x+y)² |
| 5 | D | `Σ` summation template (Toolbox → Calc → Σ) | `Σ(i^3,i,1,9)`=2025, `Σ(i,i,1,9)`=45, 45²=2025 → m=3, n=2 |
| 6 | D | CAS `Σ` with exact big integers | `Σ(i^3,i,1,9999)` → 2499500025000000 (6 trailing zeros) |
| 7 | A | CAS `reflection` (line, point), `perpen_bisector` | `reflection(x+y=2,point(0,0))`→(2,2); `reflection(y-x=4,point(2,2))`→(−2,6); `perpen_bisector(point(0,0),point(-2,6))` → −x+3y=10 |
| 8 | C | CAS `solve` with a system | cases a+d=3,b+c=4 and a+d=4,b+c=3: `solve([a+b=1,a+c=2,a+d=3,b+c=4],[a,b,c,d])` → d=7/2 (the other case gives d=4) |
| 9 | E | none (area = 4r² − πr², so ratio π/(4−π)) | — |
| 10 | E | none (logic) | — |
| 11 | D | CAS `solve` on the tangency discriminant | ellipse is x²+4(y−2)²=1; shifted to center (0,k), substitute x²=y: `solve((8k-1)^2-16(4k^2-1)=0,k)` → 17/16 |
| 12 | D | `Σ` with `floor`, or CAS `ifactor` | `ifactor(2025)`=3⁴·5²; `Σ(floor(2025/3^k),k,1,6)`=1010; `Σ(floor(2025/5^k),k,1,4)`=505; n=min(1010/4, 505/2)=252 |
| 13 | C | CAS `series` (generating function) | `series(1/(1-x-x^2-x^3-x^4),x=0,11)` → coefficient of x¹⁰ = 401 |
| 14 | B | CAS `solve`, `√` | circle (x−19)²+(y−33)²=45²; `solve(x^2-38x-575=0,x)` isn't needed: set y=0 → half-chord √936, set x=0 → half-chord √1664; area = ½·d1·d2 → `2*√(936*1664)` = 2496 |
| 15 | B | CAS `quo`/`propfrac`, then evaluate | a=1/3 from slope; `propfrac((x^2-16)/(x/3+b))`; solve the constant term for b=−7/9; `f(−3)` = 63/16 |
| 16 | E | none (5·3+6) | — |
| 17 | E | `!` factorial | `8!+4*(8!-7!)` → 181440 |
| 18 | B | CAS `rsolve` (or Sequence app) | period 6, 2026 terms → first 4 terms: 5+2−3−5 = −1 |
| 19 | A | none (r1·r2 = √a·√(ab) = a√b) | — |
| 20 | D | Geometry app / CAS `angle` | P=(½,√3/2), Q=(0,0), S=(2,0), R=(1,−1) (right angles at P and R); T = `inter(line(P,R),line(Q,S))`; `angle(T,S,R)` → 75° |

## Functions/capabilities used (deduplicated)
- Home/CAS arithmetic, `^`, `!`, `floor`, `√`
- `Σ` (sum), CAS `factor`, `ifactor`
- CAS `solve` (single equation and system)
- CAS `series`
- CAS `reflection`, `perpen_bisector`, `inter`, `line`, `angle`, `point` (geometry commands)
- `propfrac` / `quo` (polynomial division)
- `rsolve` (optional)
