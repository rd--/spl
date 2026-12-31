# tribonacciConstant

- _tribonacciConstant(n)_

Answer _n_ times the tribonacci constant,
written _τ_.

The tribonacci constant,
OEIS [A058265](https://oeis.org/A058265):

```
>>> 1.tribonacciConstant
1.839286755214161
```

The `reciprocal` of the tribonacci constant,
OEIS [A192918](https://oeis.org/A192918):

```
>>> 1 / 1.tribonacciConstant
0.543689012692076
```

Some identities:

```
>>> let tau = 1.tribonacciConstant;
>>> let a = (tau.square + tau + 1).cubeRoot;
>>> let b = (
>>> 	(tau - 1).square
>>> 	+ (2 * (tau - 1))
>>> 	+ 1
>>> ) / tau;
>>> let c = tau + (tau ^ -3);
>>> (tau, a, b, c)
(1.8393, 1.8393, 1.8393, 2.0)
```

Closed form:

```
>>> 1.0.tribonacciConstant
(1/3 * 19/8.arcCosh).cosh * 4/3 + 1/3
```

The tribonacci ratio can be written in terms of itself as fractions:

```
>>> let a = 1.0.tribonacciConstant;
>>> let b = a.square;
>>> (a, b, (b + 1) / (b - 1), (a + 1) / (a - 1))
(1.8393, 3.3830, 1.8393, 3.3830)
```

The tribonacci constant is also stored as a named constant with higher precision,
OEIS [A058265](https://oeis.org/A058265):

```
>>> let n = 'TribonacciConstant';
>>> let k = n.namedConstant;
>>> (k, k.scale)
(1.839287, 101)
```

The nearest integer to _τ^n_,
OEIS [A001644](https://oeis.org/A001644):

```
>>> let tau = 1.tribonacciConstant;
>>> (tau ^ 4:23).round
[
	11 21 39 71 131 241 443 815 1499
	2757 5071 9327 17155 31553 58035
	106743 196331 361109 664183 1221623
]


>>> [1 1 1].linearRecurrence([3 1 3], 13)
[3 1 3 7 11 21 39 71 131 241 443 815 1499]
```

Scatter plot of the digits of the tribonacci constant:

~~~spl svg=A
'TribonacciConstant'
.namedConstant
.integerDigits
.scatterPlot
~~~

![](Help/Image/tribonacciConstant-A.svg)

Three rectangles with equal aspect ratio of τ:

~~~spl svg=B
let t = 1.tribonacciConstant;
let p = [0, 0];
let q = [1, 1 / t];
let r = q + [1 / t, 1 / t.square];
[
	Rectangle(p, q),
	Rectangle(q, r),
	Rectangle(p, r)
]
~~~

![](Help/Image/tribonacciConstant-B.svg)

* * *

See also: namedConstant, tetranacciConstant, tribonacciNumber, tribonacciWord

Guides: Mathematical Constants

References:
_Mathematica_
[1](https://mathworld.wolfram.com/TribonacciConstant.html)
[2](https://mathworld.wolfram.com/TribonacciSequence.html),
_OEIS_
[1](https://oeis.org/A058265),
_W_
[1](https://en.wikipedia.org/wiki/Tribonacci_ratio)

Unicode: U+03C4 τ Greek Small Letter Tau
