# bilateralClip

- _bilateralClip(a, b)_

Waveshaping.
Bilateral clipping.
Clips _a_ to +/- _b_.

At `Float`:

```
>>> (-2.0 .. 2.0).collect { :each |
>>> 	bilateralClip(each, 1.0)
>>> }
[-1.0 -1.0 0.0 1.0 1.0]
```

Fixed clipping:

~~~spl syn=A
sinOsc(400.0, 0.0)
.bilateralClip(0.2)
~~~

Time varying clipping:

~~~spl syn=B
sinOsc(1000.0, 0.0)
.bilateralClip(
	line(0.0, 1.0, 23.0)
) / 2.0
~~~

* * *

See also: bilateralFold, bilateralWrap, clip, excess

Guides: Unit Generators

Categories: Math, Ugen
