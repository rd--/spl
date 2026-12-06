/* Requires: List Float String */

Integer! : [Object, Copy, Store, Equal, Compare, Binary, Number, ImplicitFloat] {

	[Float, F, integerToFloat] { :self |
		<primitive:
		return Number(_self);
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

	adaptToNumberAndApply { :self :aNumber :aFunction/2 |
		/* Model: SmallInteger | Integer */
		aFunction(aNumber, Float(self))
	}

	bitAnd { :self :operand |
		<primitive:
		if(sl.isInteger(_operand)) {
			return _self & _operand;
		} else if(sl.isFloat(_operand)) {
			return _self & BigInt(_operand);
		}
		>
		self.error('bitAnd: operand not a Integer or Float', [operand])
	}

	bitNot { :self |
		<primitive:
		return ~_self;
		>
	}

	bitOr { :self :operand |
		<primitive:
		if(sl.isInteger(_operand)) {
			return _self | _operand;
		} else if(sl.isFloat(_operand)) {
			return _self | BigInt(_operand);
		}
		>
		self.error('bitOr: operand not a Integer or Float', [operand])
	}

	[bitShiftLeft, <<] { :self :operand |
		/* Model: SmallInteger | Integer */
		<primitive:
		if(sl.isInteger(_operand) || sl.isSmallInteger(_operand)) {
			return _self << BigInt(_operand);
		}
		>
		operand.adaptToIntegerAndApply(self, bitShiftLeft/2)
	}

	[bitShiftRight, >>] { :self :operand |
		/* Model: SmallInteger | Integer */
		<primitive:
		if(sl.isInteger(_operand) || sl.isSmallInteger(_operand)) {
			return _self >> BigInt(_operand);
		}
		>
		operand.adaptToIntegerAndApply(self, bitShiftRight/2)
	}

	bitXor { :self :operand |
		<primitive:
		if(sl.isInteger(_operand)) {
			return _self ^ _operand;
		} else if(sl.isFloat(_operand)) {
			return _self ^ BigInt(_operand);
		}
		>
		self.error('bitXor: operand not a Integer or Float', [operand])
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

	demoteInteger { :self |
		self.isSmallIntegerValuedNumber.if {
			Float(self)
		} {
			self
		}
	}

	denominator { :self |
		1L
	}

	[divide, /] { :self :operand |
		/* Model: SmallInteger | Integer */
		operand.isInteger.if {
			Fraction(
				self,
				operand
			)
		} {
			operand.adaptToIntegerAndApply(self, divide/2)
		}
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
			Float(lastDigit).highBitOfByte + (8L * (realLength - 1L))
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
		/* https://github.com/Aisse-258/bigint-isqrt */
		if (_self < 2n) {
			return _self;
		}
		if (_self < 16n) {
			return BigInt(Math.sqrt(Number(_self)) | 0);
		}
		let x0, x1;
		if (_self < 4503599627370496n) {
			x1 = BigInt(Math.sqrt(Number(_self)) | 0) - 3n;
		} else {
			const vlen = _self.toString().length;
			if (!(vlen & 1)) {
				x1 = 10n ** (BigInt(vlen / 2));
			} else {
				x1 = 4n * 10n ** (BigInt((vlen / 2) | 0));
			}
		}
		do {
			x0 = x1;
			x1 = ((_self / x0) + x0) >> 1n;
		} while ((x0 !== x1 && x0 !== (x1 - 1n)));
		return x0;
		>
	}

	integerString { :self :radix |
		radix.isIntegerValuedNumber.if {
			self.uncheckedIntegerString(radix)
		} {
			radix.adaptToIntegerAndApply(self, integerString/2)
		}
	}

	integerString { :self |
		self.integerString(10L)
	}

	isByte { :self |
		self.isBetween(0L, 255L)
	}

	[isEqual, =] { :self :operand |
		<primitive:
		if (sl.isInteger(_operand) || sl.isSmallInteger(_operand)) {
			return _self === BigInt(_operand);
		};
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
		/* Model: SmallInteger | Integer */
		true
	}

	[isInteger, isIntegerValuedNumber] { :unused |
		true
	}

	[isLess, <] { :self :anObject |
		<primitive:
		if (sl.isInteger(_anObject) || sl.isSmallInteger(_anObject)) {
			return _self < BigInt(_anObject);
		}
		>
		anObject.adaptToIntegerAndApply(self, isLess/2)
	}

	[isLessOrEqual, <=] { :self :operand |
		<primitive:
		if(sl.isInteger(_operand)) {
			return _self <= _operand;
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

	[isSimilar, ~] { :self :anObject |
		Float(self) ~ anObject
	}

	isSmallIntegerValuedNumber { :self |
		self.abs <= (2L ^ 53L - 1L)
	}

	isSquare { :n |
		let m = n.integerSquareRoot;
		(m * m) = n
	}

	isTerminatingDecimal { :unused |
		true
	}

	isVeryClose { :self :aNumber |
		self = aNumber
	}

	[mod, %] { :self :anObject |
		<primitive:
		/* Model: SmallInteger | Integer */
		if (sl.isInteger(_anObject)) {
			const i = BigInt(_anObject);
			return ((_self % i) + i) % i;
		}
		>
		anObject.adaptToIntegerAndApply(self, mod/2)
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

	[plus, +] { :self :anObject |
		<primitive:
		/* Model: SmallInteger | Integer */
		if (sl.isInteger(_anObject)) {
			return _self + BigInt(_anObject);
		}
		>
		anObject.adaptToIntegerAndApply(self, plus/2)
	}

	[power, ^] { :self :anObject |
		anObject.isInteger.if {
			self.raisedToInteger(anObject)
		} {
			anObject.adaptToIntegerAndApply(self, power/2)
		}
	}

	printString { :self |
		self.storeString
	}

	promoteBinary { :self |
		self
	}

	[quotient, truncateQuotient, //] { :self :operand |
		<primitive:
		/* Model: SmallInteger | Integer */
		if (sl.isInteger(_operand)) {
			return _self / BigInt(_operand);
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
		self.uncheckedRaisedToPositiveInteger(
			Integer(operand)
		)
	}

	[remainder, \\] { :self :operand |
		<primitive:
		/* Model: SmallInteger | Integer */
		if (sl.isInteger(_operand)) {
			return _self % BigInt(_operand);
		}
		>
		operand.adaptToIntegerAndApply(self, remainder/2)
	}

	shallowCopy { :self |
		self
	}

	signedInteger { :self :bitCount |
		<primitive:
		return BigInt.asIntN(
			sl.toFloat(_bitCount),
			_self
		);
		>
	}

	storeString { :self |
		self.storeStringLiteral
	}

	storeStringLiteral { :self |
		self.integerString(10) ++ 'L'
	}

	[subtract, -] { :self :anObject |
		<primitive:
		/* Model: SmallInteger | Integer */
		if (sl.isInteger(_anObject)) {
			return _self - BigInt(_anObject);
		}
		>
		anObject.adaptToIntegerAndApply(self, subtract/2)
	}

	[times, *] { :self :anObject |
		<primitive:
		/* Model: SmallInteger | Integer */
		if (sl.isInteger(_anObject)) {
			return _self * BigInt(_anObject);
		}
		>
		anObject.adaptToIntegerAndApply(self, times/2)
	}

	[truncate, integerPart] { :self |
		self
	}

	uncheckedGcd { :self :anInteger |
		<primitive:
		let a = _self;
		let b = _anInteger;
		while (b !== 0n) {
			const r = a % b;
			a = b;
			b = r;
		}
		return a;
		>
	}

	uncheckedIntegerString { :self :radix |
		<primitive:
		return _self.toString(
			sl.toFloat(_radix)
		).toUpperCase();
		>
	}

	uncheckedRaisedToInteger { :self :anInteger |
		<primitive:
		return _self ** BigInt(_anInteger);
		>
	}

	uncheckedRaisedToPositiveInteger { :self :operand |
		<primitive:
		if (sl.isInteger(_operand) || sl.isSmallInteger(_operand)) {
			return _self ** BigInt(_operand);
		}
		>
		self.error('uncheckedRaisedToPositiveInteger: not integer', [operand])
	}

	uncheckedRemainder { :self :anInteger |
		<primitive:
		return _self % BigInt(_anInteger);
		>
	}

	unsignedInteger { :self :bitCount |
		<primitive:
		return BigInt.asUintN(sl.toFloat(_bitCount), _self);
		>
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
				self.error('Integer: not SmallInteger')
			}
		} {
			self
		}
	}

	uncheckedFloatToInteger { :self |
		<primitive:
		return BigInt(_self);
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
			let answer = self.parseSmallInteger(radix, { nil });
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
		<primitive:
		return BigInt(_self);
		>
	}

}

+List {

	[Integer, L] { :self |
		self.collect(Integer/1)
	}

}
