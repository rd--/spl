# allpassL

- _allpassN(in=0, maxdelaytime=0.2, delaytime=0.2, decaytime=1)_

All pass delay line, linear interpolation.

Mouse controls decay time:

~~~spl syn=A
let t = dust([2, 2]);
let z = pinkNoise() * decay(
	t * 0.5,
	tRand(0.05, 0.15, t)
);
let decayTime = mouseY(0.5, 1.5, 0, 0.2);
8.timesRepeat {
	let delayTime = {
		(0.0 -- 0.1).randomElement
	} ! 2;
	z := allpassL(
		z,
		delayTime,
		delayTime,
		decayTime
	)
};
z
~~~

Mouse controls feedback coefficient:

~~~spl syn=B
let t = dust([2, 2]);
let z = pinkNoise() * decay(
	t * 0.5,
	tRand(0.05, 0.15, t)
);
let feedbackCoefficient = mouseY(
	0.35, 0.65, 0, 0.2
);
8.timesRepeat {
	let delayTime = {
		(0.0 -- 0.1).randomElement
	} ! 2;
	let decayTime = delayTime / (
		feedbackCoefficient.log
		/
		-60.dbAmp.log.abs
	);
	z := allpassL(
		z,
		delayTime,
		delayTime,
		decayTime
	)
};
z
~~~

Show calculation of feedback coefficient and decay time:

```
>>> let delayTime = 0.1;
>>> let decayTime = 1;
>>> 0.001 ^ (
>>> 	delayTime / decayTime.abs
>>> ) * decayTime.sign
0.5012

>>> let delayTime = 0.1;
>>> let feedbackCoefficient = 0.5;
>>> delayTime / (
>>> 	feedbackCoefficient.log
>>> 	/
>>> 	0.001.log.abs
>>> )
-0.9966
```

* * *

See also: allpassC, allpassN, combL

Guides: Unit Generators

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/AllpassL.html)
