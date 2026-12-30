# power

- _m ^ n_

Answers the number _m_ raised to the power of _n_.
The operator form is `^`.

At `Integer`:

```
>>> 2L ^ 2L
4L

>>> 2L ^ 3L
8L
```

At `Float`:

```
>>> 2.0.square ^ 3.0
64.0

>>> 2.0 ^ 12.0
4096.0
```

Fractional base and exponent:

```
>>> 3.0 ^ 4.5
140.30

>>> 3.0 ^ 9/2
140.30

>>> 3.4 ^ 5.0
454.35

>>> 3.4 ^ 5.6
946.85
```

Relation to `iterate` and `times`:

```
>>> 3 ^ 17
129140163

>>> let n = 3;
>>> let m = 17;
>>> { :x | x * n }.iterate(1, m)
129140163
```

With negative exponent:

```
>>> 2 ^ -1
1/2

>>> 2 ^ -3
1/8

>>> [5 10 2] ^ [-2 -3 -4]
[1/25 1/1000 1/16]
```

Answers large `Integer` values for small _m_ and _n_:

```
>>> 2L ^ 100L
1267650600228229401496703205376L

>>> -2L ^ 111L
-2596148429267413814265248164610048L

>>> 23L ^ 23L
20880467999847912034355032910567L
```

`Integer` exponent at `Float`:

```
>>> 2.5 ^ 3L
15.625
```

At `Fraction`:

```
>>> [5/1 10/1 2/1] ^ [-2L -3L -4L]
[1/25 1/1000 1/16]

>>> [5L 10L 2L] ^ [-2/1 -3/1 -4/1]
[1/25 1/1000 1/16]

>>> 9/1 ^ [-3L -2L -1L]
[1/729 1/81 1/9]

>>> 9L ^ [-3/1 -2/1 -1/1]
[1/729 1/81 1/9]
```

`Float` base and `Fraction` exponent:

```
>>> 2.5 ^ 3/4
1.988

>>> 2.0 ^ 3/4
1.6818
```

Note that floating point errors are introduced for small _m_ and _n_:

```
>>> 13L ^ 16L
665416609183179841L

>>> Float(13L ^ 16L)
665416609183179900.0
```

Zero to the power of a real zero is defined to be one,
at both `Integer` and `Float`:

```
>>> 0L ^ 0L
1

>>> 0.0 ^ 0.0
1.0

>>> -9L:9L ^ 0L
[1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1]
```

Zero to the power of a complex zero is defined to be `NaN`:

```
>> 0.0 ^ 0J0
NaN

>> 0L ^ 0J0
NaN

>> 0J0 ^ 0J0
NaN
```

Fractional exponents:

```
>>> 4L ^ 1/2
2/1

>>> 8L ^ 1/3
2/1

>>> 2.0 ^ 1/2
1.4142

>>> 2.0 ^ 1/12
1.05946

>>> -3L ^ 5/7
-1.36656J1.71362
```

Signed exponents:

```
>>> 3L ^ -2L
1/9

>>> 2.0 ^ -1/2
0.707107
```

Signed bases:

```
>>> -7L ^ 2L
49

>>> -7L ^ 3L
-343
```

Negative base, non-integer exponent:

```
>>> (-7.0 ^ 0.5).isComplex
true

>>> (-7L ^ 1/2, 7.sqrt)
(0J2.6457, 2.6457)

>>> -9L ^ 1/2
0J3

>>> -5.0 ^ 0.5
0.J(5.sqrt)

>>> -1.0 ^ 1/2
0J1

>>> -1L ^ 1/3
0.5J0.866

>>> -1L ^ 4/7
-0.222521J0.974928
```

At `Complex`:

```
>>> 1J1 ^ 1J1
0.273957J0.583701

>>> let a = 0.25.pi + (0.5 * 2.log);
>>> 2.sqrt * -0.25.pi.exp * (a.cos + a.sin.I)
0.273957J0.583701

>>> 1I ^ 1I
-0.5.pi.exp

>>> (1I ^ 1I).log + 1/2.pi
0

>>> 2 ^ 1I
0.769239J0.638961

>>> 1I ^ 2
-1J0

>>> 2 ^ (0J1 ^ 2)
0.5J0

>>> -5J0 ^ 0.5
0.J(5.sqrt)

>>> 1J1 ^ 1:11
[
	1J1 0J2 -2J2 -4J0 -4J-4
	0J-8 8J-8 16J0 16J16 0J32
	-32J32
]

>>> 0J0 ^ 0
1J0

>>> 1.5J2.3 ^ 3L
-20.430J3.358

>>> -0.5J0 ^ 2.0
0.25J0
```

Complex number powers of _i_:

```
>>> 1I ^ [0 1 2 3 4 5]
[1J0 1I -1J0 0J-1 1J0 0J1]
```

De Moivre’s formula:

```
>>> let x = 1/6.pi;
>>> let n = 2;
>>> (x.cos + x.sin.I) ^ n
(n * x).cos + (n * x).sin.I
```

Threads elementwise over lists and matrices:

```
>>> 7 ^ [2 3 4]
[49 343 2401]

>>> [0 1.5 1I 1.pi Infinity] ^ 0.5
[
	0,
	1.22474,
	-1J0 ^ 0.25,
	1.pi.sqrt,
	Infinity
]

>>> 2 ^ [1 2 3 5 10]
[2 4 8 32 1024]

>>> 1:10 ^ 2
[1 4 9 16 25 36 49 64 81 100]

>>> [1 2 3] ^ [2 3 4]
[1 8 81]

>>> 2 ^ -1:5
[0.5 1 2 4 8 16 32]

>>> 2 ^ [1.5 2.4 2.9 -2.2]
[2.82843 5.27803 7.46426 0.21764]

>>> 3 ^ [-2 -1 0 1 2]
[1/9 1/3 1 3 9]
```

_2^n+1_,
OEIS [A000051](https://oeis.org/A000051):

```
>>> 2 ^ 1:9 + 1
[3 5 9 17 33 65 129 257 513]
```

Choose sign based on a `List` of `boole`:

```
>>> -1 ^ [1 0 0 1 0]
[-1 1 1 -1 1]
```

Values at `zero`:

```
>>> system.nextRandomFloat ^ 0
1

>>> 0 ^ system.nextRandomFloat
0

>>> 0 ^ -1
Infinity

>>> Infinity ^ -1
0
```

Five-percent compound interest:

```
>>> 1:5.collect { :each |
>>> 	(1 + 0.05) ^ each
>>> }
[1.05 1.1025 1.15763 1.21551 1.27628]
```

At `Fraction` answers a fraction if the exponent is an integer:

```
>>> 23/17 ^ 2L
529/289

>>> (23L ^ 2L) / (17L ^ 2L)
529/289

>>> -5/2 ^ 15L
-30517578125/32768

>>> 23/1 ^ 23L
20880467999847912034355032910567/1

>>> 2/1 ^ -3L
1/8

>>> 1/3 ^ -2L
9
```

and a `Float` if not:

```
>>> 3/2 ^ 1/2
1.2247

>>> 2/1 ^ 1/16
1.0443
```

Operators are evaluated strictly left to right:

```
>>> 4 * 5 ^ 2 + 7
407

>>> (4 * (5 ^ 2)) + 7
107
```

Scientific notation:

```
>>> 10 ^ 4
1E4
```

For positive integers _y_, _x ^ y_ equals the `product` of _y_ copies of _x_.

```
>>> 3 ^ 5
243

>>> List(5, 3).product
243
```

When _y_ is `zero`, _x ^ y_ equals `one`:

```
>>> [-1 0 1 2 3] ^ 0
[1 1 1 1 1]
```

Negating the exponent gives the `reciprocal` of the answer:

```
>>> 2 ^ -4
(2 ^ 4)./

>>> 10 ^ -2
0.01

>>> 3/4 ^ [2L -2L]
[9/16 16/9]
```

If the exponent is the `reciprocal` of some number _n_, the result is the _n_-th root of the base,
for example a right argument of _1/2_ gives the square root:

```
>>> 3L ^ 2L
9L

>>> 9L ^ 1/2
3/1
```

`^` has two inverses, `nthRoot` and `log`:

```
>>> 2 ^ 3
8

>>> 8.nthRoot(3)
2

>>> 8.log(2)
3
```

Disprove Euler’s conjecture (Lander & Parkin 1966):

```
>>> ([27L 84L 110L 133L] ^ 5L).sum
144L ^ 5L
```

At `Symbol`:

```
>> `m` ^ `n`
(^ m n)
```

Can overflow `Integer`:

```
>>> {
>>> 	190983753992046L
>>> 	^
>>> 	19015641470455L
>>> }.hasError
true
```

Number of trees on _n_ labeled nodes,
OEIS [A000272](https://oeis.org/A000272):

```
>>> 1L:9L.collect { :n |
>>> 	n ^ (n - 2L)
>>> }
[1 1 3 16 125 1296 16807 262144 4782969]
```

Antilog:

```
>>> let antiLog = { :x |
>>> 	10 ^ x
>>> };
>>> [1 0.699 -1].antiLog
[10 5 0.1]
```

Calculate the time _t_ for a principal to multiply by _m_,
when receiving compound interest at rate _r_ with conversion period _n_,
and then calculate the total accumulated value _a_ at time _t_:

```
>>> let m = 3;
>>> let r = 5.percent;
>>> let n = 12;
>>> let t = m.log / (n * (1 + (r / n)).log);
>>> let p = 600;
>>> let a = p * ((1 + (r / n)) ^ (t * n));
>>> (t, a)
(22.02, m * p)
```

Given the principal _p_, interest rate _r_, and total number of payments _n_,
calculate the periodic payment amount _a_,
and hence the total payment and total interest:

```
>>> let p = 600000;
>>> let r = 5.percent;
>>> let n = 20 * 12;
>>> let i = r / 12;
>>> let j = (1 + i) ^ n;
>>> let a = p * ((i * j) / (j - 1));
>>> (a, n * a, n * a - p)
(3959.73, 950336, 350336)
```

Fermat numbers,
OEIS [A000215](https://oeis.org/A000215):

```
>>> 0L:6L.collect { :n |
>>> 	2L ^ (2L ^ n) + 1L
>>> }
[
	3 5 17 257 65537 4294967297
	18446744073709551617L
]
```

Two to the power of _n_ to the power of two,
OEIS [A002416](https://oeis.org/A002416):

```
>>> 1L:9L.collect { :n |
>>> 	2L ^ (n ^ 2L)
>>> }
[
	2
	16
	512
	65536
	33554432
	68719476736
	562949953421312
	18446744073709551616L
	2417851639229258349412352L
]
```

_n*(n+1)^2/2_,
OEIS [A006002](https://oeis.org/A006002):

```
>>> 1:18.collect { :n |
>>> 	(n ^ 3) - (n ^ 2) / 2
>>> }
[
	0 2 9 24 50 90 147 224 324 450 605
	792 1014 1274 1575 1920 2312 2754
]
```

_3^n-2_,
OEIS [A058481](https://oeis.org/A058481):

```
>>> 3 ^ 1:9 - 2
[1 7 25 79 241 727 2185 6559 19681]
```

_n^n_,
OEIS [A000312](https://oeis.org/A000312):

```
>>> 0:8.collect { :n | n ^ n }
[1 1 4 27 256 3125 46656 823543 16777216]
```

_n^(n^n)_,
OEIS [A002488](https://oeis.org/A002488):

```
>>> -1:3.collect { :n | n ^ (n ^ n) }
[-1 0 1 16 7625597484987]
```

_(n^n)^n_ or _n^(n^2)_,
OEIS [A002489](https://oeis.org/A002489):

```
>>> 0L:6L.collect { :n |
>>> 	(n ^ n) ^ n
>>> }
[
	1
	1
	16
	19683
	4294967296
	298023223876953125L
	10314424798490535546171949056L
]
```

Odd squares,
also centered octagonal numbers,
OEIS [A016754](https://oeis.org/A016754):

```
>>> 1:22:2 ^ 2
[1 9 25 49 81 121 169 225 289 361 441]
```

Octahedral numbers,
OEIS [A005900](https://oeis.org/A005900):

```
>>> 0:9.collect { :n |
>>> 	(2 * (n ^ 3) + n) / 3
>>> }
[0 1 6 19 44 85 146 231 344 489]
```

Nexus numbers of order five,
OEIS [A022521](https://oeis.org/A022521):

```
>>> 0:8.collect { :n |
>>> 	((n + 1) ^ 5) - (n ^ 5)
>>> }
[1 31 211 781 2101 4651 9031 15961 26281]
```

Centered octahedral numbers
OEIS [A001845](https://oeis.org/A001845):

```
>>> 1:10.collect { :n |
>>> 	let a = 4 * (n ^ 3);
>>> 	let b = -6 * (n ^ 2);
>>> 	let c = 8 * n;
>>> 	(a + b + c - 3) / 3
>>> }
[1 7 25 63 129 231 377 575 833 1159]

>>> 1:10.collect(
>>> 	Polynomial([-3 8 -6 4]).unaryFunction
>>> ) / 3
[1 7 25 63 129 231 377 575 833 1159]
```

Count endofunctions,
OEIS [A000312](https://oeis.org/A000312),
and the inverse Moebius transform,
OEIS [A062796](https://oeis.org/A062796):

```
>>> 0:9.collect { :n | n ^ n }
[
	1 1 4 27 256 3125 46656
	823543 16777216 387420489
]

>>> 1:9.collect { :n |
>>> 	n.divisorSum { :x | x ^ x }
>>> }
[
	1 5 28 261 3126 46688 823544
	16777477 387420517
]
```

Discriminants of Chebyshev S-polynomials,
OEIS [A127670](https://oeis.org/A127670):

```
>>> 1:12.collect { :n |
>>> 	let m = n + 1;
>>> 	(m ^ n) / (m ^ 2) * (2 ^ n)
>>> }
[
	1 4 32 400 6912 153664 4194304
	136048896 5120000000 219503494144
	10567230160896 564668382613504
]
```

_n^2-(-1^n+1)/2_,
OEIS [A085046](https://oeis.org/A085046):

```
>>> 1:13.collect { :n |
>>> 	(n ^ 2) - (((-1 ^ n) + 1) / 2)
>>> }
[1 3 9 15 25 35 49 63 81 99 121 143 169]

>>> [2 0 -2 1].linearRecurrence(
>>> 	[1 3 9 15], 13
>>> )
[1 3 9 15 25 35 49 63 81 99 121 143 169]
```

_n^3-1_,
OEIS [A068601](http://oeis.org/A068601):

```
>>> 1:11 ^ 3 - 1
[0 7 26 63 124 215 342 511 728 999 1330]

>>> [4 -6 4 -1].linearRecurrence(
>>> 	[0 7 26 63], 11
>>> )
[0 7 26 63 124 215 342 511 728 999 1330]
```

_n^3_,
OEIS [A000244](https://oeis.org/A000244):

```
>>> 3 ^ 0:9
[1 3 9 27 81 243 729 2187 6561 19683]
```

_n^4_,
OEIS [A000302](https://oeis.org/A000302):

```
>>> 4 ^ 0:8
[1 4 16 64 256 1024 4096 16384 65536]
```

_2(3^n)_,
OEIS [A008776](https://oeis.org/A008776):

```
>>> 2 * (3 ^ 0:8)
[2 6 18 54 162 486 1458 4374 13122]
```

_2^n-2_,
OEIS [A000918](https://oeis.org/A000918):

```
>>> 2 ^ 0:9 - 2
[-1 0 2 6 14 30 62 126 254 510]
```

_2^(2^n)_,
OEIS [A001146](https://oeis.org/A001146):

```
>>> 2L ^ (2L ^ 0L:6L)
[
	2 4 16 256 65536 4294967296
	18446744073709551616L
]
```

_(10^n-1)^2/81_,
OEIS [A002477](https://oeis.org/A002477):

```
>>> (10L ^ 1L:9L - 1L) ^ 2L // 81L
[
	1
	121
	12321
	1234321
	123454321
	12345654321
	1234567654321
	123456787654321
	12345678987654321L
]
```

Centered icosahedral numbers,
OEIS [A005902](https://oeis.org/A005902):

```
>>> 0:9.collect { :n |
>>> 	(2 * n + 1)
>>> 	*
>>> 	(5 * (n ^ 2) + (5 * n) + 3)
>>> 	/
>>> 	3
>>> }
[1 13 55 147 309 561 923 1415 2057 2869]
```

Icosahedral numbers,
OEIS [A006564](https://oeis.org/A006564):

```
>>> 1:10.collect { :n |
>>> 	n
>>> 	*
>>> 	(5 * (n ^ 2) - (5 * n) + 2)
>>> 	/
>>> 	2
>>> }
[1 12 48 124 255 456 742 1128 1629 2260]
```

_-1^n_,
OEIS [A033999](https://oeis.org/A033999):

```
>>> -1 ^ 0:13
[1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1]

>>> [1 -1].repeat(7)
[1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1]

>>> [-1].linearRecurrence([1], 14)
[1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1]
```

_(3^n+1)/2_,
OEIS [A007051](https://oeis.org/A007051):

```
>>> (3 ^ 0:10) + 1 / 2
[1 2 5 14 41 122 365 1094 3281 9842 29525]
```

Powers of ten,
OEIS [A011557](https://oeis.org/A011557):

```
>>> 10 ^ 0:6
[1 10 100 1000 10000 100000 1000000]

>>> pisotSequence('E', 1, 10, 7)
[1 10 100 1000 10000 100000 1000000]
```

_(n+2)*2^(n-1)_,
OEIS [A001792](https://oeis.org/A001792)

```
>>> let n = 0:10;
>>> (n + 2) * (2 ^ (n - 1))
[1 3 8 20 48 112 256 576 1280 2816 6144]

>>> [1 .. 11].binomialTransform
[1 3 8 20 48 112 256 576 1280 2816 6144]

>>> 1:11.collect { :n |
>>> 	hypergeometric2F1(
>>> 		2, -n + 1, 1, -1
>>> 	)
>>> }
[1 3 8 20 48 112 256 576 1280 2816 6144]
```

_n(n+1)2^(n-2)_,
OEIS [A001788](https://oeis.org/A001788):

```
>>> let n = 0:9;
>>> n * (n + 1) * (2 ^ (n - 2))
[0 1 6 24 80 240 672 1792 4608 11520]
```

Björner-Welker sequence,
OEIS [A055580](https://oeis.org/A055580):

```
>>> let n = 0:9;
>>> (n * (n + 1) * (2 ^ (n - 2)))
>>> .prefixSum.allButFirst
[1 7 31 111 351 1023 2815 7423 18943]
```

Fourth powers,
OEIS [A000583](http://oeis.org/A000583):

```
>>> 0:9 ^ 4
[0 1 16 81 256 625 1296 2401 4096 6561]
```

_2^(2n+1)_,
OEIS [A004171](https://oeis.org/A004171):

```
>>> 2 ^ (2 * 0:8 + 1)
[2 8 32 128 512 2048 8192 32768 131072]
```

_n*(n^2 + 1)/2_,
OEIS [A006003](https://oeis.org/A006003):

```
>>> let n = 0:11;
>>> n * (n ^ 2 + 1) / 2
[0 1 5 15 34 65 111 175 260 369 505 671]
```

Row sums of an _n×n×n_ magic cube,
OEIS [A027441](https://oeis.org/A027441):

```
>>> let n = 0:11;
>>> (n ^ 4 + n) / 2
[
	   0    1    9   42  130
	 315  651 1204 2052 3285
	5005 7326
]
```

Magic constant for _n×n×n×n_ magic hypercube,
OEIS [A021003](https://oeis.org/A021003):

```
>>> let n = 0:11;
>>> (n / 2) * (n ^ 4 + 1)
[
	    0     1    17   123   514
	 1565  3891  8407 16388 29529
	50005 80531
]
```

Nonnegative numbers of form _n*(n^2±1)/2_,
OEIS [A057587](https://oeis.org/A057587):

```
>>> let n = 0:23;
>>> [
>>> 	2 * (n ^ 3),
>>> 	9 * (n ^ 2),
>>> 	15 * n,
>>> 	5,
>>> 	(3 * (n ^ 2) + n - 5) * (-1  ^ n)
>>> ].sum / 32
[
	  0   1   3   5  12
	 15  30  34  60  65
	105 111 168 175 252
	260 360 369 495 505
	660 671 858 870
]
```

_4^(n+1)+3*2^n+1_,
OEIS [A036562](https://oeis.org/A036562):

```
>>> let n = 0:7;
>>> (4 ^ (n + 1)) + (3 * (2 ^ n)) + 1
[8 23 77 281 1073 4193 16577 65921]

>>> [7 -14 8].linearRecurrence([8 23 77], 8)
[8 23 77 281 1073 4193 16577 65921]
```

_(3*16^n+2)/5_,
OEIS [A061654](https://oeis.org/A061654):

```
>>> let n = 0:6;
>>> (3 * (16 ^ n) + 2) / 5
[1 10 154 2458 39322 629146 10066330]

>>> [17 -16].linearRecurrence([1 10], 7)
[1 10 154 2458 39322 629146 10066330]
```

Moment of inertia of all magic squares of order _n_,
OEIS [A126275](https://oeis.org/A126275):

```
>>> let n = 2:9;
>>> (n ^ 2) * (n ^ 4 - 1) / 12
[5 60 340 1300 3885 9800 21840 44280]
```

Moment of inertia of all magic cubes of order _n_,
OEIS [A126276](https://oeis.org/A126276):

```
>>> let n = 2:8;
>>> (n ^ 3) * (n ^ 3 + 1) * (n ^ 2 - 1) / 12
[18 504 5200 31500 136710 471968 1378944]
```

Decimal expansion of twelfth root of two,
the frequency ratio of a semitone in equal temperament,
OEIS [A010774](https://oeis.org/A010774):

```
>>> 2 ^ 1/12
1.0594630943592953
```

_(7n^3+6n^2+5n)/6_
OEIS [A101165](https://oeis.org/A101165):

```
>>> let n = 0:10;
>>> let a = 7 * (n ^ 3);
>>> let b = 6 * (n ^ 2);
>>> let c = 5 * n;
>>> (a + b + c) / 6
[0 3 15 43 94 175 293 455 668 939 1275]

>>> [4 -6 4 -1].linearRecurrence(
>>> 	[0 3 15 43], 11
>>> )
[0 3 15 43 94 175 293 455 668 939 1275]
```

Fix zero and exchange even and odd numbers,
OEIS [A014681](https://oeis.org/A014681):

```
>>> let n = 1:14;
>>> let a = n - (-1 ^ n);
>>> [0] ++ a
[0 2 1 4 3 6 5 8 7 10 9 12 11 14 13]
```

Exchange even and odd numbers,
OEIS [A103889](https://oeis.org/A103889):

```
>>> let n = 1:14;
>>> n - (-1 ^ n)
[2 1 4 3 6 5 8 7 10 9 12 11 14 13]
```

Almost integers:

```
>>> let a = [1782L 1841L] ^ 12L;
>>> let b = 1922L ^ 12L;
>>> a.sum / b
0.999999999

>>> let a = [3987L 4365L] ^ 12L;
>>> let b = 4472L ^ 12L;
>>> a.sum / b
1.00000000001
```

_2^n-n_,
OEIS [A000325](https://oeis.org/A000325):

```
>>> let n = 1L:13L;
>>> (2L ^ n) - n
[1 2 5 12 27 58 121 248 503 1014 2037 4084 8179]
```

Primes of the form _2^n-n_,
OEIS [A081296](https://oeis.org/A081296):

```
>>> let n = 1:13;
>>> ((2 ^ n) - n).select(isPrime/1)
[2 5 503 8179]
```

Primes of the form _2^n-n+1_,
OEIS [A100362](https://oeis.org/A100362):

```
>>> let n = 0:13;
>>> ((2 ^ n) - n + 1).select(isPrime/1)
[2 2 3 13 59]
```

Wagstaff numbers,
OEIS [A000978](https://oeis.org/A000978):

```
>>> 2:14.prime.select { :n |
>>> 	((2 ^ n + 1) / 3).isPrime
>>> }
[3 5 7 11 13 17 19 23 31 43]
```

The powers of two modulo five and eleven:

```
>>> 2 ^ 1:4 % 5
[2 4 3 1]

>>> 2 ^ 1:10 % 11
[2 4 8 5 10 9 7 3 6 1]
```

The table of powers modulo seven:

```
>>> { :i :j |
>>> 	i ^ j % 7
>>> }.table(1:6, 1:6)
[
	1 1 1 1 1 1;
	2 4 1 2 4 1;
	3 2 6 4 5 1;
	4 2 1 4 2 1;
	5 4 6 2 3 1;
	6 1 6 1 6 1
]
```

_(n-1)^n_,
OEIS [A065440](https://oeis.org/A065440):

```
>>> let n = 0:8;
>>> (n - 1) ^ n
[1 0 1 8 81 1024 15625 279936 5764801]
```

_n^(n+1)_,
OEIS [A007778](https://oeis.org/A007778):

```
>>> let n = 0:7;
>>> n ^ (n + 1)
[0 1 8 81 1024 15625 279936 5764801]
```

_3(2^n)_,
OEIS [A007283](https://oeis.org/A007283):

```
>>> 2 ^ 0:9 * 3
[3 6 12 24 48 96 192 384 768 1536]

>>> (2 ^ 0:9 * 3).differences
[3 6 12 24 48 96 192 384 768]
```

Coordination sequence for infinite tree with valency eleven,
OEIS [A003953](https://oeis.org/A003953):

```
>>> 11 * (10 ^ 0:5)
[11 110 1100 11000 110000 1100000]
```

Number of labeled rooted trees with _n_ nodes,
OEIS [A000169](https://oeis.org/A000169):

```
>>> let n = 1:9;
>>> n ^ (n - 1)
[1 2 9 64 625 7776 117649 2097152 43046721]
```

Plot over a subset of the reals:

~~~spl svg=A
(0.0 -- 5.0).functionPlot { :x |
	x ^ 3
}
~~~

![](Help/Image/power-A.svg)

Plot the `sin` function raised to the first three powers:

~~~spl svg=B
(0.0 -- 2.pi).functionPlot(
	[1 2 3].collect { :n |
		{ :x |
			x.sin ^ n
		}
	}
)
~~~

![](Help/Image/power-B.svg)

The coefficient of _1/n_ in the base _n_ representation of _√n_,
OEIS [A074704](https://oeis.org/A074704):

~~~spl svg=C oeis=A074704
1:75.collect { :n |
	(n ^ 1.5).floor - (n * (n ^ 0.5).floor)
}.scatterPlot
~~~

![](Help/Image/power-C.svg)

_x_ raised to a scaled power of _x_:

~~~spl svg=D
(0.0 -- 1.0).functionPlot { :x |
	x ^ (5 * x)
}
~~~

![](Help/Image/power-D.svg)

_x_ raised to a scaled power of _x_:

~~~spl svg=E
(-4.0 -- 2.0).functionPlot { :x |
	x.abs ^ x
}
~~~

![](Help/Image/power-E.svg)

Number of solutions to _x^2+1=0_ modulo _n_,
OEIS [A000089](https://oeis.org/A000089):

~~~spl svg=F oeis=A000089
1:135.collect { :n |
	1:n.collect { :m |
		(m ^ 2 + 1) / n
	}.select(
		isIntegerValuedNumber/1
	).size
}.discretePlot
~~~

![](Help/Image/power-F.svg)

Exponentiation table,
read by antidiagonals,
OEIS [A004248](https://oeis.org/A004248):

~~~spl svg=G oeis=A004248
0:21.antidiagonalArray(
	power/2
).catenate.scatterPlot.log
~~~

![](Help/Image/power-G.svg)

A sequence by Tidjani Negadi,
OEIS [A054398](https://oeis.org/A054398):

~~~spl svg=H oeis=A054398
let a = Map { :n |
	(n =0).if {
		[1]
	} {
		let p = a[n - 1];
		let m = (2 * n) + 1;
		let q = (2 ^ m + 1) / 3;
		p ++ [q] ++ p
	}
};
a[0 .. 5].catenate.discretePlot.log
~~~

![](Help/Image/power-H.svg)

A recurrence table,
_a[n-1]+(-1ᵐa[m])_ where _m=⌊(n/2)_,
OEIS [A089045](https://oeis.org/A089045):

~~~spl svg=I oeis=A089045
{ :a :n |
	let m = (n / 2).floor;
	a[n - 1] + ((-1 ^ m) * a[m])
}.recurrenceTable([1], 85).discretePlot
~~~

![](Help/Image/power-I.svg)

_(n-2)(-1^n)_,
OEIS [A097141](https://oeis.org/A097141):

~~~spl svg=J oeis=A097141
let n = 1:65;
((n - 2) * (-1 ^ n)).discretePlot
~~~

![](Help/Image/power-J.svg)

Number of partitions of _n_ into fourth powers,
OEIS [A046042](https://oeis.org/A046042):

~~~spl svg=K oeis=A046042
let f = { :n :i |
	(n = 0).if {
		1
	} {
		(i < 1).if {
			0
		} {
			let j = i ^ 4;
			f(n, i - 1) + (j > n).if {
				0
			} {
				f(n - j, i)
			}
		}
	}
};
1:102.collect { :n |
	f(n, n.nthRoot(4).floor)
}.discretePlot
~~~

![](Help/Image/power-K.svg)

Matrix plot of the power table modulo seventeen:

~~~spl svg=L
let m = 17L;
let n = [0L .. m - 1L];
{ :i :j |
	i ^ j % m
}.table(n, n)
.matrixPlot
~~~

![](Help/Image/power-L.svg)

Count up to _k_ sequence with alternating signs,
_k_ always positive,
OEIS [A140756](https://oeis.org/A140756):

~~~spl svg=M oeis=A140756
1:12.collect { :n |
	let k = 1:n;
	-1 ^ (n + k) * k
}.catenate.discretePlot
~~~

![](Help/Image/power-M.svg)

Plot the imaginary part of _ik^ik_:

~~~spl svg=N
(0.0 -- 6.0).functionPlot { :k |
	(k.I ^ k.I).imaginary
}
~~~

![](Help/Image/power-N.svg)

Leading digit of _2^n_,
obeys Benford’s law,
OEIS [A008952](https://oeis.org/A008952):

~~~spl svg=O oeis=A008952
0L:85L.collect { :n |
	(2L ^ n).integerDigits.first
}.discretePlot
~~~

![](Help/Image/power-O.svg)

* * *

See also: *, +, -, /, exp, factorialPower, log, matrixPower, powerMod, powerRange, signedPower, sqrt

Guides: Arithmetic Functions, Binary Operators

References:
_Apl_
[1](https://aplwiki.com/wiki/Power_(function)),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/hat#dyadic),
_Mathematica_
[1](https://mathworld.wolfram.com/Power.html)
[2](https://mathworld.wolfram.com/ComplexExponentiation.html)
[3](https://reference.wolfram.com/language/ref/Power.html),
_Octave_
[1](https://docs.octave.org/latest/Arithmetic-Ops.html#XREFpower),
_OEIS_
[1](https://oeis.org/A000272)
[2](https://oeis.org/A000051)
[3](https://oeis.org/A000215),
_Smalltalk_
5.6.2.27,
_W_
[1](https://en.wikipedia.org/wiki/Exponentiation)
[2](https://en.wikipedia.org/wiki/Zero_to_the_power_of_zero)

Categories: Math, Operator
