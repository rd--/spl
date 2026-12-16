# quotient

- _quotient(m, n)_

Answer the `Integer` quotient of the Euclidean division of _m_ and _n_,
defined by division with truncation toward zero.
Alias for `truncateQuotient`.

```
>>> quotient(-9.0, 4.0)
-2L

>>> quotient(-0.9, 0.4)
-2L
```

The operator form is `//`:

```
>>> (-9.0 // 4.0, -9.0 / 4.0)
(-2L, -2.25)

>>> (-9L // 4L, -9L / 4L)
(-2L, -9/4)

>>> (-0.9 // 0.4, -0.9 / 0.4)
(-2L, -2.25)

>>> 9 // -5
-1

>>> 9 // 4
2

>>> -5 // 3
-1

>>> 5 // 2
2

>>> 17 // 5
3

>>> 13 // 4
3

>>> 7 // 3
2
```

Compare to ceiling and floor division:

```
>>> -7.0 / 3.0
-2.3333

>>> -7L // 3L
-2L

>>> -7L.ceilingQuotient(3L)
-2L

>>> -7L.floorQuotient(3L)
-3L

>>> -7.0 / -3.0
2.3333

>>> -7L // -3L
2L

>>> -7L.ceilingQuotient(-3L)
3L

>>> -7L.floorQuotient(-3L)
2L

>>> 7.0 / -3.0
-2.3333

>>> 7L // -3L
-2L

>>> 7L.ceilingQuotient(-3L)
-2L

>>> 7L.floorQuotient(-3L)
-3L
```

At `Infinity`:

```
>>> Infinity // 23.0
Infinity

>>> 23.0 // Infinity
0L
```

Quotient table:

```
>>> //.table(1:10, 2:4).transpose
[
	0 1 1 2 2 3 3 4 4 5;
	0 0 1 1 1 2 2 2 3 3;
	0 0 0 1 1 1 1 2 2 2
]
```

At `Integer`:

```
>>> 3213213213213213432453243L
>>> //
>>> 123434343439L
26031760073331L
```

At `Fraction`:

```
>>> 19/3 // 5/2
2L

>>> 19/3.quotient(5/2)
2L
```

At `Float`, i.e. inexact numbers:

```
>>> 4.56 // 2.5
1L

>>> let e = 1.e;
>>> (e ^ (e ^ e)) // 1.pi
1214122L
```

Quotient threads elementwise over lists:

```
>>> [1 2 3 4 5 6 7 8 9 10] // 3
[0 0 1 1 1 2 2 2 3 3]

>>> [-5 .. 5] // 3
[-1 -1 -1 0 0 0 0 0 1 1 1]
```

Quotient is equivalent to `truncate` of division for integers,
and `truncate` is equivalent to `floor` for positive integers:

```
>>> 83.0 // 16.0
5L

>>> (83.0 / 16.0).truncate
5L

>>> -83.0 // 16.0
-5L

>>> (-83.0 / 16.0).truncate
-5L
```

For positive integers _quotient(m, n) + fractionalPart(m / n)_ is always equal to _m / n_:

```
>>> (24.0 // 7.0) + (24.0 / 7.0).fractionalPart
24.0 / 7.0

>>> (24L // 7L) + (24L / 7L).fractionalPart
24/7
```

Division by `zero` is an `error`:

```
>>> { 3L // 0L }.hasError
true

>>> { 3.0 // 0.0 }.hasError
true
```

Molien series for four-dimensional representation of S₃,
OEIS [A000601](https://oeis.org/A000601):

```
>>> let p = Polynomial([0 66 21 2]);
>>> 0:13.collect { :n |
>>> 	(p[n] // 72) + 1
>>> }
[1 2 4 7 11 16 23 31 41 53 67 83 102 123]
```

One even number followed by two odd numbers,
OEIS [A004396](https://oeis.org/A004396):

```
>>> 0:23.collect { :n |
>>> 	(2 * n + 1) // 3
>>> }
[
	 0  1  1  2  3  3  4  5  5  6
	 7  7  8  9  9 10 11 11 12 13
	13 14 15 15
]
```

A Molien series,
OEIS [A008795](https://oeis.org/A008795):

```
>>> 0:15.collect { :n |
>>> 	((n // 2) + 2 - (n % 2))
>>> 	.binomial(2)
>>> }
[1 0 3 1 6 3 10 6 15 10 21 15 28 21 36 28]
```

Maximal size of an Abelian subgroup of the symmetric group _Sn_,
OEIS [A000792](https://oeis.org/A000792):

```
>>> 2:15.collect { :n |
>>> 	let m = n - 1;
>>> 	let a = 2 ^ (-n %  3);
>>> 	let b = 3 ^ ((m //  3) + (m % 3) - 1);
>>> 	a * b
>>> }
[2 3 4 6 9 12 18 27 36 54 81 108 162 243]
```

_⌊(2*n/5)_,
OEIS [A057354](https://oeis.org/A057354):

```
>>> let n = 0:17;
>>> 2 * n // 5
[0 0 0 1 1 2 2 2 3 3 4 4 4 5 5 6 6 6]
```

Quotients of eight,
OEIS [A132292](https://oeis.org/A132292):

~~~spl svg=A oeis=A132292
1:50.functionPlot { :n |
	n.quotient(8)
}
~~~

![](Help/Image/quotient-A.svg)

The quotient table of two integers:

~~~spl svg=B
{ :m :n |
	m.quotient(n)
}.table(1:10, 1:10).matrixPlot
~~~

![](Help/Image/quotient-B.svg)

The quotient of a function:

~~~spl svg=C
(0.0 -- 2.0).functionPlot { :x |
	(x ^ 2)
	.quotient(x - 1)
	.clip(-9, 9)
}
~~~

![](Help/Image/quotient-C.svg)

Representation of _n_ in base three using digits _-1,0,1_,
OEIS [A059095](https://oeis.org/A059095):

~~~spl svg=D oeis=A059095
let f = { :n |
	let ct = [0 0; 0 1; 1 -1];
	(n = 0).if {
		[]
	} {
		let [c, t] = ct[n % 3 + 1];
		f(n // 3 + c) ++ [t]
	}
};
1:30.collect(f/1)
.catenate
.discretePlot
~~~

![](Help/Image/quotient-D.svg)

Triangular array of quotients,
OEIS [A003988](https://oeis.org/A003988):

~~~spl svg=E oeis=A003988
1:17.triangularArray { :n :k |
	(n - k + 1) // k
}.catenate.scatterPlot
~~~

![](Help/Image/quotient-E.svg)

Frequency ratios for notes of C-major scale starting at _c=1_,
OEIS [A071831](https://oeis.org/A071831)
and
OEIS [A071832](https://oeis.org/A071832):

~~~spl svg=F oeis=A071831
let r = [1 9/8 5/4 4/3 3/2 5/3 15/8];
0:66.collect { :n |
	r[n % 7 + 1] * (2 ^ (n // 7))
}.discretePlot
~~~

![](Help/Image/quotient-F.svg)

Frequency ratios for notes of C-major scale starting at _c=24_,
using Ptolemy’s intense diatonic scale,
OEIS [A071833](https://oeis.org/A071833):

~~~spl svg=G oeis=A071833
let r = [24 27 30 32 36 40 45];
0:48.collect { :n |
	r[n % 7 + 1] * (2 ^ (n // 7))
}.discretePlot
~~~

![](Help/Image/quotient-G.svg)

At `Float` there is a variant form to answer a `Float` value:

```
>>> 23.0.quotientFloat(7.0)
3.0

>>> 23.0.quotient(7.0)
3L
```

At `Symbol`:

```
>> `m` // `n`
(// m n)
```

`remainder` answers the remainder from this division.

* * *

See also: //, quotientBy, quotientRemainder, remainder

Guides: Division Functions, Integer Functions, Mathematical Functions

References:
_Haskell_:
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:quot)
[2](https://hackage.haskell.org/package/base/docs/Prelude.html#v:div),
_Julia_
[1](https://docs.julialang.org/en/v1/base/math/#Base.div),
_Mathematica_
[1](https://mathworld.wolfram.com/IntegerDivision.html)
[2](https://mathworld.wolfram.com/Quotient.html)
[3](https://reference.wolfram.com/language/ref/Quotient.html),
_OEIS_
[1](https://oeis.org/A000601),
_Scheme_
[1](https://srfi.schemers.org/srfi-141/srfi-141.html),
_Smalltalk_
5.6.2.26,
_W_
[1](https://en.wikipedia.org/wiki/Quotient)
[2](https://en.wikipedia.org/wiki/Euclidean_division)

Unicode: U+02AFD ⫽ Double Solidus Operator

Further Reading: Boute 1992
