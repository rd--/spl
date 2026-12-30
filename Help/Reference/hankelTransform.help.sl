# hankelTransform

- _hankelTransform([x₁ x₂ …])_

Answer the Hankel transform of the integer sequence _x_.

Least increasing sequence with _a(1)=1_ and Hankel transform all ones,
OEIS [A055877](https://oeis.org/A055877):

```
>>> [
>>> 	1
>>> 	2
>>> 	5
>>> 	6
>>> 	42
>>> 	43
>>> 	18626
>>> 	18627
>>> 	5798368522871
>>> 	5798368522872
>>> 	194935493755610196550803104551677768964L
>>> ].hankelTransform
[1 1 1 1 1 1]
```

Hankel transform of the tangent numbers,
OEIS [A000182](https://oeis.org/A000182):

```
>>> [
>>> 	1 2 16 272 7936 353792
>>> 	22368256 1903757312
>>> 	209865342976 29088885112832
>>> ].hankelTransform
[
	1 12 34560 125411328000
	1834933472251084800000L
]
```

Sequence with Hankel transform _1,-2_ then zeroes,
OEIS [A007070](https://oeis.org/A007070):

```
>>> [1 4 14 48 164 560 1912 6528 22288 76096 259808]
>>> .hankelTransform
[1 -2 0 0 0 0]

>>> [4 -2].linearRecurrence([1 4], 11)
[1 4 14 48 164 560 1912 6528 22288 76096 259808]
```

The Hankel transform,
OEIS [A036442](https://oeis.org/A036442),
of a binomial sequence,
OEIS [A059304](https://oeis.org/A059304):

```
>>> let a = 0:5.collect { :n |
>>> 	2 ^ n * binomial(2 * n, n)
>>> };
>>> let b = a.intersperse(0);
>>> let c = b.hankelTransform;
>>> (a, b, c)
(
	[1 4 24 160 1120 8064],
	[1 0 4 0 24 0 160 0 1120 0 8064],
	[1 4 32 512 16384 1048576]
)

>>> let n = 1:6;
>>> 2 ^ ((n - 1) * (n + 2) // 2)
[1 4 32 512 16384 1048576]
```

The Hankel transorm of
OEIS [A026378](https://oeis.org/A026378)
is
OEIS [A001906](https://oeis.org/A001906):

```
>>> [
>>> 	1 1 4 17 75 339 1558
>>> 	7247 34016 160795 764388
>>> ].hankelTransform
[1 3 8 21 55 144]
```
* * *

See also: binomialTransform, determinant, hankelMatrix, submatrix

Guides: Integer Sequence Functions, Matrix Functions

References:
_Oeis_
[1](https://oeis.org/transforms.html)
