# harmonicMean

- _harmonicMean(c)_

Answer the harmonic mean of the values in the collection _c_,
the `size` of _c_ divided by the sum of the `reciprocal` of _c_.

```
>>> [1 5 5 4].harmonicMean
80/33

>>> [2 10 2 8].harmonicMean
160/49

>>> 1:4.harmonicMean
48/25

>>> [1 4 4].harmonicMean
2

>>> [6 12].harmonicMean
8
```

Harmonic mean of columns of a matrix:

```
>>> [1 2; 5 10; 5 2; 4 8].harmonicMean
[80/33 160/49]
```

Harmonic mean of the first thirty integers:

```
>>> 1:30.harmonicMean
7.5094

>>> 1L:30.harmonicMean
69872686884000/9304682830147
```

The harmonic mean of 1/1 and 3/2 is 6/5,
the integer form is _10,12,15_:

```
>>> [1/1 3/2].harmonicMean
6/5

>>> let a = [1/1 6/5 3/2];
>>> a / a.gcd
[10 12 15]

>>> [10 15].harmonicMean
12
```

Table of triads given by the harmonic mean for simple intervals:

```
>>> [3/2 4/3 5/3 2/1 7/4 5/4]
>>> .collect { :a |
>>> 	let b = [1/1 a].harmonicMean;
>>> 	let c = [1/1 b a];
>>> 	c / c.gcd
>>> }
[
	10 12 15;
	21 24 28;
	12 15 20;
	 3  4  6;
	44 56 77;
	36 40 45
]

>>> [3/2 4/3 5/3 2/1 7/4 5/4]
>>> .collect { :a |
>>> 	let b = [1/1 a].harmonicMean;
>>> 	[a b].intervalName
>>> }
[
	'perfect fifth'
	'minor third'
	;
	'perfect fourth'
	'septimal whole tone'
	;
	'major sixth, BP sixth'
	'major third'
	;
	'octave'
	'perfect fourth'
	;
	'harmonic seventh'
	'undecimal diminished fourth or major third'
	;
	'major third'
	'minor whole tone'
]
```

Symbolic evaluation:

```
>> [`x` `y`].harmonicMean
(/ 2 (+ (/ 1 x) (/ 1 y)))

>> [`x` `y` `z`].harmonicMean
(/ 3 (+ (+ (/ 1 x) (/ 1 y)) (/ 1 z)))
```

* * *

See also: arithmeticMean, contraharmonicMean, geometricMean, mean

Guides: Statistics Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/HarmonicMean.html),
_Mathworks_
[1](https://mathworks.com/help/stats/harmmean.html),
_W_
[1](https://en.wikipedia.org/wiki/Harmonic_mean)
