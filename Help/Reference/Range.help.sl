# Range

- _Range(i, j, k=1)_

A `Range` is a `Type` that represents an arithmetic progression,
ranging from _i_ to _j_ by step _k_.
The range is closed, it includes both the lower and upper bound.

```
>>> Range(1, 9)
>>> .concisePrintString
'1:9'

>>> Range(1, 9)
>>> .List
[1 2 3 4 5 6 7 8 9]

>>> Range(1, 9, 2)
>>> .List
[1 3 5 7 9]
```

`step` may be negative:

```
>>> Range(-1, -9, -1)
>>> .List
[-1 -2 -3 -4 -5 -6 -7 -8 -9]

>>> Range(9, 1, -2)
>>> .List
[9 7 5 3 1]
```

Threads over lists:

```
>>> Range([1 3 5], 9)
[Range(1, 9), Range(3, 9), Range(5, 9)]

>>> Range(1, [3 5 7])
[Range(1, 3), Range(1, 5), Range(1, 7)]

>>> Range([1 -1 -3], [3 5 7])
[Range(1, 3), Range(-1, 5), Range(-3, 7)]
```

Count backwards by seven,
OEIS [A115020](https://oeis.org/A115020):

```
>>> Range(100, 2, -7)
>>> .List
[
	100  93  86  79  72  65
	 58  51  44  37  30  23
	 16   9  2
]
```

Ordinarily the range is inclusive,
both `start` and `stop` are elements of the answer.
However the `step` value may specify a range that not include `stop`,
in which case it is not a proper range:

```
>>> let x = Range(1, 9, 3);
>>> (List(x), x.isProper)
([1 4 7], false)

>>> let x = Range(0, 10, 3);
>>> (List(x), x.isProper)
([0 3 6 9], false)
```

Note in particular that,
with non-integer values,
_stop_ may not be in the list of values specified by the `Range`:

```
>>> let x = Range(1.2, 2.2, 0.15);
>>> (x.size, List(x), x.isProper)
(
	7,
	[1.2 1.35 1.5 1.65 1.8 1.95 2.1],
	false
)
```

The `last`, `min` and `max` methods report the true value:

```
>>> let x = Range(1.2, 2.2, 0.15);
>>> (x.last, x.end, x.max, x.isProper)
(2.1, 2.1, 2.1, false)
```

This is distinct from the problem of accumulating errors in the summation process,
which is handled specially:

```
>>> { :x |
>>> 	x + 0.01
>>> }.iterate(0, 100) > 1
true

>>> let a = Range(0, 1, 0.01);
>>> let b = a.List;
>>> (a.last > 1, b.last > 1, a.isProper)
(false, false, true)
```

Fractional `Range` values can be exact:

```
>>> Range(1/3, 7/3)
>>> .List
[1/3 4/3 7/3]

>>> Range(1/3, 3, 2/3)
>>> .List
[1/3 1/1 5/3 7/3 3/1]
```

Range expressions are written _(i .. j)_,
or _(i, j .. k)_ where _j_ is the second term,
or _(i .. j; k)_ where _k_ is the step,
and can specify arbitrary ranges:

```
>>> (1 .. 4)
Range(1, 4)

>>> (1, 3 .. 9)
Range(1, 9, 2)
```

A `Range` is _proper_ if it is not empty and if the _stop_ value is the last value:

```
>>> (1 .. 9).isProper
true

>>> (1, 1.5 .. 3.75).isProper
false

>>> Range(1, 0, 1).isProper
false
```

A `Range` is _normal_ if it is _proper_ and if the _start_ value is less than or equal to the _stop_ value:

```
>>> (1 .. 9).isNormal
true

>>> (7, 6 .. 5).isNormal
false
```

While `List Range Syntax` cannot make empty `Range` values,
both `Range Syntax` and `Range Literal Syntax` may:

```
>>> { [7 .. 5] }.hasError
true

>>> { [7, 8 .. 5] }.hasError
true

>>> { [7 .. 5; 1] }.hasError
true

>>> (7 .. 5).isEmpty
true

>>> (7, 8 .. 5).isEmpty
true

>>> (7 .. 5; 1).isEmpty
true

>>> 7:5.isEmpty
true

>>> 7:5:1.isEmpty
true
```

Use a step of two:

```
>>> Range(1, 10, 2).List
[1 3 5 7 9]
```

Use a negative step:

```
>>> Range(10, 1, -1).List
[10 9 8 7 6 5 4 3 2 1]
```

Use a non-integer step:

```
>>> Range(0, 10, 1.pi).List
[0 3.14159 6.28319 9.42478]

>>> Range(0, 2.pi, 0.5.pi).collect { :x |
>>> 	[x, x.radiansToDegrees.floor]
>>> }
[
	0       0;
	1/2.pi  90;
	1.pi   180;
	3/2.pi 270;
	2.pi   360
]
```

`Range` of `Integer`:

```
>>> Range(1L, 2L ^ 90L).size
1237940039285380274899124224L

>>> Range(2L ^ 90L, 2L ^ 90L + 2L, 2L)
>>> .List
[
	1237940039285380274899124224L
	1237940039285380274899124226L
]
```

A `Range` may have only one place:

```
>>> (1 .. 1).size
1
```

By convention a `Range` where the step is in the wrong direction is empty:

```
>>> let r = Range(1, 0);
>>> (r.size, r.isEmpty, r.List)
(0, true, [])
```

A `Range` may not have a `step` of `zero`:

```
>>> {
>>> 	Range(1, 9, 0)
>>> }.hasError
true
```

Floating point ranges are subject to floating point errors:

```
>>> (1.80, 1.85 .. 1.90).List
[1.8 1.85]

>>> (0 .. 2) * 0.05 + 1.8
[1.8 1.85 1.9]

>>> 2 * 0.05 + 1.8 > 1.9
true
```

The elements of a simple integer range are all integers:

```
>>> (1L .. 999L)
>>> .allSatisfy(isInteger/1)
true
```

Compute the first ten squares:

```
>>> (1 .. 10) ^ 2
[1 4 9 16 25 36 49 64 81 100]
```

In addition to the `Range Syntax` forms for writing `Range` and `List` values,
there is a syntax for writing `Range Literal` values as either _i:j_,
or _i:j:k_ where _k_ is the step size.

```
>>> 1:4
Range(1, 4)

>>> 1:9:2
Range(1, 9, 2)

>>> Range(1, 9)
>>> .concisePrintString
'1:9'
```

Work with infinite ranges:

```
>>> 1:Infinity
Range(1, Infinity)

>>> 1:Infinity.size
Infinity

>>> 1:Infinity.indexOf(9)
9

>>> 1:Infinity.detect { :x | x = 9 }
9

>>> 1:Infinity:2
Range(1, Infinity, 2)

>>> 1:Infinity:2.indexOf(9)
5
```

Berg’s master array of interval cycles (Perle 1977):

```
>>> 12:0:-1.collect { :n |
>>> 	0:12 * n % 12
>>> }
[
	0  0  0  0  0  0  0  0  0  0  0  0  0;
	0 11 10  9  8  7  6  5  4  3  2  1  0;
	0 10  8  6  4  2  0 10  8  6  4  2  0;
	0  9  6  3  0  9  6  3  0  9  6  3  0;
	0  8  4  0  8  4  0  8  4  0  8  4  0;
	0  7  2  9  4 11  6  1  8  3 10  5  0;
	0  6  0  6  0  6  0  6  0  6  0  6  0;
	0  5 10  3  8  1  6 11  4  9  2  7  0;
	0  4  8  0  4  8  0  4  8  0  4  8  0;
	0  3  6  9  0  3  6  9  0  3  6  9  0;
	0  2  4  6  8 10  0  2  4  6  8 10  0;
	0  1  2  3  4  5  6  7  8  9 10 11  0;
	0  0  0  0  0  0  0  0  0  0  0  0  0
]
```

Make nested ranges:

```
>>> Range(1, Range(1, 5))
[1:1 1:2 1:3 1:4 1:5]
```

There is a closed form for calculating the sum:

```
>>> (1 .. 10000).sum
50005000

>>> 10000 * ((10000 - 1) + (1 * 2)) / 2
50005000
```

Count backwards from one hundred to zero,
OEIS [A096582](https://oeis.org/A096582):

~~~spl svg=A oeis=A096582
[100, 99 .. 0].discretePlot
~~~

![](Help/Image/Range-A.svg)

Count down by twos from successive integers,
a fractal sequence,
OEIS [A122196](https://oeis.org/A122196):

~~~spl svg=B oeis=A122196
1:13.collect { :n |
	[n, n - 2 .. 1]
}.catenate.discretePlot
~~~

![](Help/Image/Range-B.svg)

Triangle read by rows,
_n+k_,
OEIS [A094727](https://oeis.org/A094727):

~~~spl svg=C oeis=A094727
1:12.collect { :n |
	let m = n - 1;
	n + 0:m
}.catenate.scatterPlot
~~~

![](Help/Image/Range-C.svg)

Count and repeat last item and restart,
OEIS [A194258](https://oeis.org/A194258):

~~~spl svg=D oeis=A194258
1:9.collect { :n |
	Range(1, n - 1, 1) ++ List(n, n)
}.catenate.discretePlot
~~~

![](Help/Image/Range-D.svg)

* * *

See also: ArithmeticProgression, Interval, RelativeRange, .., characterRange, discretize, do, downTo, end, isIntegerRange, last, reverseDo, start, stop, subdivide, thenTo, to, toBy, upOrDownTo

Guides: Range Functions, Range Literal Syntax, Range Syntax, Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/ArithmeticProgression.html)
[2](https://mathworld.wolfram.com/CommonDifference.html)
[3](https://reference.wolfram.com/language/ref/Range.html)
[4](https://reference.wolfram.com/language/ref/Span.html),
_Octave_
[1](https://docs.octave.org/latest/Ranges.html),
_Python_
[1](https://docs.python.org/3/builtins/stdtypes.html#range),
_Smalltalk_
5.7.19,
_Swift_
[1](https://developer.apple.com/documentation/swift/range)
[2](https://developer.apple.com/documentation/swift/closedrange)

Categories: Collection, Type
