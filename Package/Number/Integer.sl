/* Requires: List Float String */

Integer! : [Object, Copy, Store, Json, Equal, Compare, Binary, Number, ImplicitFloat] {

	[Float, F, integerToFloat] { :self |
		<primitive:	/* (Integer) -> Float */
		const p1 = _self;
		return Number(p1);
		>
	}

	[Integer, L] { :self |
		self
	}

	[SmallInteger, integerToSmallInteger]  { :self |
		self.isSmallIntegerValuedNumber.if {
			Float(self)
		} {
			self.error('Integer>>SmallInteger: not small integer')
		}
	}

	[absoluteValue, abs] { :self |
		<primitive:	/* (Integer) -> Integer */
		const p1 = _self;
		return p1 < 0n ? -p1 : p1;
		>
	}

	adaptToNumberAndApply { :self :aNumber :aFunction/2 |
		aFunction(aNumber, Float(self))
	}

	bitAnd { :self :operand |
		operand.isInteger.if {
			uncheckedBitAnd(self, operand)
		} {
			operand.adaptToIntegerAndApply(self, bitAnd/2)
		}
	}

	bitNot { :self |
		<primitive:	/* (Integer) -> Integer */
		const p1 = _self;
		return ~p1;
		>
	}

	bitOr { :self :operand |
		operand.isInteger.if {
			uncheckedBitOr(self, operand)
		} {
			operand.adaptToIntegerAndApply(self, bitOr/2)
		}
	}

	[bitShiftLeft, <<] { :self :operand |
		operand.isInteger.if {
			uncheckedBitShiftLeft(self, operand)
		} {
			operand.adaptToNumberAndApply(self, bitShiftLeft/2)
		}
	}

	[bitShiftRight, >>] { :self :operand |
		operand.isInteger.if {
			uncheckedBitShiftRight(self, operand)
		} {
			operand.adaptToNumberAndApply(self, bitShiftRight/2)
		}
	}

	bitXor { :self :operand |
		operand.isInteger.if {
			uncheckedBitXor(self, operand)
		} {
			operand.adaptToNumberAndApply(self, bitXor/2)
		}
	}

	ceiling { :self |
		self
	}

	ceilingQuotient { :a :b |
		(b < 0L).ifTrue {
			a := -a;
			b := -b
		};
		let q = a // b;
		let r = a \\ b;
		(r > 0L).if {
			q + 1L
		} {
			q
		}
	}

	concisePrintString { :self |
		self.integerString(10)
	}

	countLeadingZeroes { :self :base :wordSize |
		self.integerDigits(base, wordSize).takeWhile(isZero/1).size
	}

	decimalPeriod { :unused |
		0L
	}

	denominator { :self |
		1L
	}

	[divide, /] { :self :operand |
		operand.isInteger.if {
			Fraction(
				self,
				operand
			)
		} {
			operand.adaptToIntegerAndApply(self, divide/2)
		}
	}

	encodeInt16 { :self :littleEndian |
		<primitive:	/* (Integer, Boolean) -> ByteArray */
		const p1 = _self;
		const p2 = _littleEndian;
		return sc.encodeInt16(Number(p1), p2);
		>
	}

	encodeInt32 { :self :littleEndian |
		<primitive:	/* (Integer, Boolean) -> ByteArray */
		const p1 = _self;
		const p2 = _littleEndian;
		return sc.encodeInt32(Number(p1), p2);
		>
	}

	encodeInt8 { :self |
		<primitive:	/* (Integer) -> ByteArray */
		const p1 = _self;
		return sc.encodeInt8(Number(p1));
		>
	}

	[encodeJson, integerToJson] { :self |
		self.uncheckedEncodeJson
	}

	floor { :self |
		self
	}

	floorLog { :self :radix |
		(self <= 0L).if {
			self.error('Integer>>floorLog: is only defined for x > 0', [radix])
		} {
			self.numberOfDigitsInBase(radix) - 1L
		}
	}

	floorQuotient { :a :b |
		let q = a // b;
		let r = a \\ b;
		(
			r != 0L & {
				((r < 0L) != (b < 0L))
			}
		).if  {
			q - 1L
		} {
			q
		}
	}

	harmoniousNumber { :d :n |
		let x = 2.0;
		n.timesRepeat {
			x := (1.0 + x) ^ (1.0 / (d + 1.0))
		};
		x
	}

	harmoniousNumber { :d |
		d.harmoniousNumber(25L)
	}

	highBitOfInteger { :self |
		withReturn { :return/1 |
			let realLength = self.digitLength;
			let lastDigit = self.digitAt(realLength);
			{
				lastDigit = 0L
			}.whileTrue {
				realLength := realLength - 1L;
				(realLength = 0L).ifTrue {
					0L.return
				}
			};
			lastDigit.highBitOfByte + (8L * (realLength - 1L))
		}
	}

	integerChop { :self :unused |
		self
	}

	integerChop { :self |
		self
	}

	integerDigits { :self :base :numberOfDigits |
		self.integerDigitsDirectForm(base, numberOfDigits)
	}

	integerDigits { :self :radix |
		radix.isIntegerValuedNumber.if {
			radix.isBetween(2L, 36L).if {
				self.abs.integerString(radix).characters.digitValue
			} {
				radix.caseOf(
					[
						-2L -> { self.negabinaryExpansion },
						1L -> { self.unaryExpansion }
					]
				) {
					integerDigitsDirectForm(self, radix)
				}
			}
		} {
			radix.adaptToIntegerAndApply(self, integerDigits/2)
		}
	}

	integerDigits { :self |
		self.integerDigits(10L)
	}

	integerDigitsDirectForm { :self :base |
		let answer = [];
		self.integerDigitsDirectFormReverseDo(base) { :each |
			answer.addFirst!(each)
		};
		answer
	}

	integerDigitsDirectForm { :self :base :numDigits |
		let answer = [];
		self.integerDigitsDirectFormReverseDo(base, numDigits) { :each |
			answer.addFirst!(each)
		};
		answer
	}

	integerDigitsDirectFormReverseDo { :self :base :aFunction/1 |
		let x = self.abs;
		{
			x > 0L
		}.whileTrue {
			aFunction(x % base);
			x := x // base
		}
	}

	integerDigitsDirectFormReverseDo { :self :base :numberOfDigits :aFunction/1 |
		let x = self.abs;
		numberOfDigits.timesRepeat {
			aFunction(x % base);
			x := x // base
		}
	}

	integerLength { :self :radix |
		self.isZero.if {
			0L
		} {
			self.abs.integerString(radix).size
		}
	}

	integerLength { :self |
		self.integerLength(10L)
	}

	integerLengthDirectForm { :self :radix |
		self.isZero.if {
			0L
		} {
			let n = 1L;
			let m = self.abs;
			{
				m >= (radix ^ n)
			}.whileTrue {
				n := n + 1L
			};
			n
		}
	}

	[integerSquareRoot, isqrt] { :self |
		<primitive:
		const p1 = _self;
		/* https://github.com/Aisse-258/bigint-isqrt */
		if (p1 < 2n) {
			return p1;
		}
		if (p1 < 16n) {
			return BigInt(Math.sqrt(Number(p1)) | 0.0);
		}
		let x0, x1;
		if (p1 < 4503599627370496n) {
			x1 = BigInt(Math.sqrt(Number(p1)) | 0.0) - 3n;
		} else {
			const vlen = p1.toString().length;
			if (!(vlen & 1.0)) {
				x1 = 10n ** (BigInt(vlen / 2));
			} else {
				x1 = 4n * 10n ** (BigInt((vlen / 2) | 0));
			}
		}
		do {
			x0 = x1;
			x1 = ((p1 / x0) + x0) >> 1n;
		} while ((x0 !== x1 && x0 !== (x1 - 1n)));
		return x0;
		>
	}

	integerString { :self :operand |
		<primitive:	/* (Integer, Integer) -> String */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1.toString(Number(p2)).toUpperCase();
		}
		>
		operand.adaptToIntegerAndApply(self, integerString/2)
	}

	integerString { :self |
		self.integerString(10L)
	}

	isBitwise { :unused |
		true
	}

	isByte { :self |
		self.isBetween(0L, 255L)
	}

	isDyadicRational { :unused |
		true
	}


	[isEqual, =] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Boolean */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 === p2;
		}
		>
		operand.isNumber & {
			operand.adaptToIntegerAndApply(self, isEqual/2)
		}
	}

	isEven { :self |
		(self % 2L) = 0L
	}

	isExact { :unused |
		true
	}

	isFinite { :unused |
		true
	}

	isImmediate { :unused |
		true
	}

	[isInteger, isIntegerValuedNumber] { :unused |
		true
	}

	[isLess, <] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Boolean */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 < p2;
		}
		>
		operand.adaptToIntegerAndApply(self, isLess/2)
	}

	[isLessOrEqual, <=] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Boolean */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 <= p2;
		}
		>
		operand.adaptToIntegerAndApply(self, isLessOrEqual/2)
	}

	isLiteral { :unused |
		true
	}

	isNaN { :unused |
		false
	}

	isNearInteger { :unusedSelf :unusedEpsilon |
		true
	}

	isOdd { :self |
		(self % 2L) = 1L
	}

	isRational { :unused |
		true
	}

	isRealValuedNumber { :unused |
		true
	}

	isRepeatingDecimal { :unused |
		false
	}

	[isSimilar, ~] { :self :operand |
		Float(self) ~ operand
	}

	isSmallIntegerValuedNumber { :self |
		self.abs <= (2L ^ 53L - 1L)
	}

	isTerminatingDecimal { :unused |
		true
	}

	isVeryClose { :self :aNumber |
		self = aNumber
	}

	[modulo, mod, %] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return ((p1 % p2) + p2) % p2;
		}
		>
		operand.adaptToIntegerAndApply(self, mod/2)
	}

	[negate, -] { :self |
		self * -1L
	}

	numberOfDigitsInBase { :self :radix |
		self.integerDigits(radix).size
	}

	numerator { :self |
		self
	}

	one { :unused |
		1L
	}

	[plus, +] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 + p2;
		}
		>
		operand.adaptToIntegerAndApply(self, plus/2)
	}

	[power, ^] { :self :operand |
		operand.isInteger.if {
			self.raisedToInteger(operand)
		} {
			operand.adaptToIntegerAndApply(self, power/2)
		}
	}

	printString { :self |
		self.storeString
	}

	[quotient, truncateQuotient, //] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 / p2;
		};
		>
		operand.adaptToIntegerAndApply(self, quotient/2)
	}

	radixString { :self :radix |
		radixString(
			SmallInteger(self),
			SmallInteger(radix)
		)
	}

	raisedToInteger { :self :operand |
		operand.isNegative.if {
			1L / self.raisedToPositiveInteger(-operand)
		} {
			self.raisedToPositiveInteger(operand)
		}
	}

	raisedToPositiveInteger { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 ** p2;
		};
		>
		self.error('raisedToPositiveInteger: not integer', [operand])
	}

	[remainder, \\] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 % p2;
		}
		>
		operand.adaptToIntegerAndApply(self, remainder/2)
	}

	shallowCopy { :self |
		self
	}

	signedInteger { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return BigInt.asIntN(Number(p2), p1);
		}
		>
		operand.adaptToIntegerAndApply(self, signedInteger/1)
	}

	storeString { :self |
		self.storeStringLiteral
	}

	storeStringLiteral { :self |
		self.integerString(10) ++ 'L'
	}

	[subtract, -] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 - p2;
		}
		>
		operand.adaptToIntegerAndApply(self, subtract/2)
	}

	[times, *] { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return p1 * p2;
		}
		>
		operand.adaptToIntegerAndApply(self, times/2)
	}

	[truncate, integerPart] { :self |
		self
	}

	uncheckedBitAnd { :self :operand |
		<primitive:
		const p1 = _self;
		const p2 = _operand;
		return p1 & p2;
		>
	}

	uncheckedBitOr { :self :operand |
		<primitive:
		const p1 = _self;
		const p2 = _operand;
		return p1 | p2;
		>
	}

	uncheckedBitShiftLeft { :self :operand |
		<primitive:
		const p1 = _self;
		const p2 = _operand;
		return p1 << p2;
		>
	}

	uncheckedBitShiftRight { :self :operand |
		<primitive:
		const p1 = _self;
		const p2 = _operand;
		return p1 >> p2;
		>
	}

	uncheckedBitXor { :self :operand |
		<primitive:
		const p1 = _self;
		const p2 = _operand;
		return p1 ^ p2;
		>
	}

	unsignedInteger { :self :operand |
		<primitive:	/* (Integer, Integer) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		if (sl.isJsInteger(p2)) {
			return BigInt.asUintN(Number(p2), p1);
		}
		>
		operand.adaptToIntegerAndApply(self, unsignedInteger/1)
	}

	zero { :unused |
		0L
	}

}

+Float {

	[Integer, L, floatToInteger] { :self |
		self.isFinite.if {
			self.isSmallInteger.if {
				self.uncheckedFloatToInteger
			} {
				self.error('floatToInteger: not SmallInteger')
			}
		} {
			self
		}
	}

	uncheckedFloatToInteger { :self |
		<primitive:	/* (Float) -> Integer */
		const p1 = _self;
		return BigInt(p1);
		>
	}

}

+String {

	parseDecimalInteger { :self :elseClause/0 |
		self.isDecimalIntegerString.if {
			self.uncheckedParseDecimalInteger
		} {
			elseClause()
		}
	}

	parseDecimalInteger { :self |
		self.parseDecimalInteger {
			self.error('parseDecimalInteger: invalid input')
		}
	}

	parseInteger { :self :radix :elseClause/0 |
		(radix = 10L).if {
			self.parseDecimalInteger(elseClause/0)
		} {
			let answer = self.parseSmallInteger(radix) {
				nil
			};
			answer.ifNil {
				elseClause()
			} {
				Integer(answer)
			}
		}
	}

	parseInteger { :self :radix |
		self.parseInteger(radix) {
			self.error('parseInteger: invalid input', [radix])
		}
	}

	parseInteger { :self |
		self.parseInteger(10L)
	}

	parseIntegerLiteral { :self :elseClause/0 |
		let lastLetter = self.last;
		(
			lastLetter = 'L' | {
				lastLetter = 'l'
			}
		).if {
			self.allButLast.parseDecimalInteger(elseClause/0)
		} {
			elseClause()
		}
	}

	parseIntegerLiteral { :self |
		self.parseIntegerLiteral {
			self.error('parseIntegerLiteral: invalid input')
		}
	}

	uncheckedParseDecimalInteger { :self |
		<primitive:	/* (String) -> Integer */
		const p1 = _self;
		return BigInt(p1);
		>
	}

}

+List {

	[Integer, L] { :self |
		self.collect(Integer/1)
	}

}
