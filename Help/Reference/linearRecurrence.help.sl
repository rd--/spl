# linearRecurrence

- _linearRecurrence(k, i, n)_

Answer the sequence of length _n_ obtained by iterating the linear recurrence with kernel _k_ starting with initial values _i_.

Solve an initial-value problem for a first-order difference equation with kernel _(-3, 1)_:

```
>>> linearRecurrence([-3L 1L], [7L 2L], 10L)
[7 2 1 -1 4 -13 43 -142 469 -1549]
```

Find the first few Fibonacci numbers,
also Erv Wilson’s Meru №1,
OEIS [A000045](http://oeis.org/A000045):

```
>>> linearRecurrence([1L 1L], [1L 1L], 13L)
[1 1 2 3 5 8 13 21 34 55 89 144 233]
```

`linearRecurrence` works if _i_ is a matrix:

```
>>> linearRecurrence(
>>> 	[1L 1L],
>>> 	[1L 2L; 2L 1L],
>>> 	10L
>>> )
[
	1 2; 2 1; 3 3; 5 4; 8 7; 13 11;
	21 18; 34 29; 55 47; 89 76
]
```

`linearRecurrence` works if _k_ and _i_ are both matrices:

```
>>> linearRecurrence(
>>> 	[1 1; 0 1:; 1 0; -1 1],
>>> 	[1 2; 2 1],
>>> 	6
>>> )
[1 2; 2 1; 4 2; 8 1; 13 -1; 20 -8]
```

Padovan sequence,
OEIS [A000931](http://oeis.org/A000931):

```
>>> linearRecurrence([0 1 1], [1 1 1], 10)
[1 1 1 2 2 3 4 5 7 9]
```

Lucas numbers,
OEIS [A000204](http://oeis.org/A000204):

```
>>> linearRecurrence([1 1], [1 3], 10)
[1 3 4 7 11 18 29 47 76 123]
```

Pell numbers,
OEIS [A000129](http://oeis.org/A000129):

```
>>> linearRecurrence([2 1], [0 1], 10)
[0 1 2 5 12 29 70 169 408 985]
```

Pell–Lucas numbers,
also called the companion Pell numbers,
OEIS [A002203](http://oeis.org/A002203):

```
>>> linearRecurrence([2 1], [2 2], 10)
[2 2 6 14 34 82 198 478 1154 2786]
```

Perrin sequence,
OEIS [A001608](http://oeis.org/A001608):

```
>>> linearRecurrence([0 1 1], [3 0 2], 10)
[3 0 2 3 2 5 5 7 10 12]
```

Jacobsthal sequence,
OEIS [A001045](https://oeis.org/A001045):

```
>>> linearRecurrence([1 2], [0 1], 36)
[
	0 1 1
	3 5 11
	21 43 85
	171 341 683
	1365 2731 5461
	10923 21845 43691
	87381 174763 349525
	699051 1398101 2796203
	5592405 11184811 22369621
	44739243 89478485 178956971
	357913941 715827883 1431655765
	2863311531 5726623061 11453246123
]
```

Lichtenberg sequence,
OEIS [A000975](https://oeis.org/A000975):

```
>>> linearRecurrence([2 1 -2], [0 1 2], 36)
[
	0 1 2
	5 10 21
	42 85 170
	341 682 1365
	2730 5461 10922
	21845 43690 87381
	174762 349525 699050
	1398101 2796202 5592405
	11184810 22369621 44739242
	89478485 178956970 357913941
	715827882 1431655765 2863311530
	5726623061 11453246122 22906492245
]
```

Arima sequence,
OEIS [A005578](https://oeis.org/A005578):

```
>>> linearRecurrence([2 1 -2], [1 1 2], 36)
[
	1 1 2
	3 6 11
	22 43 86
	171 342 683
	1366 2731 5462
	10923 21846 43691
	87382 174763 349526
	699051 1398102 2796203
	5592406 11184811 22369622
	44739243 89478486 178956971
	357913942 715827883 1431655766
	2863311531 5726623062 11453246123
]

>>> 0:12.collect { :n | (2 ^ n / 3).ceiling }
[1 1 2 3 6 11 22 43 86 171 342 683 1366]
```

Eulerian numbers,
OEIS [A000295](https://oeis.org/A000295):

```
>>> linearRecurrence([4 -5 2], [0 0 1], 34)
[
	0 0 1
	4 11 26
	57 120 247
	502 1013 2036
	4083 8178 16369
	32752 65519 131054
	262125 524268 1048555
	2097130 4194281 8388584
	16777191 33554406 67108837
	134217700 268435427 536870882
	1073741793 2147483616 4294967263
	8589934558
]
```

Mersenne numbers,
OEIS [A000225](https://oeis.org/A000225):

```
>>> linearRecurrence([3 -2], [1 3], 20)
[
	1 3 7 15 31
	63 127 255 511 1023
	2047 4095 8191 16383 32767
	65535 131071 262143 524287 1048575
]
```

Purkiss sequence,
OEIS [A051049](https://oeis.org/A051049):

```
>>> linearRecurrence([2 1 -2], [1 1 4], 31)
[
	1 1 4
	7 16 31
	64 127 256
	511 1024 2047
	4096 8191 16384
	32767 65536 131071
	262144 524287 1048576
	2097151 4194304 8388607
	16777216 33554431 67108864
	134217727 268435456 536870911
	1073741824
]
```

The tribonacci numbers,
OEIS [A001590](https://oeis.org/A001590):

```
>>> linearRecurrence([1 1 1], [0 1 0], 13)
[0 1 0 1 2 3 6 11 20 37 68 125 230]
```

The Narayana sequence,
also Erv Wilson’s Meru №2 (Meta-Pelog),
OEIS [A000930](https://oeis.org/A000930):

```
>>> linearRecurrence([1 0 1], [1 1 1], 19)
[
	  1   1   1   2   3
	  4   6   9  13  19
	 28  41  60  88 129
	189 277 406 595
]

>>> 595.0 / 406.0
1.0.supergoldenRatio
```

The third, fourth and fifth sequences in the series beginning Fibonacci sequence, Padovan sequence,
OEIS [A079398](https://oeis.org/A079398) &
OEIS [A103372](https://oeis.org/A103372) &
OEIS [A103373](https://oeis.org/A103373):

```
>>> linearRecurrence(
>>> 	[0 0 1 1], [0 1 1 1], 30
>>> )
[
	 0  1  1  1  1  2   2   2   3   4
	 4  5  7  8  9 12  15  17  21  27
	32 38 48 59 70 86 107 129 156 193
]

>>> linearRecurrence(
>>> 	[0 0 0 1 1], [1 1 1 1 1], 30
>>> )
[
	 1  1  1  1  1  2  2  2  2  3
	 4  4  4  5  7  8  8  9 12 15
	16 17 21 27 31 33 38 48 58 64
]

>>> linearRecurrence(
>>> 	[0 0 0 0 1 1], [1 1 1 1 1 1], 39
>>> )
[
	 1  1  1  1  1  1  2  2  2  2
	 2  3  4  4  4  4  5  7  8  8
	 8  9 12 15 16 16 17 21 27 31
	32 33 38 48 58 63 65 71 86
]
```

A kind of Lucas sequence,
the 4-Fibonacci sequence,
OEIS [A001076](https://oeis.org/A001076):

```
>>> linearRecurrence([4 1], [0 1], 20)
[
	0 1 4
	17 72 305
	1292 5473 23184
	98209 416020 1762289
	7465176 31622993 133957148
	567451585 2403763488 10182505537
	43133785636 182717648081
]

>>> 5.sqrt
>>> .continuedFraction(13)
>>> .convergents
>>> .denominator
[
	1 4
	17 72 305
	1292 5473 23184
	98209 416020 1762289
	7465176 31622993
]
```

Padovan’s spiral numbers,
also Erv Wilson’s Meru №3 (Meta-Slendro),
OEIS [A134816](https://oeis.org/A134816):

```
>>> linearRecurrence(
>>> 	[0 1 1], [1 1 1], 30
>>> )
[
	  1    1    1    2    2
	  3    4    5    7    9
	 12   16   21   28   37
	 49   65   86  114  151
	200  265  351  465  616
	816 1081 1432 1897 2513
]

>>> 2513.0 / 1897.0
1.0.plasticRatio
```

The same kernel _k=0,1,1_ with an alternate seed _s=0,1,2_,
OEIS [A007307](https://oeis.org/A007307):

```
>>> linearRecurrence(
>>> 	[0 1 1], [0 1 2], 30
>>> )
[
	  0    1    2    1    3
	  3    4    6    7   10
	 13   17   23   30   40
	 53   70   93  123  163
	216  286  379  502  665
	881 1167 1546 2048 2713
]

>>> 2713.0 / 2048.0
1.0.plasticRatio
```

Erv Wilson’s Meru №4,
OEIS [A003269](https://oeis.org/A003269),
the constant growth constant is
OEIS [A086106](https://oeis.org/A086106),
the second-smallest Pisot–Vijayaraghavan number:

```
>>> linearRecurrence(
>>> 	[1 0 0 1], [0 1 1 1], 30
>>> )
[
	   0    1    1    1    1
	   2    3    4    5    7
	  10   14   19   26   36
	  50   69   95  131  181
	 250  345  476  657  907
	1252 1728 2385 3292 4544
]

>>> 4544.0 / 3292.0
1.380277

>>> let c = 1.38027756909761411;
>>> let d = 0.39665063815920331;
>>> let n = 0:29;
>>> (d * (c ^ n) + 0.5).floor
[
	   0    1    1    1    1
	   2    3    4    5    7
	  10   14   19   26   36
	  50   69   95  131  181
	 250  345  476  657  907
	1252 1728 2385 3292 4544
]

>>> let p = Polynomial[-1 0 0 -1 1];
>>> p[1.38027756909761411567]
0.0
```

Erv Wilson’s Meru №5,
OEIS [A017817](https://oeis.org/A017817):

```
>>> linearRecurrence(
>>> 	[0 0 1 1], [1 0 0 1], 40
>>> )
[
	  1   0   0   1   1
	  0   1   2   1   1
	  3   3   2   4   6
	  5   6  10  11  11
	 16  21  22  27  37
	 43  49  64  80  92
	113 144 172 205 257
	316 377 462 573 693
]

>>> 89404037.0 / 73237462.0
3.harmoniousNumber
```

Erv Wilson’s Meru №6,
OEIS [A003520](https://oeis.org/A003520):

```
>>> linearRecurrence(
>>> 	[1 0 0 0 1], [1 1 1 1 1], 30
>>> )
[
	  1    1    1    1    1
	  2    3    4    5    6
	  8   11   15   20   26
	 34   45   60   80  106
	140  185  245  325  431
	571  756 1001 1326 1757
]

>>> 37343255690.0 / 28189589705.0
1.0.plasticRatio
```

Erv Wilson’s Meru №7,
OEIS [A001687](https://oeis.org/A001687):

```
>>> linearRecurrence(
>>> 	[0 1 0 0 1], [0 1 0 1 0], 30
>>> )
[
	 0  1  0  1  0  1  1  1   2   1
	 3  2  4  4  5  7  7 11  11  16
	18 23 29 34 45 52 68 81 102 126
]

>>> 42725841.0 / 34553692.0
1.2365057

>>> let p = Polynomial[-1 0 0 -1 0 1];
>>> p[1.236505703391499]
0.0
```

Erv Wilson’s Meru №8,
OEIS [A052920](https://oeis.org/A052920):

```
>>> linearRecurrence(
>>> 	[0 0 1 0 1], [1 0 0 1 0], 30
>>> )
[
	1  0  0  1  0  1  1  0  2  1
	1  3  1  3  4  2  6  5  5 10
	7 11 15 12 21 22 23 36 34 44
]
```

Erv Wilson’s Meru №9,
OEIS [A017827](https://oeis.org/A017827):

```
>>> linearRecurrence(
>>> 	[0 0 0 1 1], [1 0 0 0 1], 40
>>> )
[
	 1  0  0  0  1  1  0  0  1  2
	 1  0  1  3  3  1  1  4  6  4
	 2  5 10 10  6  7 15 20 16 13
	22 35 36 29 35 57 71 65 64 92
]
```

Odd indexed Pell numbers,
OEIS [A001653](https://oeis.org/A001653):

```
>>> linearRecurrence([6 -1], [1 5], 9)
[
	1 5 29 169 985
	5741 33461 195025 1136689
]

>>> (1.0, 3.0 .. 17.0).pellNumber
[
	1 5 29 169 985
	5741 33461 195025 1136689
]
```

Odd indexed Fibonacci numbers,
OEIS [A001519](https://oeis.org/A001519):

```
>>> linearRecurrence([3 -1], [1 1], 9)
[1 1 2 5 13 34 89 233 610]

>>> (-1, 1 .. 15).fibonacci
[1 1 2 5 13 34 89 233 610]
```

Edge count of the king graph,
OEIS [A002943](https://oeis.org/A002943):

```
>>> linearRecurrence([3 -3 1], [0 6 20], 16)
[
	  0   6  20  42  72
	110 156 210 272 342
	420 506 600 702 812
	930
]
```

Regions obtained by joining _n_ points around a circle by straight lines,
OEIS [A000127](https://oeis.org/A000127):

```
>>> linearRecurrence(
>>> 	[5 -10 10 -5 1],
>>> 	[1 2 4 8 16],
>>> 	44
>>> )
[
	     1      2      4      8    16
	    31     57     99    163   256
	   386    562    794   1093  1471
	  1941   2517   3214   4048  5036
	  6196   7547   9109  10903 12951
	 15276  17902  20854  24158 27841
	 31931  36457  41449  46938 52956
	 59536  66712  74519  82993 92171
	102091 112792 124314 136698
]
```

Third step of the Josephus sieve,
OEIS [A056530](https://oeis.org/A056530):

```
>>> linearRecurrence(
>>> 	[1 0 1 -1],
>>> 	[1 3 7 13],
>>> 	60
>>> )
[
	  1   3   7  13  15
	 19  25  27  31  37
	 39  43  49  51  55
	 61  63  67  73  75
	 79  85  87  91  97
	 99 103 109 111 115
	121 123 127 133 135
	139 145 147 151 157
	159 163 169 171 175
	181 183 187 193 195
	199 205 207 211 217
	219 223 229 231 235
]
```

Central polygonal numbers,
OEIS [A000124](https://oeis.org/A000124):

```
>>> linearRecurrence([3 -3 1], [1 2 4], 53)
[
	   1    2    4    7   11
	  16   22   29   37   46
	  56   67   79   92  106
	 121  137  154  172  191
	 211  232  254  277  301
	 326  352  379  407  436
	 466  497  529  562  596
	 631  667  704  742  781
	 821  862  904  947  991
	1036 1082 1129 1177 1226
	1276 1327 1379
]

>>> linearRecurrence([3 -3 1], [1 2 4], 53)
>>> .differences
[1 .. 52]
```

Tetranacci numbers,
OEIS [A000078](https://oeis.org/A000078):

```
>>> linearRecurrence(
>>> 	[1 1 1 1], [0 0 0 1], 25
>>> )
[
	0 0 0 1 1
	2 4 8 15 29
	56 108 208 401 773
	1490 2872 5536 10671 20569
	39648 76424 147312 283953 547337
]
```

Triangular numbers that are square numbers,
OEIS [A001108](https://oeis.org/A001108):

```
>>> linearRecurrence([7 -7 1], [0 1 8], 12)
[
	0 1 8 49 288 1681 9800 57121 332928
	1940449 11309768 65918161
]
```

Number of triangular partitions,
OEIS [A001840](https://oeis.org/A001840):

```
>>> linearRecurrence(
>>> 	[2 -1 1 -2 1], [0 1 2 3 5], 23
>>> )
[
	 0  1  2  3  5  7  9 12 15 18
	22 26 30 35 40 45 51 57 63 70
	77 84 92
]
```

Site swap pattern _26120123456_,
OEIS [A065171](https://oeis.org/A065171):

```
>>> linearRecurrence(
>>> 	[0 0 0 2 0 0 0 -1],
>>> 	[1 4 2 8 3 12 6 16],
>>> 	69
>>> )
[
	  1   4   2   8   3
	 12   6  16   5  20
	 10  24   7  28  14
	 32   9  36  18  40
	 11  44  22  48  13
	 52  26  56  15  60
	 30  64  17  68  34
	 72  19  76  38  80
	 21  84  42  88  23
	 92  46  96  25 100
	 50 104  27 108  54
	112  29 116  58 120
	 31 124  62 128  33
	132  66 136  35
]
```

Numerators of continued fraction convergents to √2,
also called Pell-Lucas numbers,
OEIS [A001333](https://oeis.org/A001333):

```
>>> linearRecurrence([2 1], [1 1], 12)
[1 1 3 7 17 41 99 239 577 1393 3363 8119]
```

denominators of continued fraction convergents to √2,
[A000129](https://oeis.org/A000129):

```
>>> linearRecurrence([2 1], [0 1], 12)
[0 1 2 5 12 29 70 169 408 985 2378 5741]
```

Number of indecomposable ground-state three-ball juggling sequences of period _n_,
OEIS [A084519](https://oeis.org/A084519):

```
>>> linearRecurrence([3 2 2], [1 1 3], 10)
[1 1 3 13 47 173 639 2357 8695 32077]
```

Number of distributive lattices,
OEIS [A006356](https://oeis.org/A006356):

```
>>> linearRecurrence([2 1 -1], [1 3 6], 11)
[1 3 6 14 31 70 157 353 793 1782 4004]
```

First few terms of
OEIS [A000285](https://oeis.org/A000285):

```
>>> linearRecurrence([1 1], [1 4], 15)
[
	1 4 5 9 14 23 37 60 97 157 254 411
	665 1076 1741
]
```

Number of 2×2 square partitions of _n_,
OEIS [A008763](https://oeis.org/A008763):

```
>>> linearRecurrence(
>>> 	[1 2 -1 -2 -1 2 1 -1],
>>> 	[0 0 0 0 1 1 3 4],
>>> 	57
>>> )
[
	0 0 0 0 1 1 3 4 7 9 14 17 24 29 38 45
	57 66 81 93 111 126 148 166 192 214
	244 270 305 335 375 410 455 495 546
	591 648 699 762 819 889 952 1029
	1099 1183 1260 1352 1436 1536 1628
	1736 1836 1953 2061 2187 2304 2439
]
```

Signed Fibonacci numbers,
OEIS [A039834](https://oeis.org/A039834):

```
>>> linearRecurrence([-1 1], [1 1], 20)
[
	1 1 0 1 -1
	2 -3 5 -8 13
	-21 34 -55 89 -144
	233 -377 610 -987 1597
]
```

Number of partitions of _n_ into odd parts less than or equal to five,
OEIS [A008672](https://oeis.org/A008672):

```
>>> linearRecurrence(
>>> 	[1 0 1 -1 1 -1 0 -1 1],
>>> 	[1 1 1  2 2  3 4  4 5],
>>> 	51
>>> )
[
	 1  1  1  2  2  3  4  4  5  6
	 7  8  9 10 11 13 14 15 17 18
	20 22 23 25 27 29 31 33 35 37
	40 42 44 47 49 52 55 57 60 63
	66 69 72 75 78 82 85 88 92 95
	99
]
```

Zero followed by powers of two,
OEIS [A131577](https://oeis.org/A131577):

```
>>> linearRecurrence([2 0], [0 1], 13)
[0 1 2 4 8 16 32 64 128 256 512 1024 2048]
```

_i=ᴙ(k)_,
OEIS [A054413](https://oeis.org/A054413):

```
>>> linearRecurrence([7 1], [1 7], 8)
[1 7 50 357 2549 18200 129949 927843]
```

OEIS [A024206](https://oeis.org/A024206):

```
>>> linearRecurrence(
>>> 	[2 0 -2 1], [0 1 3 5], 15
>>> )
[0 1 3 5 8 11 15 19 24 29 35 41 48 55 63]

>>> [0 1 2 2 3 3 4 4 5 5 6 6 7 7 8]
>>> .prefixSum
[0 1 3 5 8 11 15 19 24 29 35 41 48 55 63]
```

Generalized octagonal numbers,
OEIS [A001082](https://oeis.org/A001082):

```
>>> [1 2 -2 -1 1].linearRecurrence(
>>> 	[0 1 5 8 16], 14
>>> )
[0 1 5 8 16 21 33 40 56 65 85 96 120 133]
```

First differences are
OEIS [A022998](https://oeis.org/A022998):

```
>>> [1 2 -2 -1 1].linearRecurrence(
>>> 	[0 1 5 8 16], 17
>>> ).differences
[1 4 3 8 5 12 7 16 9 20 11 24 13 28 15 32]

>>> [1:15:2, 4:32:4].interleave
[1 4 3 8 5 12 7 16 9 20 11 24 13 28 15 32]
```

Octahedral numbers,
OEIS [A005900](https://oeis.org/A005900):

```
>>> [4 -6 4 -1].linearRecurrence(
>>> 	[0, 1, 6, 19], 10
>>> )
[0 1 6 19 44 85 146 231 344 489]
```

Central polygonal numbers,
OEIS [A002061](https://oeis.org/A002061):

```
>>> linearRecurrence([3 -3 1], [1 1 3], 14)
[1 1 3 7 13 21 31 43 57 73 91 111 133 157]
```

Pentanacci numbers,
OEIS [A001591](https://oeis.org/A001591),
and constant,
OEIS [A103814](https://oeis.org/A103814):

```
>>> [1 1 1 1 1].linearRecurrence(
>>> 	[0 0 0 0 1], 21
>>> )
[
	0 0 0 0 1 1 2 4 8 16 31 61 120 236
	464 912 1793 3525 6930 13624 26784
]

>>> 26784.0 / 13624.0
1.9659

>>> 1.pentanacciConstant
1.9659
```

Hexanacci numbers,
OEIS [A001592](https://oeis.org/A001592),
and constant,
OEIS [A118427](https://oeis.org/A118427):

```
>>> [1 1 1 1 1 1].linearRecurrence(
>>> 	[0 0 0 0 0 1], 21
>>> )
[
	0 0 0 0 0 1 1 2 4 8 16 32 63 125
	248 492 976 1936 3840 7617 15109
]

>>> 15109.0 / 7617.0
1.98358

>>> 1.hexanacciConstant
1.98358
```

Heptanacci numbers,
OEIS [A122189](https://oeis.org/A122189),
or,
without zeroes,
OEIS [A066178](https://oeis.org/A066178),
and constant,
OEIS [A118428](https://oeis.org/A118428):

```
>>> [1 1 1 1 1 1 1].linearRecurrence(
>>> 	[0 0 0 0 0 0 1], 23
>>> )
[
	0 0 0 0 0 0 1 1 2 4 8 16 32 64
	127 253 504 1004 2000 3984 7936
	15808 31489
]

>>> 31489.0 / 15808.0
1.99196

>>> 1.heptanacciConstant
1.99196
```

The two-Stöhr sequence,
a zero-additive sequence,
OEIS [A033627](https://oeis.org/A033627):

```
>>> [2 -1].linearRecurrence([1 2 4 7], 15)
[1 2 4 7 10 13 16 19 22 25 28 31 34 37 40]

>>> [1 2] ++ 4:40:3
[1 2 4 7 10 13 16 19 22 25 28 31 34 37 40]
```

The three-Stöhr sequence,
OEIS [A026474](https://oeis.org/A026474):

```
>>> [2 -1].linearRecurrence(
>>> 	[1 2 4 8 15], 15
>>> )
[1 2 4 8 15 22 29 36 43 50 57 64 71 78 85]

>>> [1 2 4 8] ++ 15:85:7
[1 2 4 8 15 22 29 36 43 50 57 64 71 78 85]
```

The four-Stöhr sequence,
OEIS [A026474](https://oeis.org/A026474):

```
>>> [2 -1].linearRecurrence(
>>> 	[1 2 4 8 16 31], 14
>>> )
[1 2 4 8 16 31 46 61 76 91 106 121 136 151]
```

The odd numbers interleaved with their negations,
OEIS [A296063](https://oeis.org/A296063):

```
>>> [-1 1 1].linearRecurrence([1 -1 3], 15)
[1 -1 3 -3 5 -5 7 -7 9 -9 11 -11 13 -13 15]
```

The odd numbers interleaved with their negations,
initially odd,
OEIS [A130472](https://oeis.org/A130472):

```
>>> [-1 1 1].linearRecurrence([0 -1 1], 15)
[0 -1 1 -2 2 -3 3 -4 4 -5 5 -6 6 -7 7]
```

The even numbers repeated,
with alternating signs,
OEIS [A137501](https://oeis.org/A137501):

```
>>> [-1 1 1].linearRecurrence([0 0 2], 15)
[0 0 2 -2 4 -4 6 -6 8 -8 10 -10 12 -12 14]
```

Limit sequence for positive root of _1+x-x^3_,
OEIS [A052954](https://oeis.org/A052954):

```
>>> [1 1 0 -1].linearRecurrence(
>>> 	[2 1 2 2], 18
>>> )
[2 1 2 2 2 3 3 4 5 6 8 10 13 17 22 29 38 50]
```

Number of different positive braids with _n_ crossings of three strands,
OEIS [A005251](https://oeis.org/A005251):

```
>>> [2 -1 1].linearRecurrence([0 1 1], 15)
[0 1 1 1 2 4 7 12 21 37 65 114 200 351 616]
```

Number of circular binary sequences of length _n_ with an odd number of zeroes and no consecutive ones,
OEIS [A366043](https://oeis.org/A366043):

```
>>> [0 1 2 1].linearRecurrence([0 1 2 1], 15)
[0 1 2 1 4 6 8 15 24 37 62 100 160 261 422]
```

Numbers _n_ such that the _n_-th triangular number is a product of two consecutive integers,
OEIS [A001652](https://oeis.org/A001652),
and partial sums,
OEIS [A089950](https://oeis.org/A089950):

```
>>> [7 -7 1].linearRecurrence([0 3 20], 8)
[0 3 20 119 696 4059 23660 137903]

>>> [7 -7 1].linearRecurrence([0 3 20], 8)
>>> .prefixSum
[0 3 23 142 838 4897 28557 166460]
```

_(n+1)(2-n)/2_,
OEIS [A080956](https://oeis.org/A080956):

```
>>> linearRecurrence([3 -3 1], [1 1 0], 13)
[1 1 0 -2 -5 -9 -14 -20 -27 -35 -44 -54 -65]

>>> let n = 0:12;
>>> (n + 1) * (2 - n) / 2
[1 1 0 -2 -5 -9 -14 -20 -27 -35 -44 -54 -65]
```

Number of compositions of _n_ with at least one even part,
OEIS [A027934](https://oeis.org/A027934):

```
>>> [3 -1 -2].linearRecurrence([0 1 2], 12)
[0 1 2 5 11 24 51 107 222 457 935 1904]
```

A floretion-generated sequence relating to centered square numbers,
OEIS [A104563](https://oeis.org/A104563):

```
>>> [3 -4 4 -3 1].linearRecurrence(
>>> 	[0 1 3 5 8], 15
>>> )
[0 1 3 5 8 13 19 25 32 41 51 61 72 85 99]
```

Keith sequence for the number one-hundred and ninety-seven,
OEIS [A186830](https://oeis.org/A186830):

```
>>> [1 1 1].linearRecurrence([1 9 7], 11)
[1 9 7 17 33 57 107 197 361 665 1223]
```

Fibonacci sequence beginning _1,9_,
OEIS [A022099](https://oeis.org/A022099):

```
>>> [1 1].linearRecurrence([1 9], 11)
[1 9 10 19 29 48 77 125 202 327 529]
```

Interleave denominators and numerators of convergents to _√2_,
OEIS [A002965](https://oeis.org/A002965):

```
>>> linearRecurrence(
>>> 	[0 2 0 1],
>>> 	[0 1 1 1],
>>> 	22
>>> )
[
	0 1
	1 1
	2 3
	5 7
	12 17
	29 41
	70 99
	169 239
	408 577
	985 1393
	2378 3363
]
```

Plain Bob Minimus,
OEIS [A090281](https://oeis.org/A090281):

```
>>> [1 0 0 -1 1].linearRecurrence(
>>> 	[1 2 3 4 4], 16
>>> )
[1 2 3 4 4 3 2 1 1 2 3 4 4 3 2 1]
```

The Faase sequence,
OEIS [A003688](https://oeis.org/A003688):

```
>>> [3 1].linearRecurrence([1 4], 10)
[1 4 13 43 142 469 1549 5116 16897 55807]
```

Bronze Fibonacci numbers,
OEIS [A006190](https://oeis.org/A006190):

```
>>> [3 1].linearRecurrence([0 1], 10)
[0 1 3 10 33 109 360 1189 3927 12970]
```

An elephant sequence,
OEIS [A006138](https://oeis.org/A006138):

```
>>> [1 3].linearRecurrence([1 2], 10)
[1 2 5 11 26 59 137 314 725 1667]
```

Number of distributive lattices,
OEIS [A006359](https://oeis.org/A006359):

```
>>> [3 6 -4 -5 1 1].linearRecurrence(
>>> 	[1 6 21 91 371 1547], 13
>>> )
[
	1 6 21 91 371
	1547 6405 26585 110254 457379
	1897214 7869927 32645269
]
```

Dying rabbits,
OEIS [A023434](https://oeis.org/A023434):

```
>>> [1 1 0 -1].linearRecurrence(
>>> 	[0 1 1 2], 15
>>> )
[0 1 1 2 3 4 6 8 11 15 20 27 36 48 64]
```

The number of _n_-tosses having a run of three or more heads for a fair coin,
OEIS [A050231](https://oeis.org/A050231):

```
>>> [3 -1 -1 -2].linearRecurrence(
>>> 	[0 0 1 3], 10
>>> )
[0 0 1 3 8 20 47 107 238 520]
```

Fixed points of Pisano periods,
OEIS [A235702](https://oeis.org/A235702):

```
>>> [5].linearRecurrence([1 24], 11)
[
	1 24 120 600
	3000 15000 75000 375000
	1875000 9375000 46875000
]
```

Bisection of Lucas sequence,
OEIS [A002878](https://oeis.org/A002878):

```
>>> linearRecurrence([3 -1], [1 4], 30)
[
	1 4
	11 29
	76 199
	521 1364
	3571 9349
	24476 64079
	167761 439204
	1149851 3010349
	7881196 20633239
	54018521 141422324
	370248451 969323029
	2537720636 6643838879
	17393796001 45537549124
	119218851371 312119004989
	817138163596 2139295485799
]
```

Primes in the bisection of the Lucas sequence,
OEIS [A285992](https://oeis.org/A285992):

```
>>> linearRecurrence([3 -1], [1 4], 30)
>>> .select(isPrime/1)
[
	11 29
	199 521
	3571 9349
	3010349 54018521
	370248451 6643838879
	119218851371
]
```

A generalized Binet continuation of a second-order linear recurrence,
OEIS [A396201](https://oeis.org/A396201):

```
>>> [-1 1].linearRecurrence([1 3], 13)
[1 3 -2 5 -7 12 -19 31 -50 81 -131 212 -343]
```

Reflected tribonacci numbers,
OEIS [A057597](https://oeis.org/A057597):

```
>>> [-1 -1 1]
>>> .linearRecurrence([0 0 1], 23)
[
	  0    0   1   -1   0
	  2   -3   1    4  -8
	  5    7 -20   18   9
	-47   56   0 -103 159
	-56 -206 421
]
```

Reflected tetranacci numbers,
OEIS [A074058](https://oeis.org/A074058):

```
>>> [-1 -1 -1 1]
>>> .linearRecurrence([4 -1 -1 -1], 23)
[
	4 -1 -1 -1 7 -6 -1 -1 15 -19
	4 -1 31 -53 27 -6 63 -137 107 -39
	132 -337 351
]
```

Characteristic function of odd and even numbers,
OEIS [A000035](https://oeis.org/A000035) and
OEIS [A059841](https://oeis.org/A059841):

```
>>> [0 1].linearRecurrence([0 1], 13)
[0 1 0 1 0 1 0 1 0 1 0 1 0]

>>> [0 1].linearRecurrence([1 0], 13)
[1 0 1 0 1 0 1 0 1 0 1 0 1]
```

Draw spiral:

~~~spl svg=A
let k = [(1.pi.i / 2.sqrt).exp, 1.i] / 1.1;
let i = [1, 1];
linearRecurrence(k, i, 100)
.collect(realImaginary/1)
.Line
~~~

![](Help/Image/linearRecurrence-A.svg)

Molien series of binary octahedral group of order 48,
OEIS [A008647](http://oeis.org/A008647):

~~~spl svg=B oeis=A008647
linearRecurrence(
	[0 0 1 1 0 0 -1],
	[1 0 0 0 1 0 1],
	7 * 12
).stepPlot
~~~

![](Help/Image/linearRecurrence-B.svg)

Twelfth-order linear recurrence for sixth-order alternating sum,
OEIS [A051794](https://oeis.org/A051794):

~~~spl svg=C oeis=A051794
linearRecurrence(
	[0 -1 0 -1 0 -1 0 1 0 1 0 1],
	[1 1 1 1 1 1 0 1 1 1 1 1],
	100
).discretePlot.logScale
~~~

![](Help/Image/linearRecurrence-C.svg)

Eighth-order linear recurrence for fourth-order alternating sum,
OEIS [A051793](https://oeis.org/A051793):

~~~spl svg=D oeis=A051793
[0 -1 0 -1 0 1 0 1].linearRecurrence(
	[1 1 1 1 0 1 1 1],
	115
).discretePlot.logScale
~~~

![](Help/Image/linearRecurrence-D.svg)

Expansion of exponential generating function _sin(x)*exp(x)_,
also Lucas _U(2,2)_ sequence,
OEIS [A009545](https://oeis.org/A009545):

~~~spl svg=E oeis=A009545
linearRecurrence([2L -2L], [0L 1L], 110L)
.discretePlot.logScale
~~~

![](Help/Image/linearRecurrence-E.svg)

Expansion of exponential generating function _cos(x)/exp(x)_,
OEIS [A009116](https://oeis.org/A009116):

~~~spl svg=F oeis=A009116
linearRecurrence([-2L -2L], [1L -1L], 110L)
.discretePlot.logScale
~~~

![](Help/Image/linearRecurrence-F.svg)

A knot sequence,
OEIS [A099254](https://oeis.org/A099254):

~~~spl svg=G oeis=A099254
[2 -3 2 -1].linearRecurrence(
	[1 2 1 -2], 85
).discretePlot
~~~

![](Help/Image/linearRecurrence-G.svg)

Lexicographically earliest sequence such that _|a(n+1)-a(n)|_ is a square,
OEIS [A277616](https://oeis.org/A277616):

~~~spl svg=H oeis=A277616
[1 0 0 0 0 0 0 0 0 0 0 0 1 -1]
.linearRecurrence(
	[0 4 8 12 3 7 11 2 6 10 1 5 9 13],
	85
).discretePlot
~~~

![](Help/Image/linearRecurrence-H.svg)

Scaled Chebyshev U-polynomials evaluated at _√3/2_,
OEIS [A057083](https://oeis.org/A057083):

~~~spl svg=I oeis=A057083
[3 -3].linearRecurrence([1 3], 66)
.discretePlot.logScale
~~~

![](Help/Image/linearRecurrence-I.svg)

Length of the continued fraction for _⌊(F(n)*φ)/F(n)_,
where _F_ is the Fibonacci function,
OEIS [A057083](https://oeis.org/A057083):

~~~spl svg=J oeis=A057083
[0 1 0 1 0 -1].linearRecurrence(
	[1 1 2 2 4 2 6 4], 65
).discretePlot
~~~

![](Help/Image/linearRecurrence-J.svg)

The odd numbers interleaved with their negations,
OEIS [A296063](https://oeis.org/A296063):

~~~spl svg=K oeis=A296063
[-1 1 1].linearRecurrence(
	[1 -1 3], 65
).discretePlot
~~~

![](Help/Image/linearRecurrence-K.svg)

A permutation of the integers,
two positives then one negative,
OEIS [A166711](https://oeis.org/A166711):

~~~spl svg=L oeis=A166711 permutation
[0 0 2 0 0 -1].linearRecurrence(
	[0 1 2 -1 3 4], 85
).discretePlot
~~~

![](Help/Image/linearRecurrence-L.svg)

A permutation of the integers,
three positives then two negatives,
OEIS [A166871](https://oeis.org/A166871):

~~~spl svg=M oeis=A166871 permutation
[0 0 0 0 2 0 0 0 0 -1].linearRecurrence(
	[0 1 2 3 -1 -2 4 5 6 -3], 85
).discretePlot
~~~

![](Help/Image/linearRecurrence-M.svg)

Interleave _n_ and _1-n_,
OEIS [A097140](https://oeis.org/A097140):

~~~spl svg=N oeis=A097140
[-1 1 1].linearRecurrence([0 1 1], 85)
.discretePlot
~~~

![](Help/Image/linearRecurrence-N.svg)

_-1^n/4-(2n-3)/4+C(1,n)-C(0,n)_,
OEIS [A168050](https://oeis.org/A168050):

~~~spl svg=O oeis=A168050
[1 1 -1].linearRecurrence(
	[1 1 0 -1 -1], 65
).discretePlot
~~~

![](Help/Image/linearRecurrence-O.svg)

Reflected tribonacci numbers,
OEIS [A057597](https://oeis.org/A057597):

~~~spl svg=P oeis=A057597
[-1 -1 1].linearRecurrence([0 0 1], 83)
.discretePlot
.logScale
~~~

![](Help/Image/linearRecurrence-P.svg)

* * *

See also: shiftRegisterSequence

Guides: Integer Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/LinearRecurrenceEquation.html)
[2](https://reference.wolfram.com/language/ref/LinearRecurrence.html),
_OEIS_
[1](http://oeis.org/A000931)
[2](http://oeis.org/A000204)
[3](http://oeis.org/A000129)
[4](http://oeis.org/A002203)
[5](http://oeis.org/A001608)
[6](http://oeis.org/A000124)
[7](http://oeis.org/A065171)
[8](http://oeis.org/A084519)
[9](http://oeis.org/A006356),
_W_
[1](https://en.wikipedia.org/wiki/Recurrence_relation)
[2](https://en.wikipedia.org/wiki/Linear_recurrence_with_constant_coefficients)
[3](https://en.wikipedia.org/wiki/Constant-recursive_sequence)
