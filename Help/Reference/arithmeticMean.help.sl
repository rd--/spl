# arithmeticMean

- _arithmeticMean(c)_

Answer the `sum` of the collection _c_ divided by the `size`.

```
>>> [1 .. 9].arithmeticMean
5

>>> let c = [1 .. 9];
>>> c.sum / c.size
5

>>> [1.21 3.4 2.15 4 1.55].arithmeticMean
2.462
```

The arithmetic mean of 1/1 and 3/2 is 5/4,
the integer form is _4,5,6_:

```
>>> [1/1 3/2].arithmeticMean
5/4

>>> let a = [1/1 5/4 3/2];
>>> a / a.gcd
[4 5 6]

>>> [4 6].arithmeticMean
5
```

The arithmetic mean of 6/5 and 5/4 is 49/40,
the integer form is _48,49,50_:

```
>>> [6/5 5/4].arithmeticMean
49/40

>>> [6/5 49/40 5/4]
>>> .intervalName
[
	'minor third'
	'larger approximation to neutral third'
	'major third'
]

>>> let a = [6/5 49/40 5/4];
>>> a / a.gcd
[48 49 50]
```

The arithmetic mean of 9/8 and 10/9 is 161/144,
the integer form is _160,161,162_:

```
>>> [10/9 9/8].arithmeticMean
161/144

>>> [10/9 9/8]
>>> .intervalName
['minor whole tone' 'major whole tone']

>>> let a = [10/9 161/144 9/8];
>>> a / a.gcd
[160 161 162]
```

Table of triads given by the arithmetic mean for simple intervals:

```
>>> [3/2 4/3 5/3 2/1 7/4 5/4]
>>> .collect { :a |
>>> 	let b = [1/1 a].arithmeticMean;
>>> 	let c = [1/1 b a];
>>> 	c / c.gcd
>>> }
[
	4  5  6;
	6  7  8;
	3  4  5;
	2  3  4;
	8 11 14;
	8  9 10
]

>>> [3/2 4/3 5/3 2/1 7/4 5/4]
>>> .collect { :a |
>>> 	let b = [1/1 a].arithmeticMean;
>>> 	[a b].intervalName
>>> }
[
	'perfect fifth'
	'major third'
	;
	'perfect fourth'
	'septimal minor third'
	;
	'major sixth, BP sixth'
	'perfect fourth'
	;
	'octave'
	'perfect fifth'
	;
	'harmonic seventh'
	'undecimal semi-augmented fourth'
	;
	'major third'
	'major whole tone'
]
```

Symbolic evaluation:

```
>> [`x` `y`].arithmeticMean
(/ (+ x y) 2)

>> [`x` `y` `z`].arithmeticMean
(/ (+ (+ x y) z) 3)
```

`arithmeticMean` is an alias for both `mean` and `average`.

* * *

See also: arithmeticGeometricMean, geometricMean, harmonicMean, median, size, sum

Guides: Statistics Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Mean.html)
[2](https://reference.wolfram.com/language/ref/Mean.html),
_Xenharmonic_
[1](https://en.xen.wiki/w/Arithmetic_mean)
