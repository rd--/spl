# min

- _min([x₁ x₂ …])_
- _min(x₁, x₂)_

The unary form answers `reduce` of `min`,
the minimum value in the collection.
The collection must be non-empty and contain compatible magnitudes.
`min` is an alias for `minimum`.

At `Range`:

```
>>> 1:10.min
1
```

At empty `List`:

```
>>> { [].min }.hasError
true
```

Evaluate symbolically:

```
>> [`x` `y` `z`].min
(min (min x y) z)
```

At a matrix answer the column minima:

```
>>> [
>>> 	-1  0 -1  2;
>>> 	0 -2  4  6;
>>> 	-3  2  1  0
>>> ].min
[-3 -2 -1 0]
```

To find row minima see `transpose` or `collect`:

```
>>> [-1 0 -1 2; 0 -2 4 6; -3 2 -1 0]
>>> .transpose
>>> .min
[-1 -2 -3]

>>> [-1 0 -1 2; 0 -2 4 6; -3 2 -1 0]
>>> .collect(min/1)
[-1 -2 -3]
```

Column minima at a 3×3 matrix and relation to `reduce`:

```
>>> [8 1 6; 3 5 7; 4 9 2].min
[3 1 2]

>>> [8 1 6].min([3 5 7]).min([4 9 2])
[3 1 2]

>>> [8 1 6; 3 5 7; 4 9 2].reduce(min/2)
[3 1 2]
```

To find the minimum of all elements of a matrix see `deepMin`:

```
>>> [-1 0 1 2; 0 2 4 6; -3 -2 -1 0]
>>> .deepMin
-3

>>> [8 1 6; 3 5 7; 4 9 2].deepMin
1
```

The binary form answer either x₁ or x₂, whichever has the least magnitude:

```
>>> [4 3 2 3 1 5 7]
>>> .reduce(min/2)
1

>>> [3 3].iota.reduce(min/2)
[1 2 3]

>>> [3 3].iota.deepReduce(min/2)
1

>>> 2.4.min(1.9)
1.9
```

At `NaN` and `Infinity`:

```
>> min(1.0, NaN)
NaN

>> min(NaN, 1.0)
NaN

>>> min(1.0, Infinity)
1.0

>>> min(Infinity, 1.0)
1.0

>>> min(1.0, -Infinity)
-Infinity

>>> min(-Infinity, 1.0)
-Infinity
```

The binary form allows vector operands:

```
>>> [1 3 5].min([5 3 1])
[1 3 1]

>>> 2.min([3 2 1])
[2 2 1]

>>> 0.0.max(1.0.min([-0.2 -0.1 0.3 0.8 1.0 1.3]))
[0.0 0.0 0.3 0.8 1.0 1.0]
```

Not defined for `Complex` elements,
see `minOn` and `minBy`:

```
>>> [-2J2 4J1 -1J-3].minOn(abs/1)
-2J2

>>> [-2J2 4J1 -1J-3].minBy(<|)
-2J2
```

Smallest element in each matrix column:

```
>>> [2 8 4; 7 3 9].min
[2 3 4]
```

Smallest element in each matrix row:

```
>>> [
>>> 	1.7 1.2 1.5;
>>> 	1.3 1.6 1.99
>>> ].collect(min/1)
[1.2 1.3]
```

At `Interval`,
also called `lowerBound` and `infimum`:

```
>>> (1.0 -- 9.0).min
1

>>> (1.0 -- 10.0).lowerBound
1

>>> (1.0 -- 9.0).infimum
1
```

At `Range`:

```
>>> 1:9.min
1
```

At `Multiset`:

```
>>> Multiset([3 5 2 4 5 3 4 2], ==)
>>> .min
2
```

Comparison with Infinity:

```
>>> 1.min(Infinity)
1

>>> -Infinity.min(1)
-Infinity

>>> -Infinity.min(Infinity)
-Infinity
```

The cumulative minima is the `scan` of `min`:

```
>>> [10 18 16 22 12 30 6 24 24 2]
>>> .scan(min/2)
[10 10 10 10 10 10 6 6 6 2]
```

At `Symbol`:

```
>> `x`.min(`y`)
(min x y)
```

At `Ugen`,
modulates and envelopes:

~~~spl syn=A
let z = sinOsc(500, 0);
z.min(sinOsc(0.1, 0)) * 0.1
~~~

Range of digits of _n_,
OEIS [A037904](https://oeis.org/A037904):

~~~spl svg=A oeis=A037904
0:250.collect { :n |
	let d = n.integerDigits;
	d.max - d.min
}.scatterPlot
~~~

![](Help/Image/min-A.svg)

A symmetric _0,1_-triangle,
OEIS [A154957](https://oeis.org/A154957):

~~~spl svg=B oeis=A154957
0:11.triangularArray { :n :k |
	let m = k.min(n -k);
	0:m.sum { :j |
		(j + 1 % 2) - (j % 2)
	}
}.catenate.discretePlot
~~~

![](Help/Image/min-B.svg)

Array of `min` read by antidiagonals,
OEIS [A003983](https://oeis.org/A003983):

~~~spl svg=C oeis=A003983
0:11.antidiagonalArray(min/2)
.catenate.discretePlot
~~~

![](Help/Image/min-C.svg)

List of _y_-coordinates of a point moving in a smooth counterclockwise spiral rotated by _π/4_,
OEIS [A305258](https://oeis.org/A305258):

~~~spl svg=D oeis=A305258
let u = -1;
let x = 0;
let a = [0];
1.toDo(12) { :s |
	let y = nil;
	u := -u;
	x := x + s;
	y := x + s + 1;
	x.toDo(y - 1) { :k |
		a.add!(u * (k - x).min(y - k))
	}
};
a.discretePlot
~~~

![](Help/Image/min-D.svg)

Smallest index of a Fibonacci-like sequence containing _n_,
OEIS [A249783](https://oeis.org/A249783):

~~~spl svg=E oeis=A249783
let f = { :x :y |
	(x < y).if {
		x + y
	} {
		f(y, x - y)
	}
};
1:150.collect { :n |
	(0 .. n - 1).collect { :y |
		f(n, y)
	}.min
}.scatterPlot
~~~

![](Help/Image/min-E.svg)

_Subtleties_:
The implementation of `min` must not answer a different type of value,
in the case of equal values biases left:

```
>>> min(1, 2L)
1

>>> min(1L, 2)
1L

>>> min(1L, 1)
1L
```

* * *

See also: clip, deepMin, floor, max, minBy, minDetect, minMax, minimalBy, ordering, rankedMin, takeSmallest

Guides: Sort Functions, Statistics Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Minimum),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:min)
[2](https://hackage.haskell.org/package/base/docs/Prelude.html#v:minimum),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/ltdot#dyadic)
_Mathematica_
[1](https://mathworld.wolfram.com/Minimum.html)
[2](https://reference.wolfram.com/language/ref/Min.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/min.html),
_Max_
[1](https://docs.cycling74.com/reference/gen_common_min/),
_Python_
[1](https://docs.python.org/3/library/functions.html#min),
_Scheme_
§6.2.5,
_Smalltalk_
5.6.1.7,
_Swift_
[1](https://developer.apple.com/documentation/swift/array/min()),
_W_
[1](https://en.wikipedia.org/wiki/Minimum)

Unicode: U+230A ⌊ Left Floor

Categories: Testing
