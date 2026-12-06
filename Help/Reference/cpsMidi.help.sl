# cpsMidi

- _cpsMidi(x)_

Convert cycles per second to midi note number.

Middle C (_C4_ in scientific pitch notation) is defined to be midi note number 60.
The A above middle C has a nominal frequency of 440 hertz:

```
>>> 440.0.cpsMidi
69.0

>>> 16.35160.cpsMidi
12.0
```

Threads over lists and answers fractional values:

```
>>> [
>>> 	261.6255
>>> 	269.2918
>>> 	277.1826
>>> ].cpsMidi
[60.0 60.5 61.0]
```

The inverse is `midiCps`:

```
>>> 440.0.cpsMidi.midiCps
440.0
```

Quantize continuous frequency signals:

~~~spl syn=A
let freq = lfNoise2(
	[2 3]
) * [333 222] + [222 333];
sinOsc(
	freq
	.cpsMidi
	.round([2 3])
	.lag(1E-2)
	.midiCps,
	0
) * 0.1
~~~

Midi note numbers are a linear pitch space,
each twelve steps is an octave:

```
>>> [130.8 261.6 523.2].cpsMidi
[48.0 60.0 72.0]

>>> 48.0 + (12.0 * [0.0 1.0 2.0])
[48.0 60.0 72.0]
```

Plot over a subset of the reals:

~~~spl svg=A
(20.0 -- 1280.0).functionPlot(cpsMidi/1)
~~~

![](Help/Image/cpsMidi-A.svg)

Evaluate symbolically:

```
>> cpsMidi(`x`)
(+ (* (log (/ x 440) 2) 12) 69)
```

* * *

See also: midiCps, ratioMidi

Guides: Pitch Functions, Tuning Functions, Unit Generators

References:
_Csound_
[1](https://csound.com/docs/manual/ftom.html),
_SuperCollider_
[1](https://doc.sccode.org/Classes/SimpleNumber.html#-cpsmidi),
_W_
[1](https://en.wikipedia.org/wiki/Scientific_pitch_notation)

Categories: Math, Ugen
