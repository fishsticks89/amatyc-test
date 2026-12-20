# 24s (Spring 2024, Test #2) – HP Prime functions used

Verification status: I solved every answer independently by brute force in Python (and by hand for the geometry and logic questions), so the answers are reliable. I did **not** run the command lines on the HP Prime emulator. Clicking one key at a time with `press.sh` is too slow for long expressions. Treat the exact syntax as unconfirmed and check it before relying on it. Run Home in radians for Q19. Use CAS (the `cas` key) for the entries marked CAS.

| Q | Ans | Calculator function / capability | Entry |
|---|-----|-----------------------------------|-------|
| 1 | A | Home arithmetic with `Ans` (read the `x²` in the numerator) | `(2*2^2+3*3-5*4)/2` → −3/2; then `(2*1^2+3*Ans-5*5)/1` → −55/2 |
| 2 | C | Home `SUM`, `SEQ`, `IFTE`, `LCM` (brute-force count) | `SUM(SEQ(SUM(SEQ(IFTE(LCM(a,b)==24,1,0),b,a+1,24)),a,1,23))` → 10 |
| 3 | C | Home arithmetic, `ACOS`, `√` (right angle at P, so cos∠PCQ = 1/2, height = sin 60°; base QR = 4) | `1/2*4*SIN(ACOS(1/2))` → √3 ≈ 1.732 |
| 4 | D | CAS `propfrac` for the division, then CAS `solve` (the quotient 2x²+(b+6)x+(3b+19) must equal 2(x−k)², and the remainder is already 57+9b) | `propfrac((2x^3+b*x^2+x)/(x-3))`; `solve((b+6)^2/8=3b+19,b)` → 6±2√38, sum 12 |
| 5 | E | none (residues a≡1, b≡2 mod 3, so a²+b²≡2, a²−b²≡0, a³+b³≡0) | — |
| 6 | E | none (geometric-mean theorem: BD² = AB·BC) | — |
| 7 | B | CAS complex numbers with list arithmetic, `exp`, `sum`, `re`, `im` (rotating the vertices as complex numbers) | `L:=exp(i*π/4)*{0,1,1+i,i}`; `T:=i*√2`; `M:=T+exp(-i*π/4)*(L-T)`; `simplify(re(sum(M))+im(sum(M)))` → 4√2−4 |
| 8 | D | Home arithmetic (log_{a²}b³ = (3/2)·log_a b) | `3/2*64` → 96 |
| 9 | B | Home `!`, `COMB`. The exchange is a permutation with no 1-cycles or 2-cycles, so the cycle types are 7 or 4+3. | `6!+COMB(7,3)*2*3!` → 720+420 = 1140 |
| 10 | B | none (logic) | — |
| 11 | D | Home `COMB`. The digit sum is 2m, a multiple of 9, so m=9. That gives 4 digits ≥1 summing to 9. | `COMB(8,3)` → 56 |
| 12 | E | Home arithmetic (area = triangle 6 + perimeter×1 + π·1²) | `6+12*1` → 18, so 18+π |
| 13 | A | CAS `solve` on a system (use x=3 and x=−1) | `solve([a+2*b=9, b+2*a=1],[a,b])` with a=f(3), b=f(−1) → a=−7/3 |
| 14 | A | CAS `iquorem` (integer quotient and remainder) | `iquorem(2024-9-180,3)` → [611,2], so the 2nd digit of 100+611=711 → 1 |
| 15 | B | CAS `solve` (tetrahedral number n(n+1)(n+2)/6 = 2024) | `solve(n*(n+1)*(n+2)=12144,n)` → n=22 |
| 16 | C | CAS big-integer `irem` (also `!`) | I: `irem(2024*(10^92-1)/(10^4-1),2024)` → 0; II: `irem(24!,2024)` → 0; III: `irem(4*(10^2023-1)/9*46*(10^4046-1)/99,2024)` → 1840≠0. Two are divisible. |
| 17 | B | Home `MIN`, `SEQ`, `SUM`, `MOD` (brute force) | `MIN(SEQ(SUM(SEQ(MOD(N,k),k,2,10)),N,100,999))` → 3 |
| 18 | D | none (2/3 would need a²=r²/2, which is impossible for integers) | — |
| 19 | E | CAS exact trig composition (set to radians) | `simplify(1/cos(atan(1/tan(asin(cos(atan(15/8)))))))` → 17/8 |
| 20 | D | Home arithmetic to check candidates only (the grid is p+q÷r=4, (s−t)×u=5, (v+w)×x=42, and the columns p+s÷v=4, q+t÷w=3, r+u+x=13; solution p,q,r,s,t,u,v,w,x = 7,1,2,9,8,5,4,3,6, so p+t+x = 21) | `(7+1)/2` → 4, `(9-8)*5` → 5, `(4+3)*6` → 42 |

## Functions/capabilities used (deduplicated)
- Home arithmetic, `Ans`, `^`, `√`, `!`, `COMB`
- Home trig `SIN`, `ACOS` (and `ASIN`, `ATAN`, `TAN`, `COS` in radians mode)
- Home list tools: `SEQ`, `SUM`, `MIN`, `IFTE`, `LCM`, `MOD`
- CAS `solve` (single equation and linear system)
- CAS `propfrac` (polynomial division into quotient + remainder)
- CAS `iquorem`, `irem` (big integers)
- CAS complex numbers and list arithmetic: `exp`, `sum`, `re`, `im`, `simplify`
- CAS exact inverse trig simplification: `atan`, `asin`
