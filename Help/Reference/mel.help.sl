# mel

- _mel(x)_

Answer a `Quantity` value indicating the frequency _x_ specified in the _Mel scale_.
Implements the formula of O’Shaughnessy (1987).

```
>>> 549.64.mel
Quantity(440.0, 'hertz')

>>> 3_000.0.mel
Quantity(9_326.9, 'hertz')
```

The inverse is `inMel`:

```
>>> Quantity(440.0, 'hertz').inMel
549.64

>>> Quantity(9_326.9, 'hertz').inMel
3_000.0
```

The direct conversion methods are:

```
>>>  549.64.melToHertz
440.0

>>> 440.0.hertzToMel
549.64
```

Plot Mel scale:

~~~spl svg=A
(0.0 -- 10_000.0).functionPlot(
	hertzToMel/1
)
~~~

![](Help/Image/mel-A.svg)

Compare O’Shaughnessy values with Beranek 1949 mel scale data from Stevens and Volkmann 1940:

~~~spl svg=B
let a = [
	20 160 394 670 1000
	1420 1900 2450 3120 4000
	5100 6600 9000 14000
];
let b = [
	0 250 500 750 1000
	1250 1500 1750 2000 2250
	2500 2750 3000 3250
];
let c = a.hertzToMel;
[b, c].linePlot
~~~

![](Help/Image/mel-B.svg)

Compare O’Shaughnessy values with Umesh et al. 1999 mel scale data from Stevens and Volkmann 1940:

~~~spl svg=C
let a = [
	40 161 200 404 693
	867 1000 2022 3000 3393
	4109 5526 6500 7743 12000
];
let b = [
	43 257 300 514 771
	928 1000 1542 2000 2142
	2314 2600 2771 2914 3228
];
let c = a.hertzToMel;
[b, c].linePlot
~~~

![](Help/Image/mel-C.svg)

Evaluate symbolically:

```
>> hertzToMel(`x`)
(* 2595 (log (+ 1 (/ x 700)) 10))

>> melToHertz(`x`)
(* 700 (- (^ 10 (/ x 2595)) 1))
```

* * *

See also: Frequency, Quantity, hertz, inHertz

Guides: Pitch Functions

References:
_Mathematica_
[1](https://en.wikipedia.org/wiki/Mel_scale)
