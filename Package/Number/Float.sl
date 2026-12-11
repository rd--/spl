/* Requires: RegularExpression String */

Float! : [Object, Copy, Store, Json, Equal, Compare, Number, Binary, ImplicitInteger/*, SmallInteger*/] {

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
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.abs(a));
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

	[assertIsInteger, assertIsSmallInteger] { :self :message |
		self.assert(message) {
			self.isSmallInteger
		}
	}

	bitAnd { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>bitAnd: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat(a & b);
		}
		>
		operand.adaptToNumberAndApply(self, bitAnd/2)
	}

	bitNot { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		if(sl.isJsBitwiseFloat(a)) {
			return sl.slFloat(~a);
		}
		>
		self.error('bitNot: not bitwise')
	}

	bitOr { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>bitOr: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat(a | b);
		}
		>
		operand.adaptToNumberAndApply(self, bitOr/2)
	}

	[bitShiftLeft, <<] { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>bitShiftLeft: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat(a << b);
		}
		>
		operand.adaptToNumberAndApply(self, bitShiftLeft/2)
	}

	[bitShiftRight, >>] { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>bitShiftRight: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat(a >> b);
		}
		>
		operand.adaptToNumberAndApply(self, bitShiftLeft/2)
	}

	[bitShiftRightUnsigned, >>>] { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>bitShiftRightUnsigned: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat(a >>> b);
		}
		>
		operand.adaptToNumberAndApply(self, bitShiftRightUnsigned/2)
	}

	bitTest { :self :anInteger |
		self.bitAnd(1.0 << (anInteger - 1.0)) != 0.0
	}

	bitXor { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>bitXor: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat(a ^ b);
		}
		>
		operand.adaptToNumberAndApply(self, bitXor/2)
	}

	ceiling { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return Number.isFinite(a) ? sl.slInteger(Math.ceil(a)) : sl.slFloat(a);
		>
	}

	ceilingFloat { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.ceil(a));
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
			self.error('countTrailingZeroes')
		}
	}

	cubeRoot { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.cbrt(a));
		>
	}

	decimalStringToPrecision { :self :operand |
		<primitive:
		if(sl.isInteger(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slString(a.toPrecision(Number(b)));
		}
		>
		self.error('decimalStringToPrecision: not integer precision', [operand])
	}

	decimalStringToScale { :self :operand |
		<primitive:
		if(sl.isInteger(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slString(a.toFixed(Number(b)));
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
			).round; /* truncate? */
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
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(a / b);
		}
		>
		operand.adaptToNumberAndApply(self, divide/2)
	}

	divideFraction { :self :operand |
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			if(b === 0.0) {
				return sl.slFloat(Infinity);
			}
			if(Number.isSafeInteger(a) && Number.isSafeInteger(b)) {
				return _Fraction_2(
					sl.slInteger(a),
					sl.slInteger(b)
				);
			}
			return sl.slFloat(a / b);
		}
		>
		operand.adaptToNumberAndApply(self, divideFraction/2)
	}

	[encodeJson, floatToJson] { :self |
		self.uncheckedEncodeJson
	}

	exp { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.exp(a))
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
		<primitive:
		const a = sl.primitiveValue(_self);
		return Number.isFinite(a) ? sl.slInteger(Math.floor(a)) : _self;
		>
	}

	floorFloat { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.floor(a));
		>
	}

	floorQuotient { :a :b |
		(a / b).floor
	}

	[fractionExponent, frexp] { :self |
		/* https://blog.codefrau.net/2014/08/deconstructing-floats-frexp-and-ldexp.html */
		<primitive:
		const value = sl.primitiveValue(_self);
		if (value === 0.0) {
			return sl.slFloatList([value, 0.0]);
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
		return sl.slFloatList([mantissa, exponent]);
		>
	}

	fractionalPart { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(a % 1.0);
		>
	}

	hypotenuse { :self :operand |
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(Math.hypot(a, b));
		}
		>
		operand.adaptToNumberAndApply(self, hypotenuse/2)
	}

	i32BitRotateLeft { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>i32BitRotateLeft: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat((a << b) | (a >>> (32.0 - b)));
		}
		>
		self.error('Float>>i32BitRotateLeft', [operand])
	}

	i32BitRotateRight { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(!sl.isJsBitwiseFloat(a)) {
			throw new Error('Float>>i32BitRotateLeft: not bitwise')
		};
		if(sl.isJsBitwiseFloat(b)) {
			return sl.slFloat((a >> b) | (a << (32.0 - b)));
		}
		>
		self.error('Float>>i32BitRotateRight', [operand])
	}

	i32Plus { :a :b |
		(a + b).wrapExclusive(-2147483648.0, 2147483647.0 + 1.0)
	}

	i32Times { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		return sl.slFloat(Math.imul(a, b));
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
		<primitive:
		const a = sl.primitiveValue(_self);
		return Number.isFinite(a) ? sl.slInteger(Math.trunc(a)) : _self;
		>
	}

	[integerSquareRoot, isqrt] { :self |
		self.sqrt.floor
	}

	isBitwise { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(sl.isJsBitwiseFloat(a));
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
		<primitive:
		if (sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slBoolean(a === b);
		};
		>
		operand.isNumber & {
			operand.adaptToNumberAndApply(self, isEqual/2)
		}
	}

	isEven { :self |
		<primitive:
		if(Number.isInteger(_self)) {
			const a = sl.primitiveValue(_self);
			if(!Number.isSafeInteger(a)) {
				throw new Error('isEven: unsafe');
			};
			return sl.slBoolean((a % 2.0) === 0.0);
		};
		return false;
		>
	}

	[isFinite, isRealValuedNumber] { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(Number.isFinite(a));
		>
	}

	isIeeeInteger { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(Number.isInteger(a));
		>
	}

	isImmediate { :unused |
		true
	}

	isIntegerValuedNumber { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(Number.isSafeInteger(a));
		>
	}

	[isLess, <] { :self :operand |
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slBoolean(a < b);
		}
		>
		operand.adaptToNumberAndApply(self, isLess/2)
	}

	[isLessOrEqual, <=] { :self :operand |
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slBoolean(a <= b);
		}
		>
		operand.adaptToNumberAndApply(self, isLessOrEqual/2)
	}

	isLiteral { :self |
		true
	}

	isNaN { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(Number.isNaN(a));
		>
	}

	isNearInteger { :self :epsilon |
		(self - self.round).abs < epsilon
	}

	isNegativeZero { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(Object.is(a, -0.0));
		>
	}

	isOdd { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		if(Number.isInteger(a)) {
			if(!Number.isSafeInteger(a)) {
				throw new Error('isOdd: unsafe');
			};
			return sl.slBoolean(Math.abs(a % 2.0) === 1.0);
		};
		return false;
		>
	}

	isRational { :self |
		self.isIntegerValuedNumber
	}

	[isSmallInteger, isSmallIntegerValuedNumber, isExact] { :self |
		/* self.abs <= 9_007_199_254_740_991 */
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(Number.isSafeInteger(a));
		>
	}

	[loadExponent, ldexp] { :self :operand |
		/* https://blog.codefrau.net/2014/08/deconstructing-floats-frexp-and-ldexp.html */
		<primitive:
		let mantissa = sl.primitiveValue(_self);
		let exponent = Number(sl.primitiveValue(_operand));
		let steps = Math.min(3.0, Math.ceil(Math.abs(exponent) / 1023.0));
		let result = mantissa;
		for (let i = 0; i < steps; i++) {
			result *= Math.pow(2.0, Math.floor((exponent + i) / steps));
		}
		return sl.slFloat(result);
		>
	}

	log { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		if(a >= 0.0) {
			return sl.slFloat(Math.log(a));
		}
		>
		Complex(self, 0.0).log
	}

	log { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		return sl.slFloat(Math.log(a) / Math.log(Number(b)));
		>
	}

	log10 { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.log10(a));
		>
	}

	log2 { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.log2(a));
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
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(Math.max(a, b));
		}
		>
		maximum(operand, self)
	}

	[minimum, min] { :self :operand |
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(Math.min(a, b));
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

	[mod, %] { :self :operand |
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(((a % b) + b) % b);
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
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(a + b);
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
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.toLocaleString('en-US'));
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
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(Math.pow(a, b));
		}
		>
		'Float>>raisedToFloat: not Float'.error
	}

	raisedToPositiveInteger { :self :operand |
		self.uncheckedPower(
			SmallInteger(operand)
		)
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
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(a % b);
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
		<primitive:
		const a = sl.primitiveValue(_self);
		return Number.isFinite(a) ? sl.slInteger(Math.round(a)) : _self;
		>
	}

	roundFloat { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.round(a));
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
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.sign(a));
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
		<primitive:
		const a = sl.primitiveValue(_self);
		const float = new Float64Array(1);
		const bytes = new Uint8Array(float.buffer);
		float[0] = a;
		const sign = bytes[7] >> 7;
		const exponent = ((bytes[7] & 0x7f) << 4 | bytes[6] >> 4) - 0x3ff;
		bytes[7] = 0x3f;
		bytes[6] |= 0xf0;
		return sl.slFloatList(
			[sign, exponent, float[0]]
		);
		>
	}

	[signedPower, ^*] { :self :operand |
		<primitive:
		if (sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			if(a < 0) {
				return sl.slFloat(0.0 - Math.pow(0.0 - a, b));
			} {
				return sl.slFloat(Math.pow(a, b));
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
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(a - b);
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
		<primitive:
		if(sl.isFloat(_operand)) {
			const a = sl.primitiveValue(_self);
			const b = sl.primitiveValue(_operand);
			return sl.slFloat(a * b);
		}
		>
		operand.adaptToNumberAndApply(self, times/2)
	}

	truncateFloat { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.trunc(a));
		>
	}

	uncheckedCountLeadingZeroes { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		if(sl.isJsBitwiseFloat(a)) {
			return sl.slFloat(Math.clz32(a));
		}
		>
		self.error('Float>>uncheckedCountLeadingZeroes')
	}

	uncheckedCountTrailingZeroes { :self |
		<primitive:
		let a = sl.primitiveValue(_self);
		a >>>= 0.0;
		if (a === 0.0) {
			return 32.0;
		}
		a &= -a;
		return sl.slFloat(31.0 - Math.clz32(a));
		>
	}

	uncheckedDivide { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		return sl.slFloat(a / b);
		>
	}

	uncheckedFloatString { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(Object.is(a, -0.0)) {
			return sl.slString("-0")
		};
		if(Number.isFinite(a)) {
			return sl.slString(a.toString(Number(b)).toUpperCase());
		};
		return sl.slString(a.toString());
		>
	}

	uncheckedIeeeRemainder { :self :operand |
		<primitive:
		const dividend = sl.primitiveValue(_self);
		const divisor = sl.primitiveValue(_operand);
		if (Object.is(divisor, 0.0)
			|| !Number.isFinite(dividend)
			|| Number.isNaN(dividend)
			|| Number.isNaN(divisor)
		) {
			return sl.slFloat(NaN);
		}
		if (!Number.isFinite(divisor)
			|| Object.is(dividend, 0.0)
		) {
			return sl.slFloat(dividend);
		}
		const exactQuotient = dividend / divisor;
		let roundedQuotient = Math.round(exactQuotient);
		if (Math.abs(exactQuotient - roundedQuotient) === 0.5) {
			if (roundedQuotient % 2.0 !== 0.0) {
				roundedQuotient = roundedQuotient + (exactQuotient > roundedQuotient ? 1.0 : -1.0);
			}
		}
		const remainder = dividend - (divisor * roundedQuotient);
		return sl.slFloat(remainder);
		>
	}

	uncheckedPower { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		return sl.slFloat(Math.pow(a, b));
		>
	}

	uncheckedSquareRoot { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.sqrt(a));
		>
	}

	unsigned32BitWordList { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const f64 = new Float64Array(1);
		const u32 = new Uint32Array(f64.buffer);
		f64[0] = a;
		return sl.slFloatList([u32[0], u32[1]]);
		>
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
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Number.parseFloat(a));
		>
	}

	uncheckedParseSmallInteger { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		return sl.slFloat(Number.parseInt(a, Number(b)));
		>
	}

}

+List {

	fromSignExponentMantissa { :self |
		let [s, e, m] = self;
		(-1L ^ s) * Float(2L ^ e) * m
	}

}

+Void {

	eulersNumber {
		1.0.exp
	}

}
