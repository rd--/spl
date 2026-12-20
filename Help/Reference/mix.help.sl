# mix

- _mix(m, r)_

Mix an array of arrays of signals to an array of signals,
accoring to the rule table _r_,
or as configured in `Preferences`.

Evaluate symbolically:

```
>> [[`a`, `b`]]
>> .mix
[a, b]

>> [[`a`, `b`], [`c`, `d`]]
>> .mix
[(+ a c), (+ b d)]
```

Mix a 2×2 matrix to a stereo output pair:

~~~spl syn=A
sinOsc(
	[
		333 555;
		444 777
	],
	0
).mix * 0.1
~~~

The rule table is keyed by name,
the name is derived from the shape of the array:

```
>>> let m = [[`a` `b`]];
>>> (
>>> 	m.mixDeriveMatrixName,
>>> 	m.irregularShape
>>> )
('1×2', [1, [2]])

>>> let m = [`a` `b`; `c` `d`];
>>> (
>>> 	m.mixDeriveMatrixName,
>>> 	m.irregularShape
>>> )
('2×2', [2, [2]])

>>> let m = [`a` `b`; `c`; `d`];
>>> (
>>> 	m.mixDeriveMatrixName,
>>> 	m.irregularShape
>>> )
('1×2+2×1', [3, [2, 1, 1]])

>>> let m = [`a` `b`; `c` `d` `e` `f`];
>>> (
>>> 	m.mixDeriveMatrixName,
>>> 	m.irregularShape
>>> )
('1×2+1×4', [2, [2, 4]])
```

* * *

See also: eqPan, sparseMatrixMixer, splay, sum

Guides: Unit Generators
