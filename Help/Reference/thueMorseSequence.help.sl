# thueMorseSequence

- _thueMorseSequence(n)_

Answer the first _n_ elements of the Thue-Morse sequence.

First few terms of the Thue-Morse sequence,
OEIS [A010060](http://oeis.org/A010060):

```
>>> (2 ^ 0:5).collect { :k |
>>> 	k.thueMorseSequence.stringJoin
>>> }
[
	'0'
	'01'
	'0110'
	'01101001'
	'0110100110010110'
	'01101001100101101001011001101001'
]
```

Self-similarity:

```
>>> let a = 20.thueMorseSequence;
>>> let b = a.atAll(1:10);
>>> let c = a.atAll(1:19:2);
>>> (b, b = c)
([0 1 1 0 1 0 0 1 1 0], true)
```

Prefix sum,
OEIS [A115384](https://oeis.org/A115384):

```
>>> 23.thueMorseSequence.prefixSum
[
	 0  1  2  2  3  3  3  4  5  5
	 5  6  6  7  8  8  9  9  9 10
	10 11 12
]
```

With values _1,2_,
OEIS [A001285](https://oeis.org/A001285):

```
>>> (2 ^ 0:5).collect { :k |
>>> 	(k.thueMorseSequence + 1)
>>> 	.stringJoin
>>> }
[
	'1'
	'12'
	'1221'
	'12212112'
	'1221211221121221'
	'12212112211212212112122112212112'
]
```

Prefix sum of the _1,2_ sequence,
OEIS [A026430](https://oeis.org/A026430):

```
>>> (23.thueMorseSequence + 1)
>>> .prefixSum
[
	 1  3  5  6  8  9 10 12 14 15
	16 18 19 21 23 24 26 27	28 30
	31 33 35
]
```

The Thue-Morse sequence,
OEIS [A010060](http://oeis.org/A010060):

~~~spl svg=A oeis=A010060
99.thueMorseSequence.discretePlot
~~~

![](Help/Image/thueMorseSequence-A.svg)

The first differences of the Thue–Morse sequence form an infinite square-free word over an alphabet of size three,
OEIS [A029883](https://oeis.org/A029883):

```
>>> 24.thueMorseSequence.differences
[
	1  0 -1  1 -1  0  1  0 -1
	0  1 -1  1  0 -1  1 -1  0
	1 -1  1  0 -1
]
```

First differences of the Thue–Morse sequence,
OEIS [A029883](https://oeis.org/A029883):

~~~spl svg=B oeis=A029883
99.thueMorseSequence
.differences
.discretePlot
~~~

![](Help/Image/thueMorseSequence-B.svg)

Plot Thue–Morse sequence as a series of turns:

~~~spl svg=C
(67.thueMorseSequence * 1/3.pi)
.anglePath
.Line
~~~

![](Help/Image/thueMorseSequence-C.svg)

Partial sums of the Thue–Morse sequence,
OEIS [A115384](https://oeis.org/A115384):

~~~spl svg=D oeis=A115384
35.thueMorseSequence.prefixSum.stepPlot
~~~

![](Help/Image/thueMorseSequence-D.svg)

The _+1,-1_ form of the Thue-Morse sequence,
OEIS [A106400](https://oeis.org/A106400):

~~~spl svg=E oeis=A106400
let a = 102.thueMorseSequence;
((1 - a) * 2 - 1).discretePlot
~~~

![](Help/Image/thueMorseSequence-E.svg)

Length of _n_-th run of identical symbols in the Thue-Morse sequence,
OEIS [A026465](https://oeis.org/A026465):

~~~spl svg=F oeis=A026465
99.thueMorseSequence
.split(==)
.collect(size/1)
.allButFirst
.stepPlot
~~~

![](Help/Image/thueMorseSequence-F.svg)

The central binomial coefficients modulo three,
which give the Thue-Morse sequence if zeroes are deleted,
OEIS [A006996](https://oeis.org/A006996):

~~~spl svg=G oeis=A006996
0:115.collect { :n |
	binomial(2 * n, n) % 3
}.stepPlot
~~~

![](Help/Image/thueMorseSequence-G.svg)

* * *

See also: grayDecode, hammingWeight, integerDigits, thueMorse

Guides: Integer Sequence Functions, Mathematical Sequences

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Thue-MorseSequence.html),
_OEIS_
[1](http://oeis.org/A010060)
[2](https://oeis.org/A029883),
_W_
[1](https://en.wikipedia.org/wiki/Thue%E2%80%93Morse_sequence)
[2](https://en.wikipedia.org/wiki/Square-free_word)
[3](https://en.wikipedia.org/wiki/K-regular_sequence)

Categories: Math, Sequence
