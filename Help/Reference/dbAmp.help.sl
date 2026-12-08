# dbAmp

- _dbAmp(x)_

Convert decibels to linear amplitude.
Alias for `dbAmp`.

```
>>> dbAmp(-20.0)
0.1

>>> dbAmp(12.0412)
4.0
```

Threads over lists:

```
>>> [-120.0 -60.0 -40.0 -20.0 0.0 20.0].dbAmp
[0.000001 0.001 0.01 0.1 1.0 10.0]

>>> [-12.041 -6.02 0.0 6.02 12.041].dbAmp
[0.25 0.5 1.0 2.0 4.0]

>>> [60.0, 66.0 .. 90.0].dbAmp
[
	 1000.000
	 1995.262
	 3981.072
	 7943.262
	15848.932
	31622.777
]
```

Plot curve:

~~~spl svg=A
(-120.0 -- 0.0).functionPlot(dbAmp/1)
~~~

![](Help/Image/dbAmp-A.svg)

Fixed amplitude:

~~~spl syn=A
sinOsc(440, 0) * -24.dbAmp
~~~

Modulate amplitude:

~~~spl syn=B
let mul = line(-12, -40, 10).dbAmp;
sinOsc(800, 0) * mul
~~~

Evaluate symbolically:

```
>> dbAmp(`x`)
(^ 10 (* x 0.05))
```

* * *

See also: ampDb

Guides: Signal Processing Functions, Unit Generators

References:
_Csound_
[1](https://csound.com/docs/manual/dbamp.html),
_Max_
[1](https://docs.cycling74.com/reference/dbtoa/),
_W_
[1](https://en.wikipedia.org/wiki/Decibel)
