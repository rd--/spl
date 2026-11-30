# nextPrime

- _nextPrime(n, k=1)_

Answer the least integer that is greater than _n_ and is prime.
In the binary case answer the _k_-th next, or previous, prime.

The next prime of a prime is not itself:

```
>>> 23L.isPrime
true

>>> 23L.nextPrime
29
```

At `Integer`:

```
>>> 3L.nextPrime
5L

>>> 10L.nextPrime
11L

>>> (2L ^ 6L).nextPrime
67L

>>> 31243L.nextPrime
31247L

>>> 17393L.nextPrime
17401L

>>> 2338714L.nextPrime
2338717L

>>> 2971215073L.nextPrime
2971215083L

>>> 2971215083L.isPrime
true
```

Threads over lists:

```
>>> [2L 3L 4L 5L].nextPrime
[3 5 5 7]
```

At `Rational`:

```
>>> 7/2.floor.nextPrime
5L
```

At non-integral `Float`:

```
>>> 100.5.nextPrime
101
```

Find twin primes, i.e. pairs of primes of the form _(p, p + 2)_:

```
>>> 1L:100L.select { :n |
>>> 	n.isPrime & {
>>> 		n.nextPrime = (n + 2L)
>>> 	}
>>> }
[3 5 11 17 29 41 59 71]
```

It is conjectured that for any integer _n_, there is a prime _p_ with _n < p < 2 * n_:

```
>>> 2:200.allSatisfy { :n |
>>> 	let p = n.nextPrime;
>>> 	p < (n * 2)
>>> }
true
```

Compute the last prime before 50:

```
>>> 50.nextPrime(-1)
47

>>> 50.previousPrime
47
```

Compute the second prime after 50:

```
>>> 50.nextPrime(2)
59

>>> 50.nextPrime.nextPrime
59
```

Threads over lists:

```
>>> [1 5 10 15].nextPrime
[2 7 11 17]

>>> [17393 17401].nextPrime
[17401 17417]
```

First few terms of the next prime function,
OEIS [A151800](https://oeis.org/A151800):

```
>>> 0:23.nextPrime
[
	 2  2  3  5  5  7  7 11 11 11
	11 13 13 17 17 17 17 19 19 23
	23 23 23 29
]
```

Approximation to `prime`:

```
>>> 1.nextPrime(25)
97

>>> 25 * 25.log
80.4719
```

Smallest prime _>n^2_,
OEIS [A007491](https://oeis.org/A007491):

```
>>> (1:23 ^ 2).nextPrime
[
	  2   5  11  17  29
	 37  53  67  83 101
	127 149 173 197 227
	257 293 331 367 401
	443 487 541
]
```

Least positive _m_ such that _n!+m_ is prime,
OEIS [A033932](https://oeis.org/A033932):

```
>>> 0:13.!.collect { :n |
>>> 	n.nextPrime - n
>>> }
[1 1 1 1 5 7 7 11 23 17 11 1 29 67]
```

The next prime function,
OEIS [A151800](https://oeis.org/A151800):

~~~spl svg=A oeis=A151800
0:50.functionPlot(nextPrime/1)
~~~

![](Help/Image/nextPrime-A.svg)

Differences between _bⁿ_ and it’s next prime,
_b=2_,
OEIS [A013597](https://oeis.org/A013597):

~~~spl svg=B oeis=A013597
let b = 2;
0:40.collect { :n |
	let x = b ^ n;
	x.nextPrime - x
}.stepPlot
~~~

![](Help/Image/nextPrime-B.svg)

Sequence of _p_ where _a(n)_ is the smallest prime _q_ so that _n=(p+1)/(q+1)_ with _p_ prime,
OEIS [A062251](https://oeis.org/A062251):

~~~spl svg=C oeis=A062251
1:137.collect { :n |
	let q = 2;
	let r = nil;
	{
		r := n * (q + 1) - 1;
		r.isPrime
	}.whileFalse {
		q := q.nextPrime
	};
	r
}.scatterPlot
~~~

![](Help/Image/nextPrime-C.svg)

The difference between the next prime of _n²_ and _n²_,
OEIS [A053000](https://oeis.org/A053000):

~~~spl svg=D oeis=A053000
0:200.collect { :n |
	let m = n.square;
	m.nextPrime - m
}.scatterPlot
~~~

![](Help/Image/nextPrime-D.svg)

Shift prime exponents of _2n-1_ to the previous prime or to `one`,
OEIS [A064216](https://oeis.org/A064216):

~~~spl svg=E oeis=A064216
1:85.collect { :n |
	(2 * n - 1).factorInteger.product { :f |
		(f[1] <= 2).if {
			1
		} {
			f[1].nextPrime(-1) ^ f[2]
		}
	}
}.discretePlot
~~~

![](Help/Image/nextPrime-E.svg)

Ordinal transform of the next prime function,
OEIS [A175851](https://oeis.org/A175851):

~~~spl svg=F oeis=A175851
1:250.nextPrime
.ordinalTransform
.scatterPlot
~~~

![](Help/Image/nextPrime-F.svg)

Ordinal transform of the ordinal transform of the next prime function,
OEIS [A304106](https://oeis.org/A304106):

~~~spl svg=G oeis=A304106
1:200.nextPrime
.ordinalTransform
.ordinalTransform
.scatterPlot
~~~

![](Help/Image/nextPrime-G.svg)

Prime factorization representation of Stern polynomials,
log scale scatter plot,
OEIS [A260443](https://oeis.org/A260443):

~~~spl svg=H oeis=A260443
let b = { :n |
	n.factorInteger.product { :x |
		x[1].nextPrime ^ x[2]
	}
};
let a = Map { :n |
	(n < 2).if {
		n + 1L
	} {
		let h = n // 2;
		(n \\ 2 = 0).if {
			b(a[h])
		} {
			a[h] * a[n - h]
		}
	}
};
a[0 .. 250].scatterPlot.logScale
~~~

![](Help/Image/nextPrime-H.svg)

Prime product form of primorial base expansion of _n_,
OEIS [A276086](https://oeis.org/A276086):

~~~spl svg=I oeis=A276086
0:179.collect { :n |
	let m = 1;
	let p = 2;
	{
		n > 0
	}.whileTrue {
		m := m * (p ^ (n % p));
		n := (n / p).floor;
		p := p.nextPrime
	};
	m
}.scatterPlot.log
~~~

![](Help/Image/nextPrime-I.svg)

* * *

See also: isPrime, previousPrime

Guides: Prime Number Functions

References:
_Maple_
[1](https://www.maplesoft.com/support/help/Maple/view.aspx?path=nextprime),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/NextPrime.html),
_OEIS_
[1](https://oeis.org/A062251)
[2](https://oeis.org/A053000),
_Python_
[1](https://docs.sympy.org/latest/modules/ntheory.html#sympy.ntheory.generate.nextprime)

Categories: Arithmetic
