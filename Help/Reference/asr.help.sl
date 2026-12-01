# asr

- _asr(gate, attackTime, releaseTime, curve)_

Attack, sustain release envelope.

~~~spl syn=A
let gate = lfPulse(0.5, 0, 0.1) > 0;
let attackTime = 0.05;
let releaseTime = 0.7;
let curve = 0;
let env = asr(
	gate,
	attackTime,
	releaseTime,
	curve
);
sinOsc(440, 0) * env * 0.1
~~~

* * *

See also: adsr, envGen, perc

Guides: Unit Generators
