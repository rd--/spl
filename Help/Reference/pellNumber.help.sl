# pellNumber

- _pellNumber(n)_

Answer the generalised Pell number _P𐞪(n)_.
Where _n_ is an integer answers the Pell number _P(n)_.

First few terms,
threads over lists,
OEIS [A000129](https://oeis.org/A000129):

```
>>> (0.0 .. 9.0).pellNumber
[0 1 2 5 12 29 70 169 408 985]
```

At non-integer values:

```
>>> 1.25.pellNumber
1.14703
```

Approximations of the square root of two:

```
>>> (1.0 .. 7.0).collect { :n |
>>> 	let p = n.pellNumber;
>>> 	let q = (n - 1.0).pellNumber;
>>> 	(q + p) / p
>>> }
[1 1.5 1.4 1.4167 1.4138 1.4143 1.4142]

>>> 2.0.sqrt
1.4142
```

Pell numbers can be used to form Pythagorean triples:

```
>>> let p = { :x |
>>> 	x.pellNumber.round
>>> };
>>> let n = 7.0;
>>> let a = 2 * p(n) * p(n + 1.0);
>>> let b = (p(n + 1.0) ^ 2) - (p(n) ^ 2);
>>> let c = p((2.0 * n) + 1.0);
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
