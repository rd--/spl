# playEvery

- _playEvery(f/1, i/0, c=system.clock)_

Schedule sound generating function _f_ at intervals.
Evaluate the function _f_ now,
and re-schedule recursively after interval _i_ seconds.
_f_ receives one argument,
the delay time until it will next be invoked.

In the two-argument form scheduling is on the `system` clock.

In the example below the next delay time is used to calculate the duration of the current sound,
so that is does not overlap by very much with the next sound:

~~~spl scheduler
{ :nextDelay |
	let attack = (0.0 -- 1.0).randomElement;
	let decay = (2.0 -- 3.0).randomElement;
	let transition = attack + decay;
	let sustain = nextDelay - transition + 0.5;
	release(
		pan2(
			sinOsc(
				iRand(48, 72).midiCps,
				0
			),
			rand(-1.0, 1.0),
			rand(0.0, 0.1)
		),
		attack,
		sustain.max(0.0),
		decay
	)
}.playEvery {
	(1.0 -- 3.5).randomElement
}
~~~

* * *

See also: Clock, play, playAt, schedule

Guides: Scheduling Functions, SuperCollider Functions
