/* Requires: Compare List Number Object */

Complex : [Object, Copy, Store, Equal, Compare, Number] {

	| real imaginary | <Float>

	[Float, F, complexToFloat] { :self |
		self.isRealValuedNumber.if {
			Float(self.real)
		} {
			self.error('complexToFloat: not real value')
		}
	}

	[Integer, L, complexToInteger] { :self |
		self.isIntegerValuedNumber.if {
			Integer(self.real)
		} {
			self.error('complexToInteger: not real integer value')
		}
	}

	[Record, complexToRecord] { :self |
		(real: self.real, imaginary: self.imaginary)
	}

	[absoluteValue, abs] { :self |
		self.absoluteValueSquare.sqrt
	}

	[absoluteValueArgument, absArg] { :self |
		[self.absoluteValue, self.argument]
	}

	[absoluteValueSquare, absSquare] { :self |
		let x = self.real;
		let y = self.imaginary;
		(x * x) + (y * y)
	}

	[adaptToFractionAndApply, adaptToIntegerAndApply] { :self :operand :aFunction/2 |
		aFunction(
			Complex(Float(operand), 0.0),
			self
		)
	}

	adaptToNumberAndApply { :self :operand :aFunction/2 |
		operand.isNaN.if {
			NaN
		} {
			aFunction(
				Complex(Float(operand), 0.0),
				self
			)
		}
	}

	[argument, arg] { :self |
		self.isZero.if {
			/* self.error('Zero has no argument') */
			0.0
		} {
			self.real.arcTan(self.imaginary)
		}
	}

	assertIsComplex { :self |
		self
	}

	ceiling { :self |
		Complex(
			self.real.ceilingFloat,
			self.imaginary.ceilingFloat
		)
	}

	chop { :self :epsilon |
		let x = self.real;
		let y = self.imaginary;
		(y.abs < 1.0E-10).if {
			x.chop(epsilon)
		} {
			Complex(
				x.chop(epsilon),
				y
			)
		}
	}

	chop { :self |
		self.chop(1.0E-10)
	}

	[compare, lexicographicCompare] { :self :operand |
		compareOn(self, operand, realImaginary/1)
	}

	compareMagnitudes { :self :operand |
		compareOn(self, operand, abs/1)
	}

	compareOn { :self :operand :f/1 |
		operand.isComplex.if {
			compare(f(self), f(operand))
		} {
			self.error('compareOn: not Complex', [operand])
		}
	}

	[complexModulus, norm] { :self |
		self.abs
	}

	concisePrintString { :self |
		[
			{ self.isRealValuedNumber } -> { self.real.concisePrintString },
			{ self.isPurelyImaginary } -> { self.imaginary.concisePrintString ++ 'I' },
			{ true } -> {
				[
					self.real.concisePrintString,
					self.imaginary.concisePrintString
				].stringIntercalate('J')
			}
		].which
	}

	conjugate { :self |
		Complex(
			self.real,
			self.imaginary.negate
		)
	}

	decimalStringToScale { :self :k |
		[
			self.real.decimalStringToScale(k),
			self.imaginary.decimalStringToScale(k)
		].stringIntercalate('J')
	}

	[divide, /] { :self :anObject |
		anObject.isComplex.if {
			let a = self.real;
			let b = self.imaginary;
			let c = anObject.real;
			let d = anObject.imaginary;
			Complex(
				((a * c) + (b * d)) / ((c * c) + (d * d)),
				((b * c) - (a * d)) / ((c * c) + (d * d))
			)
		} {
			anObject.adaptToComplexAndApply(self, divide/2)
		}
	}

	exp { :self |
		self.real.exp * (self.imaginary.cos + self.imaginary.sin.I)
	}

	floor { :self |
		Complex(
			self.real.floorFloat,
			self.imaginary.floorFloat
		)
	}

	fractionalPart { :self |
		Complex(
			self.real.fractionalPart,
			self.imaginary.fractionalPart
		)
	}

	i { :self |
		Complex(
			self.imaginary.negate,
			self.real
		)
	}

	integerChop { :self :epsilon |
		let x = self.real.integerChop(epsilon);
		let y = self.imaginary.integerChop(epsilon);
		y.isZero.if {
			x
		} {
			Complex(x, y)
		}
	}

	integerChop { :self |
		self.integerChop(1.0E-10)
	}

	[integerPart, truncate] { :self |
		Complex(
			self.real.truncateFloat,
			self.imaginary.truncateFloat
		)
	}

	isCloseBy { :self :anObject :epsilon |
		anObject.isNumber.if {
			anObject.isComplex.if {
				self.real.isCloseBy(anObject.real, epsilon) & {
					self.imaginary.isCloseBy(anObject.imaginary, epsilon)
				}
			} {
				anObject.adaptToComplexAndApply(self) { :p :q |
					p.isCloseBy(q, epsilon)
				}
			}
		} {
			false
		}
	}

	isEqualBy { :self :anObject :aFunction/2 |
		anObject.isNumber.if {
			anObject.isComplex.if {
				aFunction(self.real, anObject.real) & {
					aFunction(self.imaginary, anObject.imaginary)
				}
			} {
				anObject.adaptToComplexAndApply(self, aFunction/2)
			}
		} {
			false
		}
	}

	isExact { :self |
		self.real.isExact & {
			self.imaginary.isExact
		}
	}

	isFinite { :self |
		self.arg.isFinite
	}

	isGaussianInteger { :self |
		self.real.isIntegerValuedNumber & {
			self.imaginary.isIntegerValuedNumber
		}
	}

	isGaussianUnit { :self |
		[
			1.0J0.0
			-1.0J0.0
			0.0J1.0
			0.0J-1.0
		].includes(self)
	}

	isIntegerValuedNumber { :self |
		self.isRealValuedNumber & {
			self.real.isSmallInteger
		}
	}

	isLiteral { :unused |
		true
	}

	isNaN { :unused |
		false
	}

	isNearInteger { :unusedSelf :unusedEpsilon |
		false
	}

	isNegative { :self |
		false
	}

	isPurelyImaginary { :self |
		self.real.isZero
	}

	isRational { :unused |
		false
	}

	isRealValuedNumber { :self |
		self.imaginary.isZero
	}

	isVeryClose { :self :anObject |
		self.isCloseBy(anObject, 0.000000000001)
	}

	log { :self |
		self.isZero.if {
			-Infinity
		} {
			/* self.abs.log + self.arg.I */
			let x = self.real;
			let y = self.imaginary;
			Complex(
				0.5 * ((x ^ 2.0) + (y ^ 2.0)).log,
				self.arg
			)
		}
	}

	log { :self :aNumber |
		self.log / aNumber.log
	}

	matrixForm { :self |
		let a = self.real;
		let b = self.imaginary;
		[a b.negate; b a]
	}

	[negate, -] { :self |
		Complex(
			self.real.negate,
			self.imaginary.negate
		)
	}

	normalize { :self |
		self.isZero.if {
			0.0J0.0
		} {
			self / self.abs
		}
	}

	one { :self |
		Complex(1.0, 0.0)
	}

	[plus, +] { :self :anObject |
		anObject.isComplex.if {
			let a = self.real;
			let b = self.imaginary;
			let c = anObject.real;
			let d = anObject.imaginary;
			Complex(
				a + c,
				b + d
			)
		} {
			anObject.adaptToComplexAndApply(self, plus/2)
		}
	}

	[power, ^] { :self :aNumber |
		[
			{ aNumber.isCollection } -> {
				aNumber.collect { :each |
					self ^ each
				}
			},
			{ aNumber.isComplex } -> {
				self.isZero.if {
					NaN
				} {
					(aNumber * self.log).exp
				}
			},
			{ aNumber.isIntegerValuedNumber } -> {
				self.raisedToInteger(Integer(aNumber))
			},
			{ true } -> {
				(aNumber * self.log).exp
			}
		].which
	}

	printString { :self |
		[
			self.real.printString,
			self.imaginary.printString
		].stringIntercalate('J')
	}

	[quotient, //] { :self :aNumber |
		self.shouldNotImplement('quotient')
	}

	[realImaginary, components] { :self |
		[self.real, self.imaginary]
	}

	reciprocal { :self |
		self.isZero.if {
			/* self.error('reciprocal: zero divide') */
			Infinity
		} {
			1.0J0.0 / self
		}
	}

	[remainder, \\] { :self :aNumber |
		self.shouldNotImplement('remainder')
	}

	[round, gaussianInteger] { :self |
		Complex(
			self.real.roundFloat,
			self.imaginary.roundFloat
		)
	}

	sign { :self |
		self / self.abs
	}

	square { :self |
		self * self
	}

	[squareRoot, sqrt] { :self |
		let x = self.real;
		let y = self.imaginary;
		y.isZero.if {
			x.isNonNegative.if {
				Complex(x.sqrt, 0.0)
			} {
				Complex(0.0, -x.sqrt)
			}
		} {
			let a = ((x * x) + (y * y)).sqrt;
			let u = (a + x).sqrt;
			let v = y.sign * (a - x).sqrt;
			0.5 * 2.sqrt * Complex(u, v)
		}
	}

	[subtract, -] { :self :anObject |
		anObject.isComplex.if {
			let a = self.real;
			let b = self.imaginary;
			let c = anObject.real;
			let d = anObject.imaginary;
			Complex(
				a - c,
				b - d
			)
		} {
			anObject.adaptToComplexAndApply(self, subtract/2)
		}
	}

	[times, *] { :self :anObject |
		anObject.isComplex.if {
			let a = self.real;
			let b = self.imaginary;
			let c = anObject.real;
			let d = anObject.imaginary;
			let r = (a * c) - (b * d);
			let i = (a * d) + (b * c);
			Complex(r, i)
		} {
			anObject.adaptToComplexAndApply(self, times/2)
		}
	}

	zero { :self |
		Complex(0.0, 0.0)
	}

}

+Float {

	[Complex, J] { :real :imaginary |
		imaginary.isFloat.if {
			checkedComplex(real, imaginary)
		} {
			imaginary.adaptToNumberAndApply(real, Complex/2)
		}
	}

	GaussianInteger { :real :imaginary |
		real.isSmallInteger.ifFalse {
			real.error('GaussianInteger: not small integer', [imaginary])
		};
		imaginary.isCollection.if {
			imaginary.adaptToIntegerAndApply(real, Complex/2)
		} {
			uncheckedComplex(
				real,
				SmallInteger(imaginary)
			)
		}
	}

	I { :imaginary |
		Complex(0.0, imaginary)
	}

	Polar { :rho :phi |
		phi.isFloat.if {
			Complex(rho * phi.cos, rho * phi.sin)
		} {
			phi.adaptToNumberAndApply(rho, Polar/2)
		}
	}

	adaptToComplexAndApply { :self :aComplexNumber :aFunction/2 |
		self.isNaN.if {
			NaN
		} {
			aFunction(
				aComplexNumber,
				uncheckedComplex(self, 0.0)
			)
		}
	}

	checkedComplex { :real :imaginary |
		(
			real.isNaN | {
				imaginary.isNaN
			}
		).if {
			NaN
		} {
			uncheckedComplex(
				real,
				imaginary
			)
		}
	}

	realToComplex { :self |
		Complex(self, 0.0)
	}

}

+@ImplicitFloat {

	[Complex, J] { :real :imaginary |
		Complex(Float(real), imaginary)
	}

	I { :self |
		uncheckedComplex(
			0.0,
			Float(self)
		)
	}

	Polar { :rho :phi |
		Polar(Float(rho), phi)
	}

	adaptToComplexAndApply { :self :aComplexNumber :aFunction/2 |
		aFunction(
			aComplexNumber,
			uncheckedComplex(Float(self), 0.0)
		)
	}

}

+Integer {

	GaussianInteger { :real :imaginary |
		GaussianInteger(SmallInteger(real), imaginary)
	}

}

+@Number {

	cayleyTransform { :z |
		(z - 0.0J1.0) / (z + 0.0J1.0)
	}

	conjugate { :self |
		self
	}

	imaginary { :self |
		self.zero
	}

	isGaussianInteger { :self |
		self.isIntegerValuedNumber
	}

	isPurelyImaginary { :unused |
		false
	}

	real { :self |
		self
	}

	realToComplex { :self |
		Complex(Float(self), 0.0)
	}

}

+@Collection {

	adaptToComplexAndApply { :self :aComplexNumber :aFunction/2 |
		self.collect { :each |
			aComplexNumber.aFunction(each)
		}
	}

	realToComplex { :self |
		self.collect(realToComplex/1)
	}

}

+@Sequence {

	[Complex, J] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, Complex/2)
	}

	GaussianInteger { :self :anObject |
		anObject.adaptToCollectionAndApply(self, GaussianInteger/2)
	}

	Polar { :self :anObject |
		anObject.adaptToCollectionAndApply(self, Polar/2)
	}

}

+List {

	[Complex, listToComplex] { :self |
		self.atVectorOrElementwise { :each |
			let [a, b] = each;
			Complex(a, b)
		}
	}

	[GaussianInteger, listToGaussianInteger] { :self |
		self.atVectorOrElementwise { :each |
			let [a, b] = each;
			GaussianInteger(a, b)
		}
	}

}

+String {

	isComplexString { :self |
		let parts = self.stringSplitRegularExpression('j|J');
		parts.size = 2L & {
			parts.allSatisfy(isFloatString/1) & {
				parts[2L].beginsWith('-').not
			}
		}
	}

	parseComplex { :self :elseClause/0 |
		self.isComplexString.if {
			let [real, imaginary] = self.stringSplitRegularExpression('j|J');
			Complex(
				real.parseFloat(elseClause/0),
				imaginary.parseFloat(elseClause/0)
			)
		} {
			elseClause()
		}
	}

	parseComplex { :self |
		self.parseComplex {
			self.error('parseComplex: invalid input')
		}
	}

}

+Record {

	parseComplex { :self |
		self.keys.caseOf(
			[
				['real' 'imaginary'] -> { Complex(self['real'], self['imaginary']) }
			]
		)
	}

}

+[Integer, @SmallInteger] {

	polyominoes { :n |
		let rot = { :p |
			1.0I * p
		};
		let ref = { :p |
			p.collect { :x |
				x - (2.0 * x.real)
			}
		};
		let cyclic = { :p |
			let i = p;
			let a = [p];
			{
				i := rot(i);
				i != p
			}.whileTrue {
				a.add!(i)
			};
			a
		};
		let dihedral = { :p |
			p.cyclic.collect { :x |
				[x, ref(x)]
			}.catenate
		};
		let canonical = { :p |
			let a = p.real.min;
			let b = p.imaginary.min;
			p.collect { :x |
				x - (a + (b * 1.0I))
			}.unique(=)
		};
		let allPieces = { :p |
			p.dihedral.collect(canonical/1).unique(=)
		};
		(n = 1L).if {
			[[0.0J0.0]]
		} {
			let a = [];
			let fig = (n - 1L).polyominoes.collect { :f |
				f.collect { :x |
					[f, x + 1.0, f, x + 1.0I, f, x - 1.0, f, x - 1.0I]
				}
			}.flatten.partition(n);
			let f = fig.collect(canonical/1).unique(=).select { :x |
				x.size = n
			};
			{
				f != []
			}.whileTrue {
				let g = f[1L];
				a := [a, g];
				f := complement(f, allPieces(g))
			};
			a.flatten.partition(n)
		}
	}

}
