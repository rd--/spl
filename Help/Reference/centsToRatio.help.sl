# centsToRatio

- _centsToRatio(c)_

Answer a `Float` representing the size of the interval _c_ cents as a ratio.
There are 1200 cents in an octave.

```
>>> 1200.0.centsToRatio
2.0

>>> 386.3.centsToRatio
1.25

>>> 386.3.centsToRatio
>>> .rationalize
5/4

>>> 400.0.centsToRatio
2.0 ^ 1/3

>>> 21.5.centsToRatio
>>> .rationalize
81/80

>>> 702.0.centsToRatio
3/2

>>> 2.0 ^ (702.0 / 1200.0)
3/2
```

The ratio of one cent:

```
>>> 1.0.centsToRatio
2.0.nthRoot(1200.0)

>>> 1.0.centsToRatio ^ 1200.0
2.0
```

Threads over lists:

```
>>> [0 203.9 386.3 498 701.9 1200]
>>> .centsToRatio
[1 9/8 5/4 4/3 3/2 2]

>>> [0 100 200 300 400 500 600]
>>> .centsToRatio
[
	1 1.0594 1.1225 1.1892
	1.2599 1.3348 1.4142
]
```

The inverse is `ratioToCents`:

```
>>> [0.000 203.910 498.045 701.955 996.090]
>>> .centsToRatio
>>> .rationalize
[1/1 9/8 4/3 3/2 16/9]

>>> [1/1 9/8 4/3 3/2 16/9].ratioToCents
[0.000 203.910 498.045 701.955 996.090]
```

* * *

See also: Tuning, ratioToCents, rationalize

Guides: Tuning Functions, Xenharmonic Functions

References:
_Csound_
[1](https://csound.com/docs/manual/cent.html),
_W_
[1](https://en.wikipedia.org/wiki/Cent_(music)),
_Xenharmonic_
[1](https://en.xen.wiki/w/Cent)
[2](https://en.xen.wiki/w/Ratio)

Unicode: U+000A2 ¢ Cent Sign

Categories: Converting, Tuning
