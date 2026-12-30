# lucasNumber

- _lucasNumber(n)_

Answer the _n_-th Lucas number.
The Lucas numbers _L(n)_ satisfy the recurrence relation _L(n)=L(n-1)+L(n-2)_ with _L(1)=1_ and _L(2)=3_.

Compute the first twenty Lucas numbers,
OEIS [A000032](https://oeis.org/A000032) _i=2,1_
or [A000204](https://oeis.org/A000204) _i=1,3_:

```
>>> (0.0 .. 20.0).collect(lucasNumber/1)
[
	    2    1    3    4    7
	   11   18   29   47   76
	  123  199  322  521  843
	 1364 2207 3571 5778 9349
	15127
]

>>> [1 1].linearRecurrence([2 1], 13)
[2 1 3 4 7 11 18 29 47 76 123 199 322]

>>> [1 1].linearRecurrence([1 3], 13)
[1 3 4 7 11 18 29 47 76 123 199 322 521]
```

At `Float`:

```
>>> (11.0 / 3.0).lucasNumber
5.92396
```

At negative integer:

```
>>> -11.0.lucasNumber
-199
```

Threads elementwise over lists,
OEIS [A000204](http://oeis.org/A000204):

```
>>> [1.0 .. 10.0].lucasNumber
[1 3 4 7 11 18 29 47 76 123]

>>> [-5.0 .. 5.0].lucasNumber
[-11 7 -4 3 -1 2 1 3 4 7 11]
```

The variant `lucasInteger` uses a different closed form and answers an exact integer.
The indices of prime Lucas numbers,
OEIS [A001606](https://oeis.org/A001606):

```
>>> 1:50.select { :n |
>>> 	n.lucasInteger.isPrime
>>> }
[2 4 5 7 8 11 13 16 17 19 31 37 41 47]
```

First few terms of the (1,4) generalized Fibonacci sequence,
OEIS [A000285](https://oeis.org/A000285):

```
>>> (1.0 .. 15.0).collect { :n |
>>> 	let l = n.lucasNumber;
>>> 	let f = n.fibonacci;
>>> 	(3 * l - f) / 2
>>> }
[
	1 4 5 9 14 23 37 60 97 157
	254 411 665 1076 1741
]

>>> 10.generalizedFibonacciSequence(1, 4)
[1 4 5 9 14 23 37 60 97 157]
```

Find ratios of successive Lucas numbers:

```
>>> (1.0 .. 14.0).collect { :n |
>>> 	(n + 1.0).lucasNumber
>>> 	/
>>> 	n.lucasNumber
>>> }
[
	3/1 4/3 7/4 11/7 18/11
	29/18 47/29 76/47 123/76 199/123
	322/199 521/322 843/521 1364/843
]
```

Compare with continued fractions:

```
>>> 1:14.collect { :n |
>>> 	[3].padLeft([n], 1)
>>> 	.fromContinuedFraction
>>> }
[
	3/1 4/3 7/4 11/7 18/11
	29/18 47/29 76/47 123/76 199/123
	322/199 521/322 843/521 1364/843
]
```

Numbers _k_ such that _L(2k+1)_ is prime,
OEIS [A117522](https://oeis.org/A117522):

```
>>> 1:25.select { :k |
>>> 	let n = (2.0 * k + 1.0).lucasNumber;
>>> 	n.round.isPrime
>>> }
[2 3 5 6 8 9 15 18 20 23]
```

Plot over a subset of the reals:

~~~spl svg=A
(-5.0 -- 5.0).functionPlot(lucasNumber/1)
~~~

![](Help/Image/lucasNumber-A.svg)

Plot modulo _n-1_:

~~~spl svg=B
(1.0 .. 200.0).functionPlot { :n |
	(n + 1.0).lucasNumber % n
}
~~~

![](Help/Image/lucasNumber-B.svg)

* * *

See also: fibonacci, lucasL, lucasPolynomial, lucasSequence

Guides: Integer Functions, Integer Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/LucasNumber.html)
[2](https://reference.wolfram.com/language/ref/LucasL.html),
_OEIS_
[1](https://oeis.org/A000032)
[2](https://oeis.org/A001606),
_Python_
[1](https://docs.sympy.org/latest/modules/functions/combinatorial.html#sympy.functions.combinatorial.numbers.lucas),
_W_
[1](https://en.wikipedia.org/wiki/Lucas_number)
