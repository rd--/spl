# isPerfectSquare

- _isPerfectSquare(n)_

Answer `true` if the integer _n_ is a perfect square.

A perfect square is an `Integer` that is the square of an integer:

```
>>> 3L * 3L
9L

>>> 9L.isPerfectSquare
true
```

The first few perfect squares,
OEIS [A000290](https://oeis.org/A000290):

```
>>> 0:200.select(isPerfectSquare/1)
[
	0 1 4 9 16 25 36 49 64 81
	100 121 144 169 196
]
```

Threads over lists,
the characteristic function of the square numbers,
OEIS [A010052](https://oeis.org/A010052):

```
>>> 0:19.isPerfectSquare.boole
[1 1 0 0 1 0 0 0 0 1 0 0 0 0 0 0 1 0 0 0]
```

`one` if _n_ is of the form _m(m+3)/2_,
OEIS [A023531](https://oeis.org/A023531):

```
>>> 0:20.collect { :n |
>>> 	(8 * n + 9).isPerfectSquare.boole
>>> }
[1 0 1 0 0 1 0 0 0 1 0 0 0 0 1 0 0 0 0 0 1]
```

`max` of `min` of all summands of _n_,
OEIS [A046805](https://oeis.org/A046805):

~~~spl svg=A oeis=A046805
let f = { :n |
	(n = 0).if {
		Infinity
	} {
		n.isPerfectSquare.if {
			n.sqrt
		} {
			let a = n.sqrt.floor;
			let u = 1;
			{
				a > u
			}.whileTrue {
				let b = a;
				{
					b <= (n / a)
				}.whileTrue {
					let v = a.min(
						f(n - (a * b))
					);
					u := u.max(v);
					b := b + 1
				};
				a := a - 1
			};
			u
		}
	}
};
1:115.collect(f/1).scatterPlot
~~~

![](Help/Image/isPerfectSquare-A.svg)

The characteristic function of the square numbers,
OEIS [A010052](https://oeis.org/A010052):

~~~spl svg=B oeis=A010052
0:81.isPerfectSquare
.boole
.discretePlot
~~~

![](Help/Image/isPerfectSquare-B.svg)

Smallest _k_ such that the concatenation of _n_ and _k_ is a square,
OEIS [A071176](https://oeis.org/A071176):

~~~spl svg=C oeis=A071176
1:150.collect { :n |
	let d = n.integerDigits;
	let k = 0;
	{
		(d ++ k.integerDigits)
		.fromDigits
		.isPerfectSquare
	}.whileFalse {
		k := k + 1
	};
	k
}.scatterPlot
~~~

![](Help/Image/isPerfectSquare-C.svg)

The least integer, absolutely, not yet in the sequence such that the _|a(n-1)-a(n)|_ is a square,
OEIS [A377091](https://oeis.org/A377091):

~~~spl svg=D oeis=A377091
let m = 85;
let s = IdentitySet([0]);
{ :x |
	let a = 1:Infinity.detect { :i |
		s.includes(i).not | {
			s.includes(-i).not
		}
	};
	{
		s.includes(a) | {
			(x - a).abs
			.isPerfectSquare
			.not
		}
	}.whileTrue {
		a := (a < 0).boole - a
	};
	s.add!(a);
	a
}.nestList(0, m).discretePlot
~~~

![](Help/Image/isPerfectSquare-D.svg)

Expansion of Jacobi theta function _θ4(x)_,
OEIS [A002448](https://oeis.org/A002448):

~~~spl svg=E oeis=A002448
0:500.collect { :n |
	let q = n.isPerfectSquare.boole;
	(-1 ^ n) * q * 2 - (n = 0).boole
}.discretePlot
~~~

![](Help/Image/isPerfectSquare-E.svg)

_x_-coordinates of lattice points sorted first by _x²+y²_ then by _x_ then by _y_,
OEIS [A283307](https://oeis.org/A283307):

~~~spl svg=F oeis=A283307
let a = [];
0.toDo(26) { :i |
	let j = i.sqrt.round;
	-j.toDo(j) { :x |
		let k = i - x.square;
		k.isPerfectSquare.ifTrue {
			(k = 0).ifFalse {
				a.add!(x)
			};
			a.add!(x)
		}
	}
};
a.discretePlot
~~~

![](Help/Image/isPerfectSquare-F.svg)

_y_-coordinates of lattice points sorted first by _x²+y²_ then by _x_ then by _y_,
OEIS [A283308](https://oeis.org/A283308):

~~~spl svg=G oeis=A283308
let f = { :x |
	x.abs.sqrt.round
};
let g = { :x |
	f(x) * x.sign
};
let a = [];
0.toDo(26) { :i |
	let j = f(i);
	-i.toDo(i) { :x |
		let k = i - x.square;
		k.isPerfectSquare.ifTrue {
			(k = 0).if {
				a.add!(g(0))
			} {
				a.add!(g(-k));
				a.add!(g(k))
			}
		}
	}
};
a.discretePlot
~~~

![](Help/Image/isPerfectSquare-G.svg)

The turn sequence of the triangle spiral,
OEIS [A023531](https://oeis.org/A023531):

~~~spl svg=H oeis=A023531
0:103.collect { :n |
	(8 * n + 9).isPerfectSquare.boole * 120.degree
}.anglePath.Line
~~~

![](Help/Image/isPerfectSquare-H.svg)

* * *

See also: integerSquareRoot, isInteger, isPerfectCube, sqrt, square

Guides: Integer Functions, Integer Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/PerfectSquare.html)
[2](https://mathworld.wolfram.com/SquareNumber.html),
_OEIS_
[1](https://oeis.org/A000290),
_W_
[1](https://en.wikipedia.org/wiki/Square_number)
[2](https://en.wikipedia.org/wiki/Square_(algebra))
[3](https://en.wikipedia.org/wiki/Square_root)
