# injectInto

- _injectInto(c, x, f/2)_

Accumulate a running value associated with evaluating the function _f_ with the current value,
initially _x_,
and the successive elements of the iterable collection _c_ as arguments.

For instance, to sum the numeric elements of a collection:

```
>>> 1:9.injectInto(0, +)
45

>>> 1:9.reduce(+)
45
```

With a non-zero initial value:

```
>>> 1:4.injectInto(42, +)
52

>>> 1:4.reduce(+) + 42
52
```

With a non-associative operator:

```
>>> 1:4.injectInto(5, -)
-5

>>> (((5 - 4) - 3) - 2) - 1
-5
```

The accumulator value is at the left of the operand:

```
>>> [5 6 7 8].injectInto(
>>> 	[1 2 3 4]
>>> ) { :z :each |
>>> 	[each] ++ z
>>> }
[8 7 6 5 1 2 3 4]
```

Form a number from digits:

```
>>> [4 5 1 6 7 8].injectInto(0) { :i :j |
>>> 	10 * i + j
>>> }
451678

>>> [4 5 1 6 7 8].reduce { :i :j |
>>> 	10 * i + j
>>> }
451678
```

Form an alternating sum:

```
>> [`a` `b` `c` `d` `e`]
>> .reverse
>> .injectInto(0, -.swap)
(- a (- b (- c (- d e))))
```

Successively partition a list:

```
>>> let [a] = [2 4 3].injectInto(
>>> 	[1 .. 30],
>>> 	partition/2
>>> );
>>> (a, a.shape)
(
	[
		1 2; 3 4; 5 6; 7 8:;
		9 10; 11 12; 13 14; 15 16:;
		17 18; 19 20; 21 22; 23 24
	],
	[3 4 2]
)
```

Find all possible sums of any of the elements of a list of numbers:

```
>>> [1 2 2 8].injectInto([0]) { :i :j |
>>> 	i.union(i + j)
>>> }.List
[0 1 2 3 4 5 8 9 10 11 12 13]
```

At the empty and one-element lists:

```
>>> [].injectInto(0, +)
0

>>> [1].injectInto(0, +)
1
```

Generate all subsets of a set:

```
>>> [1 2 3].injectInto([[]]) { :s :e |
>>> 	s ++ s.collect { :x |
>>> 		(x ++ [e])
>>> 	}
>>> }
[; 1; 2; 1 2; 3; 1 3; 2 3; 1 2 3]
```

An explicit form of the primitive recursive function _r(z,r(s,r(s,r(s,p(2)))))_:

~~~spl svg=A
let f = { :x |
	x.ceiling.log(2).ceiling
};
1:125.collect { :i |
	1:i.injectInto(0) { :a :b |
		1:a.injectInto(b) { :p :q |
			let x = ((p + 2) / (q + 2));
			let y = f(x);
			2 ^ y * (q + 2) - 2 - p
		}
	}
}.scatterPlot
~~~

![](Help/Image/injectInto-A.svg)

Flavius Josephus’s sieve,
OEIS [A000960](https://oeis.org/A000960):

~~~spl svg=B oeis=A000960
1:65.collect { :n |
	Range(n - 1, 1, -1)
	.injectInto(n) { :a :b |
		b * (a / b + 1).ceiling
	}
}.discretePlot
~~~

![](Help/Image/injectInto-B.svg)

Characteristic function for Flavius Josephus’s sieve,
OEIS [A278169](https://oeis.org/A278169):

~~~spl svg=C oeis=A278169
1:37.collect { :n |
	Range(n - 1, 1, -1)
	.injectInto(n) { :a :b |
		b * (a / b + 1).ceiling
	}
}.characteristicFunction
.discretePlot
~~~

![](Help/Image/injectInto-C.svg)

The sieve of Tchoukaillon,
or Mancala,
or Kalahari,
a variant of Flavius Josephus’s sieve,
OEIS [A007952](https://oeis.org/A007952):

~~~spl svg=D oeis=A007952
1:65.collect { :n |
	Range(n - 1, 1, -1)
	.injectInto(n) { :a :b |
		b * (a / b + 1).floor
	}
}.discretePlot
~~~

![](Help/Image/injectInto-D.svg)

* * *

See also: foldLeft, foldRight, reduce

Guides: Collection Functions

References:
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:foldl),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Fold.html),
_Smalltalk_
5.7.1.16

Categories: Enumerating
