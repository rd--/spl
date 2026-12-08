# ampDb

- _ampDb(x)_

Convert linear amplitude to decibels.
Equal to `log10` of _x_ `times` twenty.
Inverse of `dbAmp`.

```
>>> ampDb(0.1)
-20.0

>>> 0.1.log10 * 20.0
-20.0

>>> ampDb(4.0)
12.0412

>>> 4.0.log10 * 20.0
12.0412
```

Threads over lists,
powers to ten and powers of two:

```
>>> [0.000001 0.001 0.01 0.1 1.0 10.0].ampDb
[-120.0 -60.0 -40.0 -20.0 0.0 20.0]

>>> [0.25 0.5 1.0 2.0 4.0].ampDb
[-12.04 -6.02 0.0 6.02 12.04]

>>> [
>>> 	 1000.000
>>> 	 1995.262
>>> 	 3981.072
>>> 	 7943.262
>>> 	15848.932
>>> 	31622.777
>>> ].ampDb
[60.0, 66.0 .. 90.0]
```

Plot curve:

~~~spl svg=A
(0.001 -- 1.0).functionPlot(ampDb/1)
~~~

![](Help/Image/ampDb-A.svg)

Compare linear and exponential curves as frequency control:

~~~spl syn=A
sinOsc(
	[
		line(0.001, 1, 2).ampDb,
		line(-96, 0.001, 2)
	] * 110 + 110,
	0
) * 0.1
~~~

Evaluate symbolically:

```
>> ampDb(`x`)
(* (log x 10) 20)
```

* * *

See also: dbAmp

Guides: Signal Processing Functions, Unit Generators

References:
_Csound_
[1](https://csound.com/docs/manual/ampdb.html),
_Mathworks_
[1](https://mathworks.com/help/signal/ref/mag2db.html)
[2](https://mathworks.com/help/signal/ref/pow2db.html),
_Max_
[1](https://docs.cycling74.com/reference/atodb/),
_W_
[1](https://en.wikipedia.org/wiki/Decibel)

Categories: Math, Ugen, Converting
