@RandomNumberGenerator {

	initialize! { :self :seed |
		self.seed := seed;
		self.reset!;
		self
	}

	isRandomNumberGenerator { :self |
		true
	}

	next { :self |
		self.nextRandomFloat
	}

	nextRandomFloat { :self |
		self.error('@RandomNumberGenerator>>nextRandomFloat: type responsibility')
	}

	nextRandomFloat { :self :min :max |
		self.nextRandomFloat * (max - min) + min
	}

	nextRandomSmallInteger { :self :min :max |
		self.nextRandomFloat(
			SmallInteger(min),
			SmallInteger(max) + 1.0
		).floor
	}

	randomBit { :self :probablity :shape |
		self.randomBoolean(probablity, shape).boole
	}

	randomBoolean { :self :probablity :shape |
		{
			(self.nextRandomFloat < probablity)
		} ! shape
	}

	randomByteArray { :self :n |
		self.randomSmallInteger([0L, 255L], n).ByteArray
	}

	randomColour { :self :shape |
		{
			RgbColour(
				self.randomReal([0.0, 1.0], [3]),
				self.randomReal([0.0, 1.0], [])
			)
		} ! shape
	}

	randomComplex { :self :range :shape |
		let [min, max] = range;
		Complex(
			self.randomReal([min.real, max.real], shape),
			self.randomReal([min.imaginary, max.imaginary], shape)
		)
	}

	randomCycle { :self :anInteger |
		anInteger.iota.sattoloShuffle!(self).Permutation
	}

	randomInteger { :self :range :shape |
		let [a, b] = range;
		(
			a.isSmallIntegerValuedNumber & {
				b.isSmallIntegerValuedNumber
			}
		).if {
			self.randomSmallInteger(range, shape)
		} {
			self.randomLargeInteger(range, shape)
		}
	}

	randomLargeInteger { :self :range :shape |
		let [a, b] = range;
		{
			a + self.randomLargeIntegerUpTo(b - a)
		} ! shape
	}

	randomLargeIntegerUpTo { :self :u |
		let k = u.digitLength;
		let h = u.highBitOfInteger;
		let m = (2L ^ h) - 1L;
		let x = nil;
		{
			let bytes = self.randomByteArray(k);
			x := bytes.decodeInteger(true).bitAnd(m);
			x <= 0L || (x > u)
		}.whileTrue;
		x
	}

	randomPermutation { :self :anInteger :shape |
		{
			self.fisherYatesShuffle!(anInteger.iota).Permutation
		} ! shape
	}

	randomPermutation { :self :anInteger |
		self.randomPermutation(anInteger, [])
	}

	randomPermutationList { :self :anInteger :shape |
		self.randomPermutation(anInteger, shape).collect(permutationList/1)
	}

	randomPermutationList { :self :anInteger |
		self.randomPermutation(anInteger, []).permutationList
	}

	randomReal { :self :range :shape |
		let min = range.min;
		let max = range.max;
		{
			self.nextRandomFloat(min, max)
		} ! shape
	}

	randomSample { :self :aCollection :count |
		self.randomSampleLargePool(aCollection, count)
	}

	randomSampleLargePool { :self :aCollection :count |
		let answer = [];
		(count > aCollection.size).ifTrue {
			count := aCollection.size
		};
		{
			count > 0L
		}.whileTrue {
			let next = aCollection.randomChoice(self, []);
			answer.includes(next).ifFalse {
				answer.add!(next);
				count := count - 1L
			}
		};
		answer
	}

	randomSampleSmallPool { :self :aCollection :count |
		let pool = aCollection.List;
		let answer = [];
		(count > aCollection.size).ifTrue {
			count := aCollection.size
		};
		{
			count > 0L
		}.whileTrue {
			let next = pool.randomChoice(self, []);
			answer.add!(next);
			pool.remove!(next);
			count := count - 1L
		};
		answer
	}

	randomSmallInteger { :self :range :shape |
		let min = SmallInteger(range.min);
		let max = SmallInteger(range.max) + 1.0;
		{
			self.nextRandomFloat(min, max).floor
		} ! shape
	}

	randomSmallIntegerExcluding { :self :range :aFunction/1 :shape |
		let min = SmallInteger(range.min);
		let max = SmallInteger(range.max) + 1.0;
		{
			let x = nil;
			{
				x := self.nextRandomFloat(min, max).floor
			}.doWhileTrue {
				aFunction(x)
			};
			x
		} ! shape
	}

	randomSmallIntegerExcludingZero { :self :range :shape |
		self.randomSmallIntegerExcluding(range, isZero/1, shape)
	}

	randomSubsequence { :self :aSequence :aNumber |
		let answer = [];
		aSequence.do { :each |
			(self.nextRandomFloat < aNumber).ifTrue {
				answer.add!(each)
			}
		};
		answer
	}

	randomWeightedChoice { :self :e :w :shape |
		let k = w.sum;
		let x = (k = 1).if { w } { w / k };
		let m = AliasMethod(x);
		{
			e[m.nextRandom(self)]
		} ! shape
	}

	randomWeightedIndex { :self :aSequence |
		let r = self.nextRandomFloat;
		let sum = 0;
		let answer = 1;
		withReturn { :return/1 |
			aSequence.do { :each |
				sum := sum + each;
				(sum > r).ifTrue {
					answer.return
				};
				answer := answer + 1
			};
			answer
		}
	}

	reservoirSampleAlgorithmL { :self :s :k |
		let n = s.size;
		let r = s.copyFromTo(1L, k);
		let w = (self.nextRandomFloat.log / k).exp;
		let i = k + 1L;
		{
			i <= n
		}.whileTrue {
			i := i + (self.nextRandomFloat.log / (1.0 - w).log).floor + 1L;
			(i <= n).ifTrue {
				let j = self.nextRandomSmallInteger(1L, k);
				r[j] := s[i];
				w := w * (self.nextRandomFloat.log / k).exp
			}
		};
		r
	}

}

+@Object {

	isRandomNumberGenerator { :self |
		false
	}

}

+Float {

	randomReal { :max :shape |
		system.randomReal([0, max], shape)
	}

	randomReal { :max |
		system.randomReal([0, max], [])
	}

	randomRealBipolar { :max |
		system.randomReal([max.negate, max], [])
	}

	randomSmallIntegerBipolar { :max |
		system.randomSmallInteger([max.negate, max], [])
	}

}
