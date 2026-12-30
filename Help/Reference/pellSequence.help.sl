# pellSequence

- _pellSequence(n)_

Answer a `List` of the first _n_ Pell numbers:

First few Pell numbers,
OEIS [A000129](https://oeis.org/A000129):

```
>>> 16.pellSequence
[
	     0    1     2     5    12
	    29   70   169   408   985
	  2378 5741 13860 33461 80782
	195025
]
```

The Pell sequence is a linear recurrence:

```
>>> linearRecurrence([2 1], [0 1], 12)
[0 1 2 5 12 29 70 169 408 985 2378 5741]
```

There is a closed form for calculating the _n_-th Pell number,
zero-indexed:

```
>>> [0.0 .. 15.0].collect(pellNumber/1)
[
	     0    1     2     5    12
	    29   70   169   408   985
	  2378 5741 13860 33461 80782
	195025
]
```

The silver ratio is the limiting ratio of consecutive Pell numbers:

```
>>> 195025 / 80782
1.silverRatio
```

A Pell prime is a Pell number that is prime.
The first few Pell primes,
OEIS [A086383](https://oeis.org/A086383):

```
>>> 30.pellSequence
>>> .select(isPrime/1)
[2 5 29 5741 33461 44560482149]
```

The zero indices of the Pell primes in `pellSequence` are themselves prime,
OEIS [A096650](https://oeis.org/A096650):

```
>>> let p = 99.pellSequence;
>>> [
>>> 	2 5 29 5741 33461
>>> 	44560482149
>>> ].collect { :each |
>>> 	p.indexOf(each) - 1
>>> }
[2 3 5 11 13 29]
```

Pisano periods of the Pell numbers,
OEIS [A175181](https://oeis.org/A175181):

```
>>> let a = 150.pellSequence;
>>> 1:67.collect { :n |
>>> 	(a % n).findRepeat.size
>>> }
[
	  1  2   8  4 12  8   6  8 24 12
	 24  8  28  6 24 16  16 24 40 12
	 24 24  22  8 60 28  72 12 20 24
	 30 32  24 16 12 24  76 40 56 24
	 10 24  88 24 24 22  46 16 42 60
	 16 28 108 72 24 24  40 20 40 24
	124 30  24 64 84 24 136
]
```

* * *

See also: fibonacciSequence, linearRecurrence, pellLucasSequence, pellNumber, silverRatio

Guides: Integer Sequence Functions, Mathematical Sequences

References:
_Mathematica_
[1](https://mathworld.wolfram.com/PellNumber.html),
_OEIS_
[1](https://oeis.org/A000129)
[2](https://oeis.org/A086383)
[3](https://oeis.org/A096650),
_W_
[1](https://en.wikipedia.org/wiki/Pell_number)

Further Reading: Falcon and Plaza 2009
