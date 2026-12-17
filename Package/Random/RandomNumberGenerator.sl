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

	nextRandomFloat { :self :min Float :max Float |
		self.nextRandomFloat * (max - min) + min
	}

	nextRandomInteger { :self :min SmallInteger :max SmallInteger |
		self.nextRandomSmallInteger(min, max).L
	}

	nextRandomSmallInteger { :self :min SmallInteger :max SmallInteger |
		self.nextRandomFloat(min, max + 1.0).floorFloat
	}

	randomBit { :self :probablity Float :shape |
		self.randomBoolean(probablity, shape).boole
	}

	randomBitmap { :self :probablity Float :shape |
		self.randomBit(probablity, shape).Bitmap
	}

	randomBoolean { :self :probablity Float :shape |
		{
			(self.nextRandomFloat < probablity)
		} ! shape
	}

	randomByteArray { :self :n |
		ByteArray(
			self.randomInteger([0L, 255L], n)
		)
	}

	randomColour { :self :shape |
		{
			RgbColour(
				self.randomReal([0.0, 1.0], [3L]),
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

	randomGreymap { :self :distribution :shape |
		distribution
		.randomVariate(self, shape)
		.clip(0.0, 1.0)
		.Greymap
	}

	randomInteger { :self :range :shape |
		let [a, b] = range.minMax;
		(
			a.isSmallIntegerValuedNumber & {
				b.isSmallIntegerValuedNumber
			}
		).if {
			self.randomSmallInteger(range, shape).L
		} {
			self.randomLargeInteger(range, shape)
		}
	}

	randomIntegerExcluding { :self :range :rejectFunction/1 :shape |
		self.randomNumberExcluding(
			nextRandomInteger/3,
			range,
			rejectFunction/1,
			shape
		)
	}

	randomIntegerExcludingZero { :self :range :shape |
		self.randomIntegerExcluding(range, isZero/1, shape)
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

	randomNumberExcluding { :self :nextFunction/3 :range :rejectFunction/1 :shape |
		let min = range.min;
		let max = range.max;
		{
			let x = nil;
			{
				x := nextFunction(self, min, max)
			}.doWhileTrue {
				rejectFunction(x)
			};
			x
		} ! shape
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

	randomPixelmap { :self :distribution :shape |
		let [w, h] = shape;
		distribution
		.randomVariate(self, [w, h, 3])
		.clip(0.0, 1.0)
		.Pixelmap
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
			self.nextRandomFloat(min, max).floorFloat
		} ! shape
	}

	randomSmallIntegerExcluding { :self :range :rejectFunction/1 :shape |
		self.randomNumberExcluding(
			nextRandomSmallInteger/3,
			range,
			rejectFunction/1,
			shape
		)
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
				let j = self.nextRandomInteger(1L, k);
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
