# Independent referee report for the 29-row Boyd certificate

**Verdict.** The 29-row candidate is a valid replacement for the 65-row numerical certificate on $1/9\le u<1/3$. Every row inequality, all 332 direct circle caps, all 71 supplied Fourier witnesses, and all 744 auxiliary occurrences passed. There are no failing rows or inequalities. The smallest independently enclosed proof slack is row 1’s tail slope, about $1.99999702581\times10^{-7}$.

The 28 joins are exact rational abutments. The numerical enclosures include $u=1/3$. Row 29’s degree exclusion applies on $u<1/3$, as required by the proximity proof. The coverage endpoints and joins are recorded as exact rational numbers. [256-bit audit](audit-256.json)

Candidate SHA-256 `5c68fffd6597b098c71ca71a42304494892b1f25933d48d2fd4dbb57ade56eb9`. Reference SHA-256 `173feb6dea5cd3d4d001a1f48ad2c8f6990c8c3e4bc4452fc0ef3b76294e551d`.

## Tightest quantities at 512 bits

Both rankings are certified by separating their intervals from each other and from every remaining candidate. The three tail slopes increase on their full row intervals and attain their minima at $u=1/9$, $27/200$, and $19/125$, respectively. The row 1 head gap attains its minimum at $x=1/2$. The table shows outward-rounded decimal intervals. The raw enclosures and rational comparison cutoffs are in the audit record. [512-bit audit](audit-512.json)

| Overall rank | Proof rank | Row | Quantity | Lower bound | Upper bound |
|---:|---:|---:|---|---:|---:|
| 1 | 1 | 01 | Tail slope | 1.99999702581E-7 | 1.99999702582E-7 |
| 2 | 2 | 02 | Tail slope | 1.99999710938E-7 | 1.99999710939E-7 |
| 3 | 3 | 03 | Tail slope | 1.99999954622E-7 | 1.99999954623E-7 |
| 4 | — | 23 | Fourier residual, cap 1 | 1.45253314870E-6 | 1.45253314871E-6 |
| 5 | — | 13 | Fourier residual, cap 0 | 6.44214142082E-6 | 6.44214142083E-6 |
| — | 4 | 01 | Head | 1.99759175756E-5 | 1.99759175757E-5 |
| — | 5 | 23 | Scalar at $s=u$ | 3.58770992839E-5 | 3.58770992840E-5 |

The minimum scalar slack is on row 23 at the $s=u$ endpoint of (7). Its 512-bit enclosure is [3.58770992839E-5, 3.58770992840E-5]. The minimum is attained at $u=2/7$. The author’s scalar floor of $0.000023324626$ is valid.

## Row-by-row results at 256 bits

Each minimum is the lowest certified lower bound across the row’s numerical checks, rounded down, including a Fourier residual when applicable. The scalar column covers both endpoints in (7). The tail column covers its value and slope. The last column gives the number of active log auxiliaries, with their IDs below. [Per-quantity bounds and subdivisions](audit-256.json)

| Row | $[l,U]$ | Head | Scalar | Outward | Tangent | Inward | Tail | Circles | Factors | Fourier | Min. bound | Limiting check | Caps | Active |
|---:|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---:|---|---:|---:|
| 01 | [1/9, 27/200] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | — | 1.361856E-7 | Tail slope | 6 | 11 |
| 02 | [27/200, 19/125] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | — | 1.463665E-7 | Tail slope | 6 | 16 |
| 03 | [19/125, 21/125] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | — | 1.442836E-7 | Tail slope | 6 | 23 |
| 04 | [21/125, 23/125] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 6.748448E-5 | Circle cap 2 | 6 | 24 |
| 05 | [23/125, 1919/10000] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 7.202479E-5 | Head | 6 | 24 |
| 06 | [1919/10000, 51/250] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 6.579451E-6 | Fourier residual, cap 2 | 14 | 29 |
| 07 | [51/250, 27/125] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 1.263745E-5 | Fourier residual, cap 1 | 13 | 30 |
| 08 | [27/125, 2/9] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 7.630164E-5 | Head | 13 | 32 |
| 09 | [2/9, 57/250] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 7.639030E-5 | Head | 11 | 31 |
| 10 | [57/250, 29/125] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 4.355781E-5 | Fourier residual, cap 1 | 12 | 31 |
| 11 | [29/125, 237/1000] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 7.725140E-5 | Head | 11 | 31 |
| 12 | [237/1000, 121/500] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 8.096315E-5 | Head | 14 | 29 |
| 13 | [121/500, 49/200] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 6.442141E-6 | Fourier residual, cap 0 | 11 | 27 |
| 14 | [49/200, 99/400] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 8.017710E-5 | Head | 13 | 28 |
| 15 | [99/400, 1/4] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 7.937262E-5 | Head | 13 | 29 |
| 16 | [1/4, 253/1000] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 7.940506E-5 | Head | 12 | 28 |
| 17 | [253/1000, 129/500] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 3.461324E-5 | Fourier residual, cap 0 | 15 | 28 |
| 18 | [129/500, 33/125] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 1.692822E-5 | Fourier residual, cap 2 | 12 | 28 |
| 19 | [33/125, 537/2000] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 2.020167E-5 | Fourier residual, cap 2 | 12 | 25 |
| 20 | [537/2000, 109/400] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 1.677310E-5 | Fourier residual, cap 2 | 13 | 23 |
| 21 | [109/400, 549/2000] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 3.391931E-5 | Fourier residual, cap 1 | 12 | 22 |
| 22 | [549/2000, 559/2000] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 1.527438E-5 | Fourier residual, cap 1 | 13 | 25 |
| 23 | [559/2000, 2/7] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 1.452533E-6 | Fourier residual, cap 1 | 13 | 27 |
| 24 | [2/7, 291/1000] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 2.256047E-5 | Fourier residual, cap 3 | 13 | 28 |
| 25 | [291/1000, 5/17] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 4.291464E-5 | Fourier residual, cap 2 | 15 | 24 |
| 26 | [5/17, 38/125] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 1.637834E-5 | Fourier residual, cap 3 | 11 | 23 |
| 27 | [38/125, 157/500] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 3.132199E-5 | Fourier residual, cap 1 | 12 | 24 |
| 28 | [157/500, 81/250] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 8.793633E-5 | Fourier residual, cap 3 | 12 | 22 |
| 29 | [81/250, 1/3] | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | Pass | 9.262330E-5 | Head | 12 | 22 |

The direct verifier used 20,924 closed angular arcs across the 332 caps. The inward test used 372,989 closed boxes across the 274 strips. The smallest direct circle margin is above $4.7478506\times10^{-5}$ on row 18, cap 2.

## Auxiliary factors and exclusions

The candidate uses 74 distinct log auxiliaries, with 744 row occurrences and total degree load 6,978. All 74 are primitive, monic and irreducible. The exact factorization of each polynomial over $\mathbb Z$ is itself with multiplicity one and content $+1$. Of the 74, 56 are in the reference pool of 114. The 18 new IDs are P11, P13, P15, P17, P18, P19, P20, P21, P25, P29, P31, P32, P33, P34, P36, P41, P49, P72.

| Exclusion | Occurrences where it applies | Occurrences relying on this test alone |
|---|---:|---:|
| Degree | 132 | 1 |
| Equal direct and reciprocal traces | 174 | 2 |
| Unit-circle root | 115 | 0 |
| Root above the trial house | 625 | 447 |
| Monic nonunit | 100 | 1 |

P30 in rows 12 and 13 has direct and reciprocal traces both equal to 3. Its house is approximately 1.10709775710, below both trial radii. P37 in row 27 requires the nonunit test. Its constant term is 2 and its house is approximately 1.13785864732, below the trial radius 1.14161896307. P62 in row 29 is $z^3-z^2+1$ and requires the strict domain bound $d/m>3$. Its house is approximately 1.15096392526, below the trial radius 1.15096685581. The quantitative record lists all successful exclusions and the house comparison for every occurrence. [Exact factor inventory and occurrence audit](audit-256.json)

### Active auxiliary IDs by row

| Row | IDs |
|---:|---|
| 01 | P34, P48, P50, P59, P61, P62, P65, P66, P68, P69, P73 |
| 02 | P34, P48, P50, P51, P59, P61, P62, P63, P64, P65, P66, P67, P68, P69, P70, P73 |
| 03 | P24, P43, P44, P46, P47, P48, P50, P51, P52, P55, P56, P57, P59, P62, P63, P64, P66, P68, P69, P70, P71, P72, P73 |
| 04 | P24, P29, P37, P43, P44, P46, P47, P48, P50, P51, P56, P57, P59, P62, P63, P64, P66, P67, P68, P69, P70, P71, P72, P73 |
| 05 | P23, P24, P29, P37, P39, P44, P46, P47, P48, P50, P51, P56, P57, P59, P62, P63, P64, P66, P67, P68, P70, P71, P72, P73 |
| 06 | P01, P03, P05, P06, P08, P10, P11, P16, P17, P18, P26, P30, P31, P37, P41, P46, P48, P50, P51, P54, P56, P57, P59, P63, P66, P68, P69, P70, P73 |
| 07 | P03, P04, P05, P06, P10, P11, P15, P17, P18, P23, P26, P30, P31, P37, P39, P41, P46, P48, P50, P51, P54, P56, P57, P59, P62, P64, P66, P68, P70, P73 |
| 08 | P03, P04, P06, P07, P10, P11, P15, P17, P18, P23, P26, P27, P28, P30, P31, P37, P39, P41, P46, P48, P50, P51, P54, P56, P57, P59, P62, P64, P66, P68, P70, P73 |
| 09 | P04, P06, P07, P10, P11, P15, P16, P17, P18, P23, P26, P27, P28, P35, P37, P39, P41, P42, P48, P50, P51, P54, P56, P57, P59, P62, P64, P66, P68, P70, P73 |
| 10 | P04, P06, P07, P10, P11, P15, P16, P17, P18, P23, P26, P27, P28, P35, P37, P39, P41, P42, P48, P51, P54, P56, P57, P59, P62, P64, P66, P68, P70, P73, P74 |
| 11 | P04, P06, P07, P10, P11, P15, P16, P17, P18, P23, P26, P27, P28, P35, P37, P39, P41, P42, P48, P51, P54, P56, P57, P59, P62, P64, P66, P68, P70, P73, P74 |
| 12 | P06, P07, P10, P11, P15, P16, P17, P18, P23, P26, P27, P28, P30, P35, P37, P39, P41, P42, P48, P51, P54, P57, P59, P62, P64, P66, P68, P70, P73 |
| 13 | P06, P07, P15, P16, P17, P18, P23, P26, P27, P28, P30, P35, P37, P39, P41, P48, P51, P54, P57, P59, P62, P64, P66, P68, P70, P73, P74 |
| 14 | P06, P07, P09, P15, P16, P17, P18, P23, P26, P27, P28, P35, P37, P39, P40, P41, P48, P51, P54, P57, P59, P62, P64, P66, P68, P70, P73, P74 |
| 15 | P06, P07, P09, P14, P15, P16, P17, P18, P23, P26, P27, P28, P35, P37, P39, P40, P41, P48, P51, P54, P57, P59, P62, P64, P66, P68, P70, P73, P74 |
| 16 | P06, P07, P09, P14, P15, P16, P17, P18, P23, P26, P27, P28, P35, P37, P39, P40, P41, P48, P51, P54, P57, P59, P62, P66, P68, P70, P73, P74 |
| 17 | P06, P07, P09, P12, P14, P15, P16, P17, P23, P26, P27, P28, P35, P37, P39, P40, P41, P48, P51, P53, P54, P57, P59, P62, P66, P68, P70, P73 |
| 18 | P07, P09, P12, P14, P15, P16, P17, P22, P23, P26, P27, P28, P35, P37, P39, P41, P48, P51, P53, P54, P56, P57, P59, P62, P66, P68, P70, P73 |
| 19 | P07, P09, P12, P14, P15, P16, P17, P19, P20, P22, P23, P27, P28, P37, P39, P48, P51, P53, P54, P56, P57, P59, P62, P66, P68 |
| 20 | P07, P09, P12, P14, P15, P17, P19, P20, P23, P27, P28, P37, P39, P48, P51, P53, P54, P56, P57, P59, P62, P66, P68 |
| 21 | P07, P09, P12, P14, P15, P17, P19, P23, P27, P28, P37, P38, P39, P48, P51, P53, P54, P57, P59, P62, P66, P68 |
| 22 | P02, P07, P09, P12, P14, P15, P17, P19, P21, P22, P23, P27, P28, P37, P38, P39, P48, P51, P53, P54, P57, P59, P62, P66, P68 |
| 23 | P02, P07, P09, P12, P14, P15, P17, P21, P22, P23, P26, P27, P28, P37, P38, P39, P45, P48, P51, P53, P54, P57, P59, P60, P62, P66, P68 |
| 24 | P02, P07, P09, P12, P14, P15, P17, P21, P22, P23, P26, P27, P28, P36, P37, P38, P39, P45, P48, P51, P53, P54, P57, P59, P60, P62, P66, P68 |
| 25 | P02, P12, P14, P17, P21, P22, P23, P27, P28, P36, P37, P38, P39, P45, P48, P51, P53, P54, P57, P59, P60, P62, P66, P68 |
| 26 | P02, P12, P14, P17, P21, P22, P23, P27, P28, P36, P37, P39, P45, P48, P51, P53, P54, P57, P59, P60, P62, P66, P68 |
| 27 | P02, P09, P13, P14, P17, P21, P22, P27, P28, P33, P36, P37, P39, P45, P48, P51, P53, P54, P57, P59, P60, P62, P66, P68 |
| 28 | P02, P14, P17, P21, P22, P25, P27, P28, P32, P36, P39, P48, P51, P53, P54, P57, P58, P59, P60, P62, P66, P68 |
| 29 | P02, P14, P17, P21, P22, P25, P27, P28, P32, P36, P39, P49, P51, P53, P54, P57, P58, P59, P60, P62, P66, P68 |

### Exact auxiliary inventory

Coefficient vectors are in descending degree order. Every vector is its own complete irreducible factorization. The audit JSON also gives each exact weight by row.

| ID | Coefficient vector | Degree | Constant | Reference pool |
|---|---|---:|---:|---|
| P01 | `[1, -6, 19, -43, 78, -121, 168, -216, 260, -293, 308, -302, 276, -235, 183, -126, 73, -34, 12, -4, 2, -1]` | 21 | -1 | Yes |
| P02 | `[1, -6, 20, -48, 92, -146, 196, -226, 227, -200, 156, -108, 66, -35, 17, -8, 4, -2, 1]` | 18 | 1 | Yes |
| P03 | `[1, -5, 12, -20, 25, -24, 17, -9, 3, -1, 1, -1]` | 11 | -1 | Yes |
| P04 | `[1, -5, 13, -24, 34, -38, 34, -25, 15, -8, 4, -1, -3, 6, -7, 5, -2]` | 16 | -2 | Yes |
| P05 | `[1, -5, 13, -22, 26, -19, 1, 22, -43, 60, -73, 82, -83, 72, -50, 26, -8, 0, 1]` | 18 | 1 | Yes |
| P06 | `[1, -5, 14, -28, 44, -56, 60, -55, 42, -23, 3, 13, -18, 9, 8, -21, 24, -17, 7, -1]` | 19 | -1 | Yes |
| P07 | `[1, -5, 14, -28, 44, -55, 55, -43, 25, -9, 1, 1, -1, 1, 0, -1, 2, -2, 1]` | 18 | 1 | Yes |
| P08 | `[1, -5, 14, -28, 45, -61, 74, -85, 97, -112, 132, -156, 181, -200, 203, -181, 137, -84, 39, -12, 2]` | 20 | 2 | Yes |
| P09 | `[1, -5, 14, -28, 45, -60, 69, -71, 69, -65, 61, -54, 42, -26, 12, -2, -1, 0, 1]` | 18 | 1 | Yes |
| P10 | `[1, -5, 14, -28, 46, -66, 87, -107, 123, -131, 133, -134, 138, -140, 130, -99, 54, -12, -11, 14, -6, 0, 1]` | 22 | 1 | Yes |
| P11 | `[1, -5, 14, -27, 40, -46, 42, -30, 18, -11, 12, -16, 20, -21, 21, -18, 14, -8, 3]` | 18 | 3 | **New** |
| P12 | `[1, -5, 15, -33, 58, -83, 99, -98, 80, -52, 26, -8, 0, 3, -4, 6, -6, 5, -2, 0, 1]` | 20 | 1 | Yes |
| P13 | `[1, -5, 15, -33, 59, -88, 113, -126, 124, -108, 86, -64, 48, -38, 33, -28, 23, -16, 10, -6, 4, -2, 1, -1]` | 23 | -1 | **New** |
| P14 | `[1, -4, 8, -11, 11, -8, 4, -2, 1, -1, 1, -1]` | 11 | -1 | Yes |
| P15 | `[1, -4, 9, -15, 21, -25, 26, -23, 16, -7, 1, 1, 0, -1, 1]` | 14 | 1 | **New** |
| P16 | `[1, -4, 9, -15, 21, -25, 27, -27, 25, -22, 20, -17, 13, -8, 3]` | 14 | 3 | Yes |
| P17 | `[1, -4, 9, -14, 17, -16, 12, -7, 3, 0, -1, 1, 0, -1, 1]` | 14 | 1 | **New** |
| P18 | `[1, -4, 9, -14, 17, -16, 12, -7, 3, 1, -4, 6, -6, 4, -1]` | 14 | -1 | **New** |
| P19 | `[1, -4, 9, -14, 17, -16, 12, -6, 0, 4, -3, -1, 5, -6, 4, -1]` | 15 | -1 | **New** |
| P20 | `[1, -4, 10, -19, 30, -40, 47, -48, 43, -34, 25, -17, 11, -6, 2]` | 14 | 2 | **New** |
| P21 | `[1, -3, 5, -6, 6, -5, 4, -3, 2, -1, 1]` | 10 | 1 | **New** |
| P22 | `[1, -3, 5, -6, 6, -5, 4, -2, 0, 1, -1, 1]` | 11 | 1 | Yes |
| P23 | `[1, -3, 5, -6, 6, -5, 5, -5, 4, -2, 1]` | 10 | 1 | Yes |
| P24 | `[1, -3, 5, -6, 6, -5, 5, -5, 5, -4, 2]` | 10 | 2 | Yes |
| P25 | `[1, -3, 5, -6, 6, -4, 2, -1, 0, 1]` | 9 | 1 | **New** |
| P26 | `[1, -3, 5, -6, 6, -4, 2, -1, 0, 2, -3, 4, -4, 2]` | 13 | 2 | Yes |
| P27 | `[1, -3, 5, -6, 6, -4, 2, -1, 1]` | 8 | 1 | Yes |
| P28 | `[1, -3, 5, -6, 6, -4, 2, -1, 1, -1, 1]` | 10 | 1 | Yes |
| P29 | `[1, -3, 5, -6, 7, -7, 7, -7, 6, -3, 1]` | 10 | 1 | **New** |
| P30 | `[1, -3, 5, -5, 2, 3, -6, 5, -1, -2, 2, 1, -3, 2, 1, -3, 3, -1]` | 17 | -1 | Yes |
| P31 | `[1, -3, 5, -5, 2, 4, -9, 11, -10, 8, -6, 5, -3, 1]` | 13 | 1 | **New** |
| P32 | `[1, -3, 5, -5, 3, 1, -4, 5, -4, 3, -1]` | 10 | -1 | **New** |
| P33 | `[1, -3, 5, -5, 4, -2, 0, 1]` | 7 | 1 | **New** |
| P34 | `[1, -3, 5, -5, 4, -2, 1, -1, 1]` | 8 | 1 | **New** |
| P35 | `[1, -3, 6, -9, 10, -8, 5, -2, 1, -1, 1]` | 10 | 1 | Yes |
| P36 | `[1, -3, 6, -9, 11, -11, 10, -8, 5, -2, 1]` | 10 | 1 | **New** |
| P37 | `[1, -3, 6, -9, 11, -11, 10, -8, 6, -4, 2]` | 10 | 2 | Yes |
| P38 | `[1, -3, 6, -9, 11, -11, 10, -8, 6, -4, 3, -1]` | 11 | -1 | Yes |
| P39 | `[1, -3, 6, -9, 11, -10, 7, -3, 0, 1]` | 9 | 1 | Yes |
| P40 | `[1, -3, 6, -9, 11, -9, 5, 0, -3, 4, -2, 2, -2, 2, -1, 1]` | 15 | 1 | Yes |
| P41 | `[1, -3, 6, -9, 12, -14, 16, -16, 14, -10, 6, -3, 2, -1]` | 13 | -1 | **New** |
| P42 | `[1, -2, 2, -2, 3, -3, 3, -2, 0, 1]` | 9 | 1 | Yes |
| P43 | `[1, -2, 2, -1, -1, 3, -2, 0, 2, -3, 2]` | 10 | 2 | Yes |
| P44 | `[1, -2, 2, -1, 0, 0, 2, -3, 2, 0, -1, 1]` | 11 | 1 | Yes |
| P45 | `[1, -2, 2, -1, 0, 1, -1, 0, 1]` | 8 | 1 | Yes |
| P46 | `[1, -2, 2, -1, 0, 1, -1, 1, -1, 1]` | 9 | 1 | Yes |
| P47 | `[1, -2, 2, -1, 0, 1, 0, -2, 3, -2, 1]` | 10 | 1 | Yes |
| P48 | `[1, -2, 2, -1, 0, 1, 0, -1, 1]` | 8 | 1 | Yes |
| P49 | `[1, -2, 2, -1, 1]` | 4 | 1 | **New** |
| P50 | `[1, -2, 2, -1, 1, -2, 4, -4, 2]` | 8 | 2 | Yes |
| P51 | `[1, -2, 2, -1, 1, -1, 1, -1, 1]` | 8 | 1 | Yes |
| P52 | `[1, -2, 3, -4, 5, -5, 5, -4, 2]` | 8 | 2 | Yes |
| P53 | `[1, -2, 3, -3, 2]` | 4 | 2 | Yes |
| P54 | `[1, -2, 3, -3, 2, -1, 1]` | 6 | 1 | Yes |
| P55 | `[1, -2, 3, -3, 2, -1, 1, -1, 2, -2, 1]` | 10 | 1 | Yes |
| P56 | `[1, -2, 3, -3, 2, 0, -1, 1, 0, -1, 1]` | 10 | 1 | Yes |
| P57 | `[1, -2, 3, -3, 3, -2, 2, -1, 0, 1]` | 9 | 1 | Yes |
| P58 | `[1, -2, 3, -3, 3, -1, 0, 0, 1]` | 8 | 1 | Yes |
| P59 | `[1, -1]` | 1 | -1 | Yes |
| P60 | `[1, -1, 0, 0, 1]` | 4 | 1 | Yes |
| P61 | `[1, -1, 0, 0, 1, 0, -1, 0, 1]` | 8 | 1 | Yes |
| P62 | `[1, -1, 0, 1]` | 3 | 1 | Yes |
| P63 | `[1, -1, 0, 1, -1, 0, 1]` | 6 | 1 | Yes |
| P64 | `[1, -1, 0, 1, -1, 1]` | 5 | 1 | Yes |
| P65 | `[1, -1, 0, 1, -1, 1, 0, -1, 1]` | 8 | 1 | Yes |
| P66 | `[1, -1, 1]` | 2 | 1 | Yes |
| P67 | `[1, -1, 1, -1, 0, 1]` | 5 | 1 | Yes |
| P68 | `[1, -1, 1, -1, 1]` | 4 | 1 | Yes |
| P69 | `[1, -1, 1, -1, 1, -1, 1]` | 6 | 1 | Yes |
| P70 | `[1, -1, 1, 0, 0, 0, 1]` | 6 | 1 | Yes |
| P71 | `[1, -1, 1, 0, 0, 1, 0, 0, 0, 1]` | 9 | 1 | Yes |
| P72 | `[1, 0, 0, 0, 1]` | 4 | 1 | **New** |
| P73 | `[1, 0, 1]` | 2 | 1 | Yes |
| P74 | `[2, -11, 33, -67, 100, -110, 86, -42, 13, -25, 74, -125, 145, -126, 87, -49, 24, -10, 3]` | 18 | 3 | Yes |

## Comparison with the submitted verification log

All 29 logged rational intervals, cap counts, and scalar margin floors agree with the independent checks. The logged minimum is the row 23 floor and is below the independently enclosed minimum of the scalar function. The log’s 29 hybrid Cayley totals, all 332 per-cap Cayley entries, the 29 arc subtotals, and the triangle and Fourier skip indices reconcile internally. [Submitted verification log](../verification.log)

The count replay exactly reproduced the hybrid totals of 45,559 Cayley cells and 9,914 Arb arcs, including every per-row hybrid arc subtotal and per-cap Cayley count.

**One count discrepancy.** The log’s final line gives 16,566 original-checker arcs. Running the original angular routine on every cap gives 16,588, an increase of 22. Each of the 11 triangle-certified caps uses exactly two arcs when forced through that routine. Allowing those 11 shortcuts, while still running the original arc routine on every Fourier cap, gives exactly the logged 16,566. The affected row/cap pairs are 15/12, 17/14, 18/11, 19/11, 20/12, 22/12, 23/12, 24/12, 25/14, 28/11, 29/11. All 332 cap results agree. [Count replay](count-replay.json)

The author’s joint interval counts are shown alongside the referee’s sum of cells for the two scalar functions. These are different partitions with different acceptance criteria. The author’s scalar partition was not replayed. Each logged floor was certified directly over the whole row. The referee’s direct arcs use the independent subdivision described below. The replay columns use the published predicates.

| Row | Author joint $u$ cells | Referee scalar cells | Replayed hybrid arcs | Replayed original arcs with shortcuts | Replayed original arcs on every cap | Referee direct arcs |
|---:|---:|---:|---:|---:|---:|---:|
| 01 | 67 | 9 | 228 | 228 | 228 | 261 |
| 02 | 192 | 11 | 281 | 281 | 281 | 403 |
| 03 | 67 | 5 | 280 | 280 | 280 | 310 |
| 04 | 43 | 10 | 186 | 385 | 385 | 530 |
| 05 | 27 | 4 | 169 | 311 | 311 | 351 |
| 06 | 32 | 4 | 358 | 628 | 628 | 730 |
| 07 | 64 | 5 | 396 | 637 | 637 | 773 |
| 08 | 16 | 2 | 400 | 615 | 615 | 722 |
| 09 | 32 | 3 | 379 | 579 | 579 | 679 |
| 10 | 16 | 2 | 398 | 587 | 587 | 692 |
| 11 | 32 | 3 | 354 | 557 | 557 | 671 |
| 12 | 16 | 2 | 412 | 636 | 636 | 747 |
| 13 | 8 | 2 | 354 | 558 | 558 | 654 |
| 14 | 8 | 2 | 360 | 545 | 545 | 646 |
| 15 | 16 | 2 | 356 | 539 | 541 | 656 |
| 16 | 9 | 2 | 400 | 591 | 591 | 694 |
| 17 | 18 | 3 | 455 | 674 | 676 | 829 |
| 18 | 128 | 6 | 366 | 720 | 722 | 1,187 |
| 19 | 64 | 4 | 377 | 666 | 668 | 996 |
| 20 | 17 | 4 | 398 | 668 | 670 | 841 |
| 21 | 16 | 2 | 351 | 596 | 596 | 696 |
| 22 | 64 | 3 | 402 | 712 | 714 | 1,044 |
| 23 | 460 | 19 | 395 | 792 | 794 | 1,193 |
| 24 | 32 | 3 | 401 | 763 | 765 | 970 |
| 25 | 8 | 8 | 333 | 640 | 642 | 732 |
| 26 | 168 | 8 | 252 | 659 | 659 | 937 |
| 27 | 64 | 5 | 327 | 638 | 638 | 726 |
| 28 | 32 | 3 | 272 | 556 | 558 | 638 |
| 29 | 32 | 3 | 274 | 525 | 527 | 616 |
| **Total** | **1,748** | **139** | **9,914** | **16,566** | **16,588** | **20,924** |

## What the checker proves

The checker reads the rational certificate and derives the tests from the proximity proof. It imports neither submitted certificate checker. The audit uses Python and python-flint 0.9.0. Rows are numbered from 1 and caps from 0. [Independent checker](audit.py) · [Proof](../../proximity/proof.md) · [Candidate data](../columns-lean.json) · [Reference data](../../proximity/columns.json)

- **Head.** The checker encloses \(q e^{a(1-x)}-x^3/(1-\sigma)-t(x)\) over the closed interval \(0\le x\le 1/2\), using the left-hand formula for \(t\) at \(1/2\). The definition of \(t(1-x)\) supplies the bound on \(1/2<x<1\). At \(x=1/2\) the coefficient estimate uses \(1/8<q\). The sign conditions give \(a>0\) and make the nonnegative bracket in \(t(x)\) decrease, so \(t(x)/x^3\) decreases.
- **Scalar endpoints and outward price.** The checker encloses both gaps in (7), the tangent coefficient \(1-2pKt_0\), and the lower bound \(b+(B-F)u/(CU)+\kappa(2/C-h/(2C^2))\) for the coefficient of \(\log M(P)\). It splits the scalar interval at every break of \(W(ju)\). Inside each piece it intersects the natural enclosure with a first-order Taylor enclosure formed from an interval derivative. The preliminary checks include positivity of \(W\), the Fejér comparison at \(3C\), and \(e^C>\theta^{3/2}\).
- **Inward strips and tail.** The affine interpolant of two circle caps is a harmonic function of \(-\log|z|\) on their annulus. Subtracting it from the subharmonic potential and using the maximum principle bounds the potential throughout that strip. On each closed parameter box, the checker uses the largest \(w=y/u\) for the two decreasing diagonal terms and the smallest \(w,y\) for the increasing proximity term. The first strip uses a finite upper bound for \(w\) to supply a lower bound all the way to \(y\downarrow 0\). Beyond the last circle, its cap bounds the disc. The checker verifies the value and slope in \(w\) of the affine lower bound that uses \(2\Gamma(w_*)(uw-\log 2)\). The last powered depth lies above \(\log 2\).
- **Direct circle bounds.** The checker validates disjoint discs around each irreducible factor's approximate roots by comparing the linear term in the shifted polynomial to the constant and all higher terms on the boundary. Rouché’s theorem gives one root per disc, and the disc count equals the degree. Real coefficients give reflection symmetry, so subdivisions parameterized by \(\phi/\pi\) cover the full circle via \(0\le\phi\le\pi\). On an arc with midpoint \(z_0\), radius \(r\), and angular half-width \(\delta\), a root \(\zeta\) is at distance at least \(|z_0-\zeta|-r\delta\). When this is positive the absolute second derivative of its log distance is bounded by \(r|\zeta|/(|z_0-\zeta|-r\delta)^2\). Otherwise the checker uses \(\log(|z_0-\zeta|+r\delta)\) as an upper bound on that entire arc. It sums the midpoint derivatives of the regular terms before taking their absolute value. All bounds enclose the continuous arc with outward rounding.
- **Fourier witnesses.** For each root put \(q=\min(r,|\zeta|)/\max(r,|\zeta|)\), and let \(s\) be the smaller of \(q\) and the supplied rational cutoff. The factor identity in the candidate README gives \(|1-qw|\le\sqrt{q/s}|1-sw|\) for \(|w|=1\). The power series truncated at degree \(n\) has tail at most \(s^{n+1}/((n+1)(1-s))\). Conjugation cancels the sine terms. The checker forms the rational witness square by exact integer autocorrelation, then bounds the sum of absolute cosine errors to certify the supplied residual. This check is separate from the direct circle proof. [Fourier witness specification](../README.md)
- **Factor exclusions.** The checker reconstructs each integer factorization and checks each irreducible factor. It tests the exact degree inequality, exact direct and inverse traces, unit-circle roots, the house threshold, and the monic unit condition. A Cayley substitution takes the circle minus \(-1\) to the real line. The rational gcd of the real and imaginary parts, followed by a Sturm count, detects a unit-circle root exactly. The point \(-1\) is checked by exact evaluation. The house test uses an exact rational comparison between a validated lower bound for a root modulus and a rounded-up rational bound for \(e^{CU}\). The unit-circle exclusion follows because an irreducible \(P\) with such a root shares a root with its reciprocal. The exact degree and trace exclusions follow from the tower law and the multiplicity formula in the reference proof.

The minima in the numerical records are enclosed by a lower bound over every accepted cell and an upper bound from evaluation at a point in the domain. The 512-bit ranking considers every quantity whose 256-bit lower bound can overlap the five smallest upper bounds. It uses point evaluation on monotone intervals when an Arb derivative proves the monotonicity. A Fourier residual is a fixed witness inequality, so it is enclosed directly. Raw margins have the units of their respective inequalities.

## Reproduction

Run the following from the referee-certificates directory.

    python -B audit.py --phase audit --cores 4
    python -B audit.py --phase refine --cores 4
    python -B replay_counts.py --cores 2

The count replay calls the published low-level arc and fixed-point routines to reproduce their partition decisions. The independent validity check uses [audit.py](audit.py). The runs set Windows BelowNormal priority, cap processor affinity, and run FLINT single-threaded. [256-bit run](run-256.log) · [512-bit run](run-512.log) · [Count replay](run-counts.log)
