/* Slow beating harmonic sines (Jmcc) #7 */
{
	let n = 8; /* number of notes */
	let d = 0.4; /* beat frequency deviation */
	let m = 5; /* harmonics per note */
	let p = [];
	let q = [];
	let k = 24 + [1 .. 12].randomElement;
	n.timesRepeat {
		let freq = ([0 2 4 5 7 9].randomElement + (iRand(0, 7) * 12) + k).midiCps;
		[p q].do { :each |
			[1 2 4 5 6].do { :h |
				each.add!(freq * h + rand(-d, d))
			}
		}
	};
	[p q].collect { :freq |
		sinOscBank(freq, 0.1, { 2 * rand(0, 1.pi) } ! (m * n))
	} / n
}.xFadeTextureProgram(6, 3)
