# ! (exclamationMark)

- _x.!_
- _x ! n_

The unary case is the operator form of `factorialOrGamma`:

```
>>> 9L.!
362880L
```

Note that the answer at integer valued `Float` is not an `Integer`:

```
>>> 9.0.!
362880.0
```

The binary case at `Function` is the operator form of `duplicate`:

```
>>> { 1 } ! [2 3]
[
	1 1 1;
	1 1 1
]
```

The binary case at `List` is `reshape`:

```
>>> [1 2 3] ! [3 4]
[
	1 2 3 1;
	2 3 1 2;
	3 1 2 3
]
```

To duplicate a scalar value it can be enclosed in either a function or a list:

~~~spl svg=A
let r = Sfc32(738219);
(
	{
		let x = r.nextRandomFloat;
		{ x } ! 8
	} ! 16
).catenate.stepPlot
~~~

![](Help/Image/exclamationMark-A.svg)

The name of this operator is `exclamationMark`.

`!` is both an operator and a syntax token.
As a syntax token `!` is part of `Type Definition Syntax`.

`!` is a SuperCollider idiom:

~~~spl syn=A
{
	sinOsc(
		iRand(48, 72).midiCps,
		0
	) * rand(0.05, 0.1)
} ! 2
~~~

The particular case of duplicating a signal function and then panning it:

~~~spl syn=B
{ :tr |
	sinOsc(
		{
			tiRand(48, 72, tr).midiCps
		} ! 7,
		0
	).splay * 0.1
}.overlapTexture(4, 4, 2).mix
~~~

can be written more simply using the `!^` operator:

~~~spl syn=C
{ :tr |
	{
		sinOsc(
			tiRand(48, 72, tr).midiCps,
			0
		)
	} !^ 7 * 0.1
}.overlapTexture(4, 4, 2).mix
~~~

* * *

See also: !^, #, duplicate, factorialOrGamma

Guides: Binary Operators, Copying Functions, Type Definition Syntax

Unicode: ! U+00021 Exclamation Mark
