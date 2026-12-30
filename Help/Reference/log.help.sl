# log

- _log(z)_
- _log(z, b)_

The unary form answers the natural logarithm of _z_,
the logarithm to base _e_,
sometimes written _ln_.

At `Float`:

```
>>> 1000.0.log
6.90776

>>> 1.5.log
0.405465

>>> 2.71828.log
1

>>> 1.0.e.log
1

>>> 2.0.log
0.693147
```

At `zero` and `one`:

```
>>> 0.0.log
-Infinity

>>> 1.0.log
0
```

At `Fraction`,
implicitly converts to `Float`:

```
>>> 3/2.log
0.405465
```

At `Integer`:

```
>>> 8L.log
2.07944

>>> 8L.log(2)
3
```

The binary form answers the base _b_ logarithm of the number _z_.

```
>>> 1000.log(10)
3

>>> 10.log(10)
1

>>> 1.5.log(3)
0.36907

>>> 2.log(10)
3.0103E-1

>>> 1024.log(2)
10

>>> 279936.log(6)
7

>>> (3 ^ -12).log(3)
-12

>>> 1.pi.sqrt.log(1.pi)
0.5

>>> 1.log(system.nextRandomFloat)
0
```

`Complex` arguments,
answers the principal value:
the imaginary part lies in the interval _(-π,π)_:

```
>>> 2.5J1.log
0.990501J0.380506

>>> 1I.log
0J1.5708

>>> 1J0.log
0

>>> 1.0.e.square.J(0.0).log / 1.0I * -2.0.pi.J(1.0)
2.0.J(4.pi)

>>> -3I.log
3.log - 1/2.pi.I

>>> -3.log
3.log + 1I.pi

>>> -1I.log
-1/2.pi.I

>>> -1.log + 1I.log
3/2.pi.I
```

At branch cut:

```
>>> -2J0.log
2.log.J(1.pi)
```

Show that the natural logarithm of -1 is iπ:

```
>>> -1.log
0J3.14159
```

`log` threads elementwise over lists:

```
>>> [1 2.1 3.1 4.1].log
[0 0.741937 1.13140 1.41099]

>>> [0.5 1 2 32 1024].log(2)
[-1 0 1 5 10]

>>> (2 ^ [1 2 3 4 5]).log(2)
[1 2 3 4 5]

>>> [2 4 8 16 32].reciprocal.log(2)
[-1 -2 -3 -4 -5]

>>> [2 4 8 16 32].log(1 / 2)
[-1 -2 -3 -4 -5]
```

Certain properties of logarithms:

```
>>> let x = 4;
>>> let y = 0:3;
>>> (
>>> 	x ^ y,
>>> 	(x ^ y).log(x),
>>> 	y.log(x),
>>> 	x ^ y.log(x)
>>> )
(
	[1 4 16 64],
	[0 1 2 3],
	[-Infinity 0 0.5 0.792481],
	[0 1 2 3]
)
```

Maclaurin series:

```
>>> 0.75.log
-0.287682

>>> let x = 0.25;
>>> 0 - 1:23.sum { :n |
>>> 	(x ^ n) / n
>>> }
-0.287682
```

Calculate the lower Fibonacci inverse,
OEIS [A130233](https://oeis.org/A130233):

```
>>> 0:20.collect { :n |
>>> 	let a = (5.sqrt * n + 1.5).log;
>>> 	let b = ((1 + 5.sqrt) / 2).log;
>>> 	(a / b).truncate
>>> }
[0 2 3 4 4 5 5 5 6 6 6 6 6 7 7 7 7 7 7 7 7]
```

Note that `log` is subject to the usual small inaccuracies,
in particular it should not be used to implement `integerLength`:

```
>>> 1000.log(10).floor + 1 = 3
true

>>> 1000.integerLength(10) = 4
true
```

The ratio between step sizes of the diatonic and chromatic semitones
produced by a circle of 12 perfect fifths in Pythagorean tuning,
OEIS [A358029](https://oeis.org/A358029):

```
>>> let a = (7 * 3.log) - (11 * 2.log);
>>> let b = (8 * 2.log) - (5 * 3.log);
>>> a / b
1.2600167526708
```

Decimal expansion of _log(4/3)/log(3/2)_,
OEIS [A369522](https://oeis.org/A369522):

```
>>> 4/3.log / 3/2.log
0.7095112913514547
```

The additive property of logarithms,
_log(ab)=log(a)+log(b)_,
a fifth plus a fourth equals an octave:

```
>>> (3/2 * 4/3).log
2/1.log

>>> 3/2.log + 4/3.log
2/1.log

>>> 3/2 * 4/3
2/1
```

Index of _3^n_ in sequence of three-smooth numbers,
OEIS [A022330](https://oeis.org/A022330):

```
>>> 1:13.collect { :n |
>>> 	1 + 1:n.sum { :j |
>>> 		(j * 3.log(2)).ceiling
>>> 	}
>>> }
[3 7 12 19 27 37 49 62 77 93 111 131 152]
```

Index of _2^n_ in sequence of three-smooth numbers,
OEIS [A022331](https://oeis.org/A022331):

```
>>> 1:13.collect { :n |
>>> 	1 + 1:n.sum { :j |
>>> 		(j * 2.log(3)).ceiling
>>> 	}
>>> }
[2 4 6 9 13 17 22 28 34 41 48 56 65]
```

Almost integers:

```
>>> (1.pi + 20).log.cos
-0.999999999

>>> 7.log(10) * 510
431.000000

>>> 89.log * 88
395.000000

>>> 97.log(1.pi) * 272
1087.000000

>>> 163 / 163.log
31.99999

>>> 53453 / 53453.log
4910.00000
```

Decimal expansion of Levy’s constant,
OEIS [A089729](https://oeis.org/A089729):

```
>>> 12 * 2.log / (1.pi ^ 2)
0.8427659132721945
```

Plot over a subset of the reals:

~~~spl svg=A
(0.01 -- 5).functionPlot(log/1)
~~~

![](Help/Image/log-A.svg)

Polar plot:

~~~spl svg=B
(0.01 -- 6.pi).polarPlot(log/1)
~~~

![](Help/Image/log-B.svg)

Plot `log` at integer points:

~~~spl svg=C
{ :x :y |
	let z = x * y;
	(z = 0).if {
		0
	} {
		z.log.abs.fractionalPart
	}
}.table(-6:6, -6:6)
.matrixPlot
~~~

![](Help/Image/log-C.svg)

Complex plot:

~~~spl png=D
[-2J-2 2J2].complexPlot { :z |
	(z ^ 3).log
}
~~~

![](Help/Image/log-D.png)

Calculate the time for a given principal to double under compound interest at rate _r_,
given conversion period _n_:

~~~spl svg=E
let m = 2;
let n = 1;
(1.0 -- 20.0).percent.functionPlot { :r |
	m.log / (n * (1 + (r / n)).log)
}
~~~

![](Help/Image/log-E.svg)

Plot pointwise sum and product of `sin` and `log`:

~~~spl svg=F
(0.05 -- 13.75).functionPlot(
	[
		{ :x | x.sin + x.log },
		{ :x | x.sin * x.log }
	]
)
~~~

![](Help/Image/log-F.svg)

Plot _x/log(x)_ alongside `logarithmicIntegral` and the prime counting function `primePi`:

~~~spl svg=G
2:150.functionPlot(
	[
		logarithmicIntegral/1,
		primePi/1,
		{ :x | x / x.log }
	]
)
~~~

![](Help/Image/log-G.svg)

Plot nested logarithms over a subset of the reals:

~~~spl svg=H
(2.75 -- 50).functionPlot(
	[
		log/1,
		{ :x | x.log.log },
		{ :x | x.log.log.log }
	]
)
~~~

![](Help/Image/log-H.svg)

Log plot of the Naperian logarithm over a subset of the reals:

~~~spl svg=I
let a = 10 ^ 7;
let b = a - 1;
let c = (a / b).log;
(0.0 -- 1.0).functionPlot { :x |
	(a / x).log / c
}.log
~~~

![](Help/Image/log-I.svg)

* * *

See also: exp, log10, log2, logarithmicIntegral

Guides: Mathematical Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Logarithm),
_Dlmf_
[1](https://dlmf.nist.gov/4.2#i),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/hatdot)
[2](https://www.jsoftware.com/help/dictionary/d201.htm),
_Mathematica_
[1](https://mathworld.wolfram.com/Logarithm.html)
[2](https://mathworld.wolfram.com/NaturalLogarithm.html)
[3](https://mathworld.wolfram.com/CommonLogarithm.html)
[4](https://mathworld.wolfram.com/BinaryLogarithm.html)
[5](https://mathworld.wolfram.com/Ln.html)
[6](https://reference.wolfram.com/language/ref/Log.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/double.log.html),
_OEIS_
[1](https://oeis.org/A130233),
_Smalltalk_
5.6.7.9
5.6.7.10,
_W_
[1](https://en.wikipedia.org/wiki/Logarithm)
[2](https://en.wikipedia.org/wiki/Natural_logarithm)
[3](https://en.wikipedia.org/wiki/Complex_logarithm)

Unicode: U+235F ⍟ Apl Functional Symbol Circle Star
