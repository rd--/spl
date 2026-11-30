# pellNumber

- _pellNumber(n)_

Answer the generalised Pell number _P𐞪(n)_.
Where _n_ is an integer answers the Pell number _P(n)_.

First few terms,
OEIS [A000129](https://oeis.org/A000129):

```
>>> 0L:9L.collect(pellNumber/1)
[0 1 2 5 12 29 70 169 408 985]
```

At non-integer values:

```
>>> 1.25.pellNumber
1.14703
```

Approximations of the square root of two:

```
>>> let f = { :n |
>>> 	let p = n.pellNumber;
>>> 	let q = (n - 1L).pellNumber;
>>> 	(q + p) / p
>>> };
>>> 1L:7L.collect(f/1)
[1 1.5 1.4 1.4167 1.4138 1.4143 1.4142]

>>> 2.0.sqrt
1.4142
```

Pell numbers can be used to form Pythagorean triples:

```
>>> let p = { :x |
>>> 	x.pellNumber.round
>>> };
>>> let n = 7L;
>>> let a = 2L * p(n) * p(n + 1L);
>>> let b = (p(n + 1L) ^ 2L) - (p(n) ^ 2L);
>>> let c = p((2L * n) + 1L);
>>> (a, b, c, isPythagoreanTriple(a, b, c))
(137904, 137903, 195025, true)
```

Plot over a subset of the reals:

~~~spl svg=A
(-2.0 -- 2.0).functionPlot(
	pellNumber/1
)
~~~

![](Help/Image/pellNumber-A.svg)

* * *

See also: fibonacci, pellLucasSequence, pellSequence

Guides: Integer Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/PellNumber.html),
_W_
[1](https://en.wikipedia.org/wiki/Pell_number)

Categories: Math
