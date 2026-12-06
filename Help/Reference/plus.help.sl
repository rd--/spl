# plus

- _m + n_

Answer the sum of the numbers _m_ and _n_.
The operator form is `+`.

At `Integer`:

```
>>> 1L + 2L + 3L
6L
```

At `Float`:

```
>>> 3.45 + 6.78 + 0.01
10.24
```

At `Float` and `Integer` combined:

```
>>> 3.0 + 4L
7.0

>>> 158L + 249.0
407.0
```

At `Integer` and `Fraction` combined:

```
>>> 1L + 2L + 3/4
15/4
```

`Complex` numbers add their components:

```
>>> 2J1 + 3J-7
5J-6

>>> 2J2 + -2.5J1.75
-0.5J3.75
```

At `Fraction`:

```
>>> 2/3 + 1/7
17/21

>>> 4/9 + 0/1
4/9
```

Plus threads element-wise over lists:

```
>>> 0.1 + [3 4 5]
[3.1 4.1 5.1]

>>> [1 2 3] + [2 3 4]
[3 5 7]

>>> [1 2 3] + [4 5 6]
[5 7 9]

>>> [1 2; 3 4; 5 6] + [[2 1]]
[3 3; 5 5; 7 7]
```

Plus at `Float` is not always associative:

```
>>> 1.0E20 + (-1.0E20 + 1.0)
0.0

>>> (1.0E20 + -1.0E20) + 1.0
1.0
```

At `Symbol`:

```
>> `m` + `n`
(+ m n)
```

At `Ugen`:

~~~spl syn=A
let a = sinOsc(220, 0);
let b = saw(110);
(a + b) * 0.1
~~~

There is a special optimised case to sum four signals.
Note that the underlying _Sum4_ unit generator requires all inputs be operating at the same rate,
and will crash the synthesiser otherwise.
Should not be used directly,
instead see `mix` and `optimisedSum`:

~~~spl syn=B
let o = sinOsc([111, 333, 555, 777], 0);
let [a, b, c, d] = o * 0.1;
plus(a, b, c, d)
~~~

_a(n)=o(n-1)+o(n-2)_ where _o(n)_ is the number of occurrences of _a(n)_ in _a_ up to _n_,
OEIS [A306246](https://oeis.org/A306246):

~~~spl svg=A oeis=A306246
let m = 250;
let o = List(m, 0);
let p = nil;
let q = nil;
1:m.collect { :n |
	let v = (n <= 2).if {
		n
	} {
		q + p
	};
	q := p;
	p := o[1 + v] := o[1 + v] + 1;
	v
}.scatterPlot
~~~

![](Help/Image/plus-A.svg)

Plot the sine and cosine functions alongside their sum:

~~~spl svg=B
(-2.0.pi -- 2.pi).functionPlot(
	[
		{ :x | x.sin },
		{ :x | x.cos },
		{ :x | x.sin + x.cos }
	]
)
~~~

![](Help/Image/plus-B.svg)

_Rationale_:
`plus` is defined as the constructor for the binary addition operator.
`add` is the name of the method for adding an element to a collection.
The composite of `times` and `plus` is spelled `timesPlus`.

```
>>> let p = [1 2 3];
>>> let q = 4;
>>> (p + q, p.add!(q), p)
([5 6 7], 4, [1 2 3 4])
```

* * *

See also: *, +, -, /, conjugate, sum

Guides: Binary Operators

References:
_Apl_
[1](https://aplwiki.com/wiki/Add)
[2](https://aplwiki.com/wiki/Conjugate),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:-43-),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/plus),
_Mathematica_
[1](https://mathworld.wolfram.com/Addition.html)
[2](https://mathworld.wolfram.com/Plus.html)
[3](https://mathworld.wolfram.com/VectorAddition.html)
[4](https://mathworld.wolfram.com/ComplexAddition.html)
[5](https://reference.wolfram.com/language/ref/Plus.html),
_Octave_
[1](https://docs.octave.org/latest/Arithmetic-Ops.html#XREFplus),
_Smalltalk_
5.6.2.2,
_W_
[1](https://en.wikipedia.org/wiki/Addition)
[2](https://en.wikipedia.org/wiki/Vector_addition)

Categories: Arithmetic, Math, Operator
