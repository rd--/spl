# first

- _first([x₁ x₂ …])_
- _first([x₁ x₂ …], n)_
- _first([x₁ x₂ …], n, z)_

The unary form answers _x₁_.

```
>>> 1:6.first
1

>>> (6, 5 .. 1).first
6

>>> 3L:9L.first
3L
```

The binary form answers the first _n_ elements of _x_:

```
>>> 1:99.first(23)
1:23

>>> [3 .. 9].first(4)
[3 4 5 6]
```

Where _n=0_:

```
>>> [1 2 3].first(0)
[]
```

The first element in a sorted list is the same as finding the minimum element:

```
>>> [6 7 1 2 4 5].sort!.first
1

>>> [6 7 1 2 4 5].min
1
```

It is an error if there are too few items,
see also `take`:

```
>>> {
>>> 	[1 2 3].first(4)
>>> }.hasError
true

>>> [1 2 3].take(4)
[1 2 3]
```

The ternary form will fill missing places with the specified value.
Convert a list to a fixed size:

```
>>> [3 1 4 1 5 9 6 2 3 5].first(6, 0)
[3 1 4 1 5 9]

>>> [3 1 4].first(6, 0)
[3 1 4 0 0 0]
```

Chop out an interval from a list:

```
>>> [1 .. 9].last(5).first(3)
[5 6 7]

>>> [1 .. 9].subarray([5:7])
[5 6 7]

>>> [1 .. 9].copyFromTo(5, 7)
[5 6 7]
```

At `String`:

```
>>> 'text'.first
't'
```

Highest power of smallest prime dividing _n_,
OEIS [A028233](https://oeis.org/A028233):

~~~spl svg=A oeis=A028233
1:86.collect { :n |
	let [p, e] = n.factorInteger.first;
	p ^ e
}.discretePlot
~~~

![](Help/Image/first-A.svg)

* * *

See also: fourth, last, middle, second, take, third

Guides: List Functions

References:
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Data-List.html#v:head),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/curlylfdot)
[2](https://www.jsoftware.com/help/dictionary/d521.htm),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/First.html),
_Smalltalk_
5.7.8.17,
_Swift_
[1](https://developer.apple.com/documentation/swift/array/first)
