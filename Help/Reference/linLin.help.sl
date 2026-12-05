# linLin

- _linLin(in, srcLow=-1, srcHigh=1, dstLow=0, dstHigh=1)_

Maps a linear range of values to another linear range of values.

- in: input to convert
- srcLow: lower limit of input range
- srcHigh: upper limit of input range
- dstLow: lower limit of output range
- dstHigh: upper limit of output range

Map oscillator to frequency:

~~~spl syn=A
let mod = sinOsc(line(1, 10, 10), 0);
sinOsc(
	linLin(mod, -1, 1, 100, 900),
	0
) * 0.1
~~~

Modulating destination values:

~~~spl syn=B
let mod = lfNoise2(80);
sinOsc(
	mod.linLin(
		-1,
		1,
		mouseX(200, 8000, 1, 0.2),
		mouseY(200, 8000, 1, 0.2)
	),
	0
) * 0.1
~~~

Modulating source and destination values:

~~~spl syn=C
let mod = lfNoise2(80);
sinOsc(
	mod.linLin(
		sinOsc(0.2, 0),
		sinOsc(0.2543, 0),
		mouseX(200, 8000, 1, 0.2),
		mouseY(200, 8000, 1, 0.2)
	),
	0
) * 0.1
~~~

Rescale low-frequency sawtooth oscillator output as frequency control:

~~~spl syn=D
let f = lfSaw(1, 1).linLin(-1, 1, 220, 440);
sinOsc(f.lag(0.05), 0) * 0.1
~~~

At `Float`:

```
>>> [0.0 0.5 1.0].collect { :each |
>>> 	each.linLin(0.0, 1.0, 3.0, 9.0)
>>> }
[3.0 6.0 9.0]
```

Invert a bipolar sine signal and scale to be unipolar:

~~~spl svg=A
(0.0 -- 2.0.pi).functionPlot(
	[
		{ :x | x.sin },
		{ :x | x.sin.linLin(-1, 1, 1, 0) }
	]
)
~~~

![](Help/Image/linLin-A.svg)

* * *

See also: linExp, rescale

Guides: Unit Generators

References:
_Csound_
[1](https://csound.com/docs/manual/linlin.html),
_Max_
[1](https://docs.cycling74.com/reference/scale/)
[2](https://docs.cycling74.com/reference/gen_common_scale/),
_SuperCollider_
[1](https://doc.sccode.org/Classes/linLin.html)

Categories: Ugen
