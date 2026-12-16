/* Requires: RegularExpression String */

Float! : [Object, Copy, Store, Json, Equal, Compare, Number, Binary, ImplicitInteger] {

	[Float, F] { :self |
		self
	}

	SmallInteger { :self |
		self.isSmallInteger.if {
			self
		} {
			self.error('Float>>SmallInteger: not integer')
		}
	}

	[absoluteValue, abs] { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.abs(p1);
		>
	}

	adaptToFractionAndApply { :self :operand :aFunction/2 |
		aFunction(Float(operand), self)
	}

	adaptToIntegerAndApply { :self :anInteger :aFunction/2 |
		aFunction(Float(anInteger), self)
	}

	assertIsFinite { :self :message |
		self.assert(message) {
			self.isFinite
		}
	}

	assertIsSmallInteger { :self :message |
		self.assert(message) {
			self.isSmallInteger
		}
	}

	bitAnd { :self :operand |
		operand.isFloat.if {
			self.uncheckedBitAnd(operand)
		} {
			operand.adaptToNumberAndApply(self, bitAnd/2)
		}
	}

	bitNot { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		if (sl.isJsBitwiseFloat(p1)) {
			return ~p1;
		}
		>
		self.error('bitNot: not bitwise')
	}

	bitOr { :self :operand |
		operand.isFloat.if {
			self.uncheckedBitOr(operand)
		} {
			operand.adaptToNumberAndApply(self, bitOr/2)
		}
	}

	[bitShiftLeft, <<] { :self :operand |
		operand.isFloat.if {
			uncheckedBitShiftLeft(self, operand)
		} {
			operand.adaptToNumberAndApply(self, bitShiftLeft/2)
		}
	}

	[bitShiftRight, >>] { :self :operand |
		operand.isFloat.if {
			uncheckedBitShiftRight(self, operand)
		} {
			operand.adaptToNumberAndApply(self, bitShiftRight/2)
		}
	}

	[bitShiftRightUnsigned, >>>] { :self :operand |
		operand.isFloat.if {
			uncheckedBitShiftRightUnsigned(self, operand)
		} {
			operand.adaptToNumberAndApply(self, bitShiftRightUnsigned/2)
		}
	}

	bitTest { :self :anInteger |
		self.bitAnd(1.0 << (anInteger - 1.0)) != 0.0
	}

	bitXor { :self :operand |
		operand.isFloat.if {
			uncheckedBitXor(self, operand)
		} {
			operand.adaptToNumberAndApply(self, bitXor/2)
		}
	}

	ceiling { :self |
		<primitive:	/* (Float) -> Integer|Float */
		const p1 = _self;
		return Number.isFinite(p1) ? BigInt(Math.ceil(p1)) : p1;
		>
	}

	ceilingFloat { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.ceil(p1);
		>
	}

	ceilingQuotient { :a :b |
		(a / b).ceiling
	}

	chop { :self :epsilon |
		(self.abs < epsilon).if {
			0.0
		} {
			self
		}
	}

	chop { :self |
		self.chop(1.0E-10)
	}

	concisePrintString { :self |
		self.uncheckedFloatString(10)
	}

	continuedFraction { :self :limit |
		let answer = [];
		let i = self.floor;
		let f = self - i;
		{
			(limit > 1) & {
				f.isVeryClose(0.0).not
			}
		}.whileTrue {
			answer.add!(i.L);
			f := 1.0 / f;
			i := f.floor;
			f := f - i;
			limit := limit - 1
		};
		answer.add!(i.L);
		answer
	}

	continuedFraction { :self |
		self.continuedFraction(24)
	}

	countLeadingOnes { :self :base :wordSize |
		self.bitNot.countLeadingZeroes(base, wordSize)
	}

	countLeadingZeroes { :self :base :wordSize |
		(
			base = 2 & {
				wordSize = 32
			}
		).if {
			self.uncheckedCountLeadingZeroes
		} {
			Integer(self).countLeadingZeroes(base, wordSize)
		}
	}

	countTrailingOnes { :self :base :wordSize |
		self.bitNot.countTrailingZeroes(base, wordSize)
	}

	countTrailingZeroes { :self :base :wordSize |
		(
			base = 2 & {
				wordSize = 32
			}
		).if {
			self.uncheckedCountTrailingZeroes
		} {
			self.error('countTrailingZeroes', [base, wordSize])
		}
	}

	cubeRoot { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.cbrt(p1);
		>
	}

	decimalStringToPrecision { :self :operand |
		<primitive:	/* (Float, Integer) -> String */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1.toPrecision(Number(p2));
		}
		>
		self.error('decimalStringToPrecision: not integer precision', [operand])
	}

	decimalStringToScale { :self :operand |
		<primitive:	/* (Float, Integer) -> String */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1.toFixed(Number(p2));
		}
		>
		self.error('decimalStringToScale: not integer precision', [operand])
	}

	decimalStringToScaleWithoutPrimitive { :self :places |
		(places <= 0).if {
			self.round.integerString
		} {
			let rounder = 10.0 ^ places;
			let round = self.round(rounder.reciprocal);
			let prefix = round.isNegative.if { '-' } { '' };
			let roundFractionPart = (
				round.abs.fractionalPart * rounder
			).round; /* Truncate? */
			[
				prefix,
				round.abs.integerPart.integerString,
				'.',
				roundFractionPart.integerString.padLeft([places], '0')
			].stringCatenate
		}
	}

	denominator { :self |
		self.isIntegerValuedNumber.if {
			1L
		} {
			self.error('denominator: not integer valued number')
		}
	}

	[divide, divideFloat, /] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 / p2;
		}
		>
		operand.adaptToNumberAndApply(self, divide/2)
	}

	divideFraction { :self :operand |
		<primitive:	/* (Float, Float) -> Float|Fraction */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			if (p1 === 0.0) {
				return Infinity;
			}
			if (Number.isSafeInteger(p1) && Number.isSafeInteger(p2)) {
				return _Fraction_2(p1, p2);
			}
			return p1 / p2;
		}
		>
		operand.adaptToNumberAndApply(self, divideFraction/2)
	}

	encodeFloat32 { :self :littleEndian |
		<primitive:	/* (Float, Boolean) -> ByteArray */
		const p1 = _self;
		const p2 = _littleEndian;
		return sc.encodeFloat32(p1, p2);
		>
	}

	encodeFloat64 { :self :littleEndian |
		<primitive:	/* (Float, Boolean) -> ByteArray */
		const p1 = _self;
		const p2 = _littleEndian;
		return sc.encodeFloat64(p1, p2);
		>
	}

	[encodeJson, floatToJson] { :self |
		self.uncheckedEncodeJson
	}

	exp { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.exp(p1)
		>
	}

	[factorial, !] { :self |
		(1.0 + self).gamma
	}

	floatString { :self :radix |
		radix.isIntegerValuedNumber.if {
			let answer = self.uncheckedFloatString(radix);
			self.isIeeeInteger.ifTrue {
				answer := answer ++ '.0'
			};
			answer
		} {
			radix.adaptToNumberAndApply(self, floatString/2)
		}
	}

	floatString { :self :radix :k |
		let i = self.integerPart;
		(k <= 0).if {
			i.integerString(radix)
		} {
			let f = self - i;
			'%.%'.format(
				[
					i.integerString(radix),
					f.floatString(radix).drop(2).take(k)
				]
			)
		}
	}

	floor { :self |
		<primitive:	/* (Float) -> Integer|Float */
		const p1 = _self;
		return Number.isFinite(p1) ? BigInt(Math.floor(p1)) : p1;
		>
	}

	floorFloat { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.floor(p1);
		>
	}

	floorQuotient { :a :b |
		(a / b).floor
	}

	[fractionExponent, frexp] { :self |
		<primitive:	/* (Float) -> Float[] */
		const value = _self;
		/* https://blog.codefrau.net/2014/08/deconstructing-floats-frexp-and-ldexp.html */
		if (value === 0.0) {
			return [value, 0.0];
		}
		const data = new DataView(new ArrayBuffer(8));
		data.setFloat64(0.0, value);
		let bits = (data.getUint32(0.0) >>> 20.0) & 0x7FF;
		if (bits === 0.0) {
			data.setFloat64(0.0, value * Math.pow(2.0, 64.0));
			bits = ((data.getUint32(0.0) >>> 20.0) & 0x7FF) - 64.0;
		}
		let exponent = bits - 1022.0;
		let mantissa = _ldexp_2(value, -exponent);
		return [mantissa, exponent];
		>
	}

	fractionalPart { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return p1 % 1.0;
		>
	}

	hypotenuse { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return Math.hypot(p1, p2);
		}
		>
		operand.adaptToNumberAndApply(self, hypotenuse/2)
	}

	i32BitRotateLeft { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return (p1 << p2) | (p1 >>> (32.0 - p2));
		}
		>
		self.error('Float>>i32BitRotateLeft', [operand])
	}

	i32BitRotateRight { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return (p1 >> p2) | (p1 << (32.0 - p2));
		}
		>
		self.error('Float>>i32BitRotateRight', [operand])
	}

	i32Plus { :a :b |
		(a + b).wrapExclusive(-2147483648.0, 2147483647.0 + 1.0)
	}

	i32Times { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		return Math.imul(p1, p2);
		>
	}

	ieeeRemainder { :self :operand |
		uncheckedIeeeRemainder(self, Float(operand))
	}

	ifNaN { :self :whenNaN/0 :whenNotNaN/1 |
		self.isNaN.if {
			whenNaN()
		} {
			whenNotNaN(self)
		}
	}

	integerChop { :self :epsilon |
		let nearestInteger = self.round;
		((self - nearestInteger).abs < epsilon).if {
			nearestInteger
		} {
			self
		}
	}

	integerChop { :self |
		self.integerChop(1E-10)
	}

	[integerPart, truncate] { :self |
		<primitive:	/* (Float) -> Integer|Float */
		const p1 = _self;
		return Number.isFinite(p1) ? BigInt(Math.trunc(p1)) : p1;
		>
	}

	[integerSquareRoot, isqrt] { :self |
		self.sqrt.floor
	}

	isBitwise { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		return sl.isJsBitwiseFloat(p1);
		>
	}

	isByte { :self |
		self.isSmallInteger & {
			self.isBetween(0.0, 255.0)
		}
	}

	isCloseBy { :self :aNumber :epsilon |
		aNumber.isNumber.not.if {
			false
		} {
			(self = 0.0).if {
				aNumber.abs < epsilon
			} {
				(aNumber = 0.0).if {
					self.abs < epsilon
				} {
					let other = Float(aNumber);
					self = other | {
						let z = self.abs;
						(z < epsilon).if {
							other.abs < epsilon
						} {
							(self - other).abs / (z.max(other.abs)) < epsilon
						}
					}
				}
			}
		}
	}

	[isEqual, =] { :self :operand |
		<primitive:	/* (Float, Float) -> Boolean */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 === p2;
		}
		>
		operand.isNumber & {
			operand.adaptToNumberAndApply(self, isEqual/2)
		}
	}

	isEven { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		if (Number.isInteger(p1)) {
			if (!Number.isSafeInteger(p1)) {
				throw new Error('Float>>isEven: not SmallInteger');
			};
			return (p1 % 2.0) === 0.0;
		}
		>
		false
	}

	[isFinite, isRealValuedNumber] { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		return Number.isFinite(p1);
		>
	}

	isIeeeInteger { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		return Number.isInteger(p1);
		>
	}

	isImmediate { :unused |
		true
	}

	isIntegerValuedNumber { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		return Number.isSafeInteger(p1);
		>
	}

	[isLess, <] { :self :operand |
		<primitive:	/* (Float, Float) -> Boolean */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 < p2;
		}
		>
		operand.adaptToNumberAndApply(self, isLess/2)
	}

	[isLessOrEqual, <=] { :self :operand |
		<primitive:	/* (Float, Float) -> Boolean */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 <= p2;
		}
		>
		operand.adaptToNumberAndApply(self, isLessOrEqual/2)
	}

	isLiteral { :self |
		true
	}

	isNaN { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		return Number.isNaN(p1);
		>
	}

	isNearInteger { :self :epsilon |
		(self - self.round).abs < epsilon
	}

	isNegativeZero { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		return Object.is(p1, -0.0);
		>
	}

	isOdd { :self |
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		if (Number.isInteger(p1)) {
			if (!Number.isSafeInteger(p1)) {
				throw new Error('isOdd: Not SmallInteger');
			};
			return Math.abs(p1 % 2.0) === 1.0;
		}
		>
		false
	}

	isRational { :self |
		self.isIntegerValuedNumber
	}

	[isSmallInteger, isSmallIntegerValuedNumber, isExact] { :self |
		/* self.abs <= 9_007_199_254_740_991 */
		<primitive:	/* (Float) -> Boolean */
		const p1 = _self;
		return Number.isSafeInteger(p1);
		>
	}

	[loadExponent, ldexp] { :self :operand |
		<primitive:	/* (Float, Integer) -> Float */
		let mantissa = _self;
		let exponent = Number(_operand);
		/* https://blog.codefrau.net/2014/08/deconstructing-floats-frexp-and-ldexp.html */
		let steps = Math.min(3.0, Math.ceil(Math.abs(exponent) / 1023.0));
		let result = mantissa;
		for (let i = 0; i < steps; i++) {
			result *= Math.pow(2.0, Math.floor((exponent + i) / steps));
		}
		return result;
		>
	}

	log { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		if (p1 >= 0.0) {
			return Math.log(p1);
		}
		>
		Complex(self, 0.0).log
	}

	log { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		return Math.log(p1) / Math.log(Number(p2));
		>
	}

	log10 { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.log10(p1);
		>
	}

	log2 { :self |	/* (Float) -> Float */
		<primitive:
		const p1 = _self;
		return Math.log2(p1);
		>
	}

	mantissaExponent { :x :b |
		let i = x.integerPart;
		let k = i.integerLength(b);
		[
			x / (b ^ k),
			k
		]
	}

	[maximum, max] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return Math.max(p1, p2);
		}
		>
		maximum(operand, self)
	}

	[minimum, min] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return Math.min(p1, p2);
		}
		>
		minimum(operand, self)
	}

	minkowskiQuestionMark { :x |
		let y = (x / 1.0).floorFloat;
		let p = x % 1.0;
		let q = 1.0 - p;
		let d = 0.5;
		{
			y + d > y
		}.whileTrue {
			(p < q).if {
				q := q - p
			} {
				p := p - q;
				y := y + d
			};
			d := d / 2.0
		};
		y
	}

	[modulo, mod, %] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return ((p1 % p2) + p2) % p2;
		}
		>
		operand.adaptToNumberAndApply(self, mod/2)
	}

	newtonRaphsonMethod { :epsilon :tolerance :iterationCount :x0 :f/1 :fPrime/1 |
		withReturn { :return/1 |
			iterationCount.timesRepeat {
				let y = f(x0);
				let yPrime = fPrime(x0);
				let x1 = (yPrime.abs > epsilon).if {
					x0 - (y / yPrime)
				} {
					ε.error('newtonRaphsonMethod: y < ε', [tolerance, iterationCount])
				};
				((x1 - x0).abs <= tolerance).ifTrue {
					x1.return
				};
				x0 := x1
			};
			'newtonRaphsonMethod: failed to converge'.error
		}
	}

	nthRoot { :self :aPositiveInteger |
		(
			aPositiveInteger.isIntegerValuedNumber.not | {
				aPositiveInteger.isNegative
			}
		).ifTrue {
			'nthRoot: only defined for positive integers'.error
		};
		self.isNegative.if {
			aPositiveInteger.isOdd.if {
				(self.negate ^ (1.0 / aPositiveInteger)).negate
			} {
				'nthRoot: negative numbers do not have even roots.'.error
			}
		} {
			self ^ (1.0 / aPositiveInteger)
		}
	}

	numerator { :self |
		Integer(self)
	}

	one { :unused |
		1.0
	}

	[plus, +] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 + p2;
		}
		>
		operand.adaptToNumberAndApply(self, plus/2)
	}

	[power, ^] { :self :operand |
		operand.isFloat.if {
			operand.isIntegerValuedNumber.if {
				self.raisedToInteger(
					Integer(operand)
				)
			} {
				self.isNegative.if {
					Complex(self, 0.0) ^ operand
				} {
					self.raisedToFloat(operand)
				}
			}
		} {
			operand.adaptToNumberAndApply(self, power/2)
		}
	}

	printString { :self |
		self.floatString(10L)
	}

	printStringToAtMostPlaces { :self :anInteger |
		self.isIntegerValuedNumber.if {
			self.printString
		} {
			self.decimalStringToScale(anInteger)
		}
	}

	printStringWithCommas { :self |
		<primitive:	/* (Float) -> String */
		const p1 = _self;
		return p1.toLocaleString('en-US');
		>
	}

	quotientFloat { :self :operand |
		self.quotientBy(operand, truncateFloat/1)
	}

	radixString { :self SmallInteger :radix SmallInteger |
		(radix = 10L).if {
			self.printString
		} {
			let unsignedAnswer = '%b%'.format(
				[
					radix.integerString(10L),
					self.abs.integerString(radix)
				]
			);
			self.isNegative.if {
				'-' ++ unsignedAnswer
			} {
				unsignedAnswer
			}
		}
	}

	raisedToFloat { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return Math.pow(p1, p2);
		}
		>
		'Float>>raisedToFloat: not Float'.error
	}

	raisedToPositiveInteger { :self :operand SmallInteger |
		self.uncheckedPower(operand)
	}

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

	realDigits { :self :base :size |
		(base != 10).if {
			self.error('Float>>realDigits: not implemented unless base=10')
		} {
			let x = self.abs;
			(x = 0).if {
				[List(size, 0.0), 1.0]
			} {
				let exponent = (x.log10 + 1.0).round;
				[
					(
						(x * (10.0 ^ (size - exponent)))
						.round
						.integerDigits(10L, size)
					),
					exponent
				]
			}
		}
	}

	realExponent { :x :b |
		x.abs.log(b)
	}

	[remainder, \\] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 % p2;
		}
		>
		operand.adaptToNumberAndApply(self, remainder/2)
	}

	replaceNaN { :x :y |
		x.isNaN.if {
			y
		} {
			x
		}
	}

	round { :self |
		<primitive:	/* (Float) -> Integer|Float */
		const p1 = _self;
		return Number.isFinite(p1) ? BigInt(Math.round(p1)) : p1;
		>
	}

	roundFloat { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.round(p1);
		>
	}

	roundTiesEven { :n |
		(n.fractionalPart.abs = 0.5).if {
			2L * (n / 2.0).round
		} {
			n.round
		}
	}

	shallowCopy { :self |
		self
	}

	sign { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.sign(p1);
		>
		/*
		(self < 0).if {
			-1
		} {
			(self > 0).if {
				1
			} {
				0
			}
		}
		*/
	}

	signExponentMantissa { :self |
		<primitive:	/* Float -> Float[] */
		const p1 = _self;
		const floatArray = new Float64Array(1);
		const byteArray = new Uint8Array(floatArray.buffer);
		floatArray[0] = p1;
		const sign = byteArray[7] >> 7;
		const exponent = ((byteArray[7] & 0x7f) << 4 | byteArray[6] >> 4) - 0x3ff;
		byteArray[7] = 0x3f;
		byteArray[6] |= 0xf0;
		return [sign, exponent, floatArray[0]];
		>
	}

	[signedPower, ^*] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			if (p1 < 0) {
				return 0.0 - Math.pow(0.0 - p1, p2);
			} {
				return Math.pow(p1, p2);
			}
		}
		>
		operand.adaptToNumberAndApply(self, signedPower/2)
	}

	[squareRoot, sqrt] { :self |
		self.isNegative.if {
			Complex(self, 0.0).sqrt
		} {
			self.uncheckedSquareRoot
		}
	}

	storeString { :self |
		self.printString
	}

	[subtract, -] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 - p2;
		}
		>
		operand.adaptToNumberAndApply(self, subtract/2)
	}

	surd { :x :n |
		(x < 0).if {
			0 - surd(0 - x, n)
		} {
			x ^ Float(1 / n)
		}
	}

	[times, *] { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsFloat(p2)) {
			return p1 * p2;
		}
		>
		operand.adaptToNumberAndApply(self, times/2)
	}

	truncateFloat { :self |
		<primitive:	/* (Float) -> Integer|Float */
		const p1 = _self;
		return Math.trunc(p1);
		>
	}

	uncheckedBitAnd { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return p1 & p2;
		}
		>
		self.error('Float>>bitAnd: not bitwise', [operand])
	}

	uncheckedBitOr { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return p1 | p2;
		}
		>
		self.error('Float>>bitOr: not bitwise', [operand])
	}

	uncheckedBitShiftLeft { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return p1 << p2;
		}
		>
		self.error('Float>>bitShiftLeft: not bitwise', [operand])
	}

	uncheckedBitShiftRight { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return p1 >> p2;
		}
		>
		self.error('Float>>bitShiftRight: not bitwise', [operand])
	}

	uncheckedBitShiftRightUnsigned { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return p1 >>> p2;
		}
		>
		self.error('Float>>bitShiftRightUnsigned: not bitwise', [operand])
	}

	uncheckedBitXor { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsBitwiseFloat(p1) && sl.isJsBitwiseFloat(p2)) {
			return p1 ^ p2;
		}
		>
		self.error('Float>>bitXor: not bitwise', [operand])
	}

	uncheckedCountLeadingZeroes { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		if (sl.isJsBitwiseFloat(p1)) {
			return Math.clz32(p1);
		}
		>
		self.error('Float>>uncheckedCountLeadingZeroes')
	}

	uncheckedCountTrailingZeroes { :self |
		<primitive:	/* (Float) -> Float */
		let p1 = _self;
		p1 >>>= 0.0;
		if (p1 === 0.0) {
			return 32.0;
		}
		p1 &= -p1;
		return 31.0 - Math.clz32(p1);
		>
	}

	uncheckedDivide { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		return p1 / p2;
		>
	}

	uncheckedFloatString { :self :operand |
		<primitive:	/* (Float, Integer) -> String */
		const p1 = _self;
		const p2 = _operand;
		if (Object.is(p1, -0.0)) {
			return "-0"
		};
		if (Number.isFinite(p1)) {
			return p1.toString(Number(p2)).toUpperCase();
		};
		return p1.toString();
		>
	}

	uncheckedIeeeRemainder { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const dividend = _self;
		const divisor = _operand;
		if (Object.is(divisor, 0.0)
			|| !Number.isFinite(dividend)
			|| Number.isNaN(dividend)
			|| Number.isNaN(divisor)
		) {
			return NaN;
		}
		if (!Number.isFinite(divisor)
			|| Object.is(dividend, 0.0)
		) {
			return dividend;
		}
		const exactQuotient = dividend / divisor;
		let roundedQuotient = Math.round(exactQuotient);
		if (Math.abs(exactQuotient - roundedQuotient) === 0.5) {
			if (roundedQuotient % 2.0 !== 0.0) {
				roundedQuotient = roundedQuotient + (exactQuotient > roundedQuotient ? 1.0 : -1.0);
			}
		}
		const remainder = dividend - (divisor * roundedQuotient);
		return remainder;
		>
	}

	uncheckedPower { :self :operand |
		<primitive:	/* (Float, Float) -> Float */
		const p1 = _self;
		const p2 = _operand;
		return Math.pow(p1, p2);
		>
	}

	uncheckedSquareRoot { :self |
		<primitive:	/* (Float) -> Float */
		const p1 = _self;
		return Math.sqrt(p1);
		>
	}

	unsigned32BitWordList { :self |
		<primitive:	/* (Float) -> Float[] */
		const p1 = _self;
		const f64 = new Float64Array(1);
		const u32 = new Uint32Array(f64.buffer);
		f64[0] = p1;
		return [u32[0], u32[1]];
		>
	}

	xorShift32 { :n :shape |
		let k = shape.product;
		[13L, 17L, 5L].xorShift32.nestList(n, k).reshape(shape)
	}

	zero { :unused |
		0.0
	}

}

+@Collection {

	isNaN { :self |
		self.collect(isNaN/1)
	}

}

+String {

	isRadixIntegerString { :self :radix |
		self.isEmpty.if {
			false
		} {
			radix.caseOf(
				[
					2L -> {
						self.matchesRegularExpression('^[0-1+-]+$')
					},
					4L -> {
						self.matchesRegularExpression('^[0-3+-]+$')
					},
					8L -> {
						self.matchesRegularExpression('^[0-7+-]+$')
					},
					10L -> {
						self.matchesRegularExpression('^[0-9+-]+$')
					},
					16L -> {
						self.matchesRegularExpression('^[0-9A-Fa-f+-]+$')
					}
				]
			) {
				let c = self.characters;
				(
					c[1] = '-' | {
						c[1] = '+'
					}
				).ifTrue {
					c.removeAt!(1)
				};
				c.collect(digitValue/1).allTrue { :each |
					each >= 0L & {
						each < radix
					}
				}
			}
		}
	}

	parseDecimalNumeral { :self :elseClause/0 |
		self.isDecimalNumeralString.if {
			self.uncheckedParseFloat
		} {
			elseClause()
		}
	}

	parseDecimalNumeral { :self |
		self.parseDecimalNumeral {
			self.error('parseDecimalNumeral: invalid input')
		}
	}

	parseFloat { :self :elseClause/0 |
		self.isFloatString.if {
			self.uncheckedParseFloat
		} {
			elseClause()
		}
	}

	parseFloat { :self |
		self.parseFloat {
			self.error('parseFloat: invalid input')
		}
	}

	parseScientificNotation { :self :elseClause/0 |
		self.isScientificNotationString.if {
			self.uncheckedParseFloat
		} {
			elseClause()
		}
	}

	parseScientificNotation { :self |
		self.parseScientificNotation {
			self.error('parseScientificNotation: invalid input')
		}
	}

	parseSexagesimal { :self |
		let [a, b] = self.splitOn(';');
		let [p, q] = [a, b].collect { :each |
			each.splitOn(',').collect(parseDecimalInteger/1)
		};
		let [m, n] = [p, q].collect(size/1);
		(p * (60L ^ (m - 1L).toBy(0L, -1L))).sum + (q / (60L ^ 1L.to(n))).sum
	}

	parseSmallInteger { :self :radix :elseClause/0 |
		radix.isIntegerValuedNumber.if {
			(
				radix.isBetween(1L, 36L) & {
					self.isRadixIntegerString(radix)
				}
			).if {
				let answer = self.uncheckedParseSmallInteger(radix);
				answer.isSmallInteger.if {
					answer
				} {
					elseClause()
				}
			} {
				elseClause()
			}
		} {
			elseClause()
		}
	}

	parseSmallInteger { :self :radix |
		self.parseSmallInteger(radix) {
			self.error('parseSmallInteger: invalid input', [radix])
		}
	}

	uncheckedParseFloat { :self |
		<primitive:	/* (String) -> Float */
		const p1 = _self;
		return Number.parseFloat(p1);
		>
	}

	uncheckedParseSmallInteger { :self :operand |
		<primitive:	/* (String, Integer) -> Float */
		const p1 = _self;
		const p2 = _operand;
		return Number.parseInt(p1, Number(p2));
		>
	}

}

+List {

	fromSignExponentMantissa { :self |
		let [s, e, m] = self;
		(-1L ^ s) * Float(2L ^ e) * m
	}

}
