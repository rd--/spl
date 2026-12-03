/* Staffan Liljegren 980525 ; Rd (edit) */
{ :currentTime |
	system.coin(1 / 7).ifFalse {
		let chord = [
			60 63 67;
			65 68 72;
			55 58 62
		].randomElement;
		let iot = (1 / [3 5 7 11 13 17]).randomElement;
		(iot * [0 .. 2]).do { :startTime |
			let note = (chord.randomElement - [0 12 24].randomElement).midiCps;
			let x = decay(
				impulse(0, 0) * rand(0.1, 0.2),
				rand(0.1, 0.3)
			) * brownNoise();
			let y = combC(x, 0.05, 1 / note, rand(2, 3));
			release(
				eqPan(y, rand(-1, 1)),
				0.02, 3, 3
			).playAt(currentTime + startTime)
		}
	};
	1
}.schedule
