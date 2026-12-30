/* Requires: Collection Sequence */

+@Collection {

	Boolean { :self |
		self.collect(Boolean/1)
	}

	E { :self :aNumber |
		self * (10L ^ aNumber)
	}

	[Float, F] { :self |
		self.collect(Float/1)
	}

	I { :self |
		self.collect(I/1)
	}

	Integer { :self |
		self.collect(Integer/1)
	}

	Number { :self |
		self.collect(Number/1)
	}

	SmallInteger { :self |
		self.collect(SmallInteger/1)
	}

	[absoluteValue, abs] { :self |
		self.collect(abs/1)
	}

	[absoluteValueSquare, absSquare] { :self |
		self.collect(absoluteValueSquare/1)
	}

	aliquotSequence { :self |
		self.collect(aliquotSequence/1)
	}

	aliquotSum { :self |
		self.collect(aliquotSum/1)
	}

	amusicalPermutation { :self |
		self.collect(amusicalPermutation/1)
	}

	antiDivisors { :self |
		self.collect(antiDivisors/1)
	}

	arithmeticDerivative { :self |
		self.collect(arithmeticDerivative/1)
	}

	balancedTernaryDigits { :self |
		self.collect(balancedTernaryDigits/1)
	}

	bellNumber { :self |
		self.collect(bellNumber/1)
	}

	bernoulliNumber { :self |
		self.collect(bernoulliNumber/1)
	}

	binaryExpansion { :self :k |
		self.collect { :each |
			each.binaryExpansion(k)
		}
	}

	binaryExpansion { :self |
		self.collect(binaryExpansion/1)
	}

	binaryRunLengthEncode { :self |
		self.collect(binaryRunLengthEncode/1)
	}

	bitAnd { :self |
		self.reduce(bitAnd/2)
	}

	bitCount { :self |
		self.collect(bitCount/1)
	}

	bitLength { :self |
		self.collect(bitLength/1)
	}

	bitNot { :self |
		self.collect(bitNot/1)
	}

	bitOr { :self |
		self.reduce(bitOr/2)
	}

	bitReverse { :n :k |
		n.collect { :i |
			i.bitReverse(k)
		}
	}

	boole { :self |
		self.collect(boole/1)
	}

	cantorStaircase { :self |
		self.collect(cantorStaircase/1)
	}

	carmichaelLambda { :self |
		self.collect(carmichaelLambda/1)
	}

	catalanNumber { :self |
		self.collect(catalanNumber/1)
	}

	ceiling { :self |
		self.collect(ceiling/1)
	}

	chop { :self |
		self.collect(chop/1)
	}

	clip { :self |
		self.collect { :each |
			each.clip(-1.0, 1.0)
		}
	}

	clip { :self :minMax |
		let a = minMax.min;
		let b = minMax.max;
		self.collect { :each |
			each.clip(a, b, a, b)
		}
	}

	conjugate { :self |
		self.collect(conjugate/1)
	}

	continuedFraction { :self |
		self.collect(continuedFraction/1)
	}

	cube { :self |
		self.collect(cube/1)
	}

	decimalExpansion { :self |
		self.collect(decimalExpansion/1)
	}

	decrement { :self |
		self.collect(decrement/1)
	}

	dedekindPsi { :self :k |
		self.collect { :n |
			dedekindPsi(n, k)
		}
	}

	dedekindPsi { :self |
		self.collect(dedekindPsi/1)
	}

	degree { :self |
		self.collect(degree/1)
	}

	degreesToRadians { :self |
		self.collect(degreesToRadians/1)
	}

	denominator { :self |
		self.collect(denominator/1)
	}

	diagonalIndexToCartesianIndex { :self |
		self.collect(diagonalIndexToCartesianIndex/1)
	}

	digitCharacter { :self |
		self.collect(digitCharacter/1)
	}

	digitCount { :self :b :d |
		self.collect { :n |
			digitCount(n, b, d)
		}
	}

	digitValue { :self |
		self.collect(digitValue/1)
	}

	distort { :self |
		self.collect(distort/1)
	}

	[divide, /] { :self :operand |
		self.collect(/.bindRight(operand))
	}

	divisors { :self |
		self.collect(divisors/1)
	}

	double { :self |
		self.collect(double/1)
	}

	[doubleFactorial, !!] { :self |
		self.collect(doubleFactorial/1)
	}

	e { :self |
		self.collect(e/1)
	}

	ellipticE { :self |
		self.collect(ellipticE/1)
	}

	ellipticK { :self |
		self.collect(ellipticK/1)
	}

	ellipticNomeQ { :self |
		self.collect(ellipticNomeQ/1)
	}

	ellipticPi { :self |
		self.collect(ellipticPi/1)
	}

	erf { :self |
		self.collect(erf/1)
	}

	erfc { :self |
		self.collect(erfc/1)
	}

	eulerNumber { :self |
		self.collect(eulerNumber/1)
	}

	eulerPhi { :self |
		self.collect(eulerPhi/1)
	}

	eulerPhiInverse { :self |
		self.collect(eulerPhiInverse/1)
	}

	exp { :self |
		self.collect(exp/1)
	}

	factorInteger { :self |
		self.collect(factorInteger/1)
	}

	[factorial, !] { :self |
		self.collect(factorial/1)
	}

	fibonacci { :self |
		self.collect(fibonacci/1)
	}

	fibonacciNumber { :self |
		self.collect(fibonacciNumber/1)
	}

	fibonacciWord { :self |
		self.collect(fibonacciWord/1)
	}

	figurateNumber { :self :k |
		self.collect(k.figurateNumber)
	}

	floor { :self :epsilon |
		self.collect { :each |
			each.floor(epsilon)
		}
	}

	floor { :self |
		self.collect(floor/1)
	}

	floorFloat { :self |
		self.collect(floorFloat/1)
	}

	fold { :self |
		self.fold(-1, 1)
	}

	[fractionExponent, frexp] { :self |
		self.collect(fractionExponent/1)
	}

	fractionalPart { :self |
		self.collect(fractionalPart/1)
	}

	fromRomanNumeral { :self |
		self.collect(fromRomanNumeral/1)
	}

	gamma { :self |
		self.collect(gamma/1)
	}

	genocchiNumber { :self |
		self.collect(genocchiNumber/1)
	}

	goldenRatio { :self |
		self.collect(goldenRatio/1)
	}

	grayDecode { :self |
		self.collect(grayDecode/1)
	}

	grayEncode { :self |
		self.collect(grayEncode/1)
	}

	grayEncode { :self :operand |
		self.collect { :each |
			each.grayEncode(operand)
		}
	}

	greatestPrimeFactor { :self |
		self.collect(greatestPrimeFactor/1)
	}

	halve { :self |
		self.collect(halve/1)
	}

	hammingWeight { :self |
		self.collect(hammingWeight/1)
	}

	harmonicNumber { :n :r |
		n.collect { :x |
			x.harmonicNumber(r)
		}
	}

	harmonicNumber { :self |
		self.collect(harmonicNumber/1)
	}

	hexagonalNumber { :self |
		self.collect(hexagonalNumber/1)
	}

	highBit { :self |
		self.collect(highBit/1)
	}

	i { :self |
		self.collect(i/1)
	}

	imaginary { :self |
		self.collect(imaginary/1)
	}

	increment { :self |
		self.collect(increment/1)
	}

	integerChop { :self |
		self.collect(integerChop/1)
	}

	integerDigits { :self :base :count |
		self.collect { :each |
			each.integerDigits(base, count)
		}
	}

	integerDigits { :self |
		self.collect(integerDigits/1)
	}

	integerExponent { :self :anObject |
		self.collect { :each |
			each.integerExponent(anObject)
		}
	}

	integerLength { :self :radix |
		self.collect { :each |
			each.integerLength(radix)
		}
	}

	integerPart { :self |
		self.collect(integerPart/1)
	}

	integerReverse { :self :base :length |
		self.collect { :each |
			each.integerReverse(base, length)
		}
	}

	integerReverse { :self :base |
		self.collect { :each |
			each.integerReverse(base, each.integerLength(base))
		}
	}

	integerReverse { :self |
		self.collect(integerReverse/1)
	}

	[integerSquareRoot, isqrt] { :self |
		self.collect(integerSquareRoot/1)
	}

	inverseErf { :self |
		self.collect(inverseErf/1)
	}

	inverseErfc { :self |
		self.collect(inverseErfc/1)
	}

	inverseGudermannian { :self |
		self.collect(inverseGudermannian/1)
	}

	inverseTriangularNumber { :self |
		self.collect(inverseTriangularNumber/1)
	}

	isBetween { :self :interval |
		self.collect(
			interval.between
		)
	}

	isBetween { :self :min :max |
		self.isBetween(min -- max)
	}

	isBit { :self |
		self.collect(isBit/1)
	}

	isComposite { :self |
		self.collect(isComposite/1)
	}

	isEven { :self |
		self.collect(isEven/1)
	}

	isFinite { :self |
		self.collect(isFinite/1)
	}

	isGaussianPrime { :self |
		self.collect(isGaussianPrime/1)
	}

	isNegative { :self |
		self.collect(isNegative/1)
	}

	isNegativeZero { :self |
		self.collect(isNegativeZero/1)
	}

	isNonNegative { :self |
		self.collect(isNonNegative/1)
	}

	isNonZero { :self |
		self.collect(isNonZero/1)
	}

	isOdd { :self |
		self.collect(isOdd/1)
	}

	isPerfectSquare { :self |
		self.collect(isPerfectSquare/1)
	}

	isPositive { :self |
		self.collect(isPositive/1)
	}

	isPrime { :self |
		self.collect(isPrime/1)
	}

	isPrimePower { :self |
		self.collect(isPrimePower/1)
	}

	isZero { :self |
		self.collect(isZero/1)
	}

	jacobiSymbol { :a :n |
		a.collect { :each |
			each.jacobiSymbol(n)
		}
	}

	jordanTotient { :self :n |
		self.collect { :k |
			jordanTotient(k, n)
		}
	}

	kempnerFunction { :self |
		self.collect(kempnerFunction/1)
	}

	lcm { :self |
		self.reduce(lcm/2)
	}

	leadingDigit { :self :base |
		self.collect { :each |
			each.leadingDigit(base)
		}
	}

	leastPrimeFactor { :self |
		self.collect(leastPrimeFactor/1)
	}

	liouvilleLambda { :self |
		self.collect(liouvilleLambda/1)
	}

	[loadExponent, ldexp] { :self |
		self.atVectorOrElementwise { :x |
			loadExponent(x[1], x[2])
		}
	}

	log { :self |
		self.collect(log/1)
	}

	log { :self :base |
		let k = 1 / base.log;
		self.log * k
	}

	log10 { :self |
		self.collect(log10/1)
	}

	log2 { :self |
		self.collect(log2/1)
	}

	logScale { :self :c |
		self.collect { :each |
			each.logScale(c)
		}
	}

	logScale { :self |
		self.logScale(1 / 10.log)
	}

	logarithmicIntegral { :self |
		self.collect(logarithmicIntegral/1)
	}

	logisticSigmoid { :self |
		self.collect(logisticSigmoid/1)
	}

	logit { :self |
		self.collect(logit/1)
	}

	lucasL { :self |
		self.collect(lucasL/1)
	}

	lucasNumber { :self |
		self.collect(lucasNumber/1)
	}

	mersenneNumber { :self |
		self.collect(mersenneNumber/1)
	}

	mersennePrimeExponent { :self |
		self.collect(mersennePrimeExponent/1)
	}

	minkowskiQuestionMark { :self |
		self.collect(minkowskiQuestionMark/1)
	}

	minkowskiQuestionMarkInverse { :self |
		self.collect(minkowskiQuestionMarkInverse/1)
	}

	mixedFractionParts { :self |
		self.collect(mixedFractionParts/1)
	}

	[modulo, mod, %] { :self :operand |
		self.collect(%.bindRight(operand))
	}

	moebiusMu { :self |
		self.collect(moebiusMu/1)
	}

	morseCode { :self |
		self.collect(morseCode/1)
	}

	motzkinNumber { :self |
		self.collect(motzkinNumber/1)
	}

	muLawDecode { :self |
		self.collect(muLawDecode/1)
	}

	muLawEncode { :self |
		self.collect(muLawEncode/1)
	}

	negabinaryExpansion { :self |
		self.collect(negabinaryExpansion/1)
	}

	[negate, -] { :self |
		self.collect(negate/1)
	}

	negate! { :self |
		self.isVector.if {
			self.collect!(negate/1)
		} {
			self.collect!(negate!/1)
		}
	}

	nextPrime { :self |
		self.collect(nextPrime/1)
	}

	nimSquare { :self |
		self.collect(nimSquare/1)
	}

	nimSquareRoot { :self |
		self.collect(nimSquareRoot/1)
	}

	numerator { :self |
		self.collect(numerator/1)
	}

	numeratorDenominator { :self |
		self.collect(numeratorDenominator/1)
	}

	onesComplement { :self :wordSize |
		self.collect { :each |
			each.onesComplement(wordSize)
		}
	}

	[partitionFunctionP, partitionsP] { :self |
		self.collect(partitionsP/1)
	}

	[partitionFunctionQ, partitionsQ] { :self |
		self.collect(partitionsQ/1)
	}

	pellNumber { :self |
		self.collect(pellNumber/1)
	}

	pentagonalNumber { :self |
		self.collect(pentagonalNumber/1)
	}

	percent { :self |
		self.collect(percent/1)
	}

	pi { :self |
		self.collect(pi/1)
	}

	pisanoPeriod { :self |
		self.collect(pisanoPeriod/1)
	}

	pisanoPeriod { :self :operand |
		self.collect { :each |
			pisanoPeriod(each, operand)
		}
	}

	[plus, +] { :self :operand |
		self.collect(+.bindRight(operand))
	}

	[power, ^] { :self :operand |
		self.collect(^.bindRight(operand))
	}

	powerMod { :self :exponent :modulo |
		self.collect { :each |
			each.powerMod(exponent, modulo)
		}
	}

	previousPrime { :self |
		self.collect(previousPrime/1)
	}

	primeFactors { :self :convention |
		self.collect { :each |
			each.primeFactors(convention)
		}
	}

	primeFactors { :self |
		self.collect { :each |
			each.primeFactors('Standard')
		}
	}

	primeLimit { :self |
		self.collect(primeLimit/1)
	}

	primePi { :self |
		self.collect(primePi/1)
	}

	radiansToDegrees { :self |
		self.collect(radiansToDegrees/1)
	}

	radical { :self |
		self.collect(radical/1)
	}

	ramp { :self |
		self.collect(ramp/1)
	}

	rationalUnrank { :self :m |
		self.collect { :n |
			n.rationalUnrank(m)
		}
	}

	rationalize { :self :epsilon |
		self.collect { :each |
			each.rationalize(epsilon)
		}
	}

	rationalize { :self |
		self.collect(rationalize/1)
	}

	real { :self |
		self.collect(real/1)
	}

	realImaginary { :self |
		self.collect(realImaginary/1)
	}

	[reciprocal, /] { :self |
		self.collect(reciprocal/1)
	}

	replaceNaN { :self :operand |
		self.collect { :each |
			each.isNaN.if {
				operand
			} {
				each
			}
		}
	}

	replaceNaN { :x :y |
		x.collect { :each |
			each.replaceNaN(y)
		}
	}

	replaceNil { :x :y |
		x.collect { :each |
			each.replaceNil(y)
		}
	}

	repunit { :self :operand |
		self.collect { :each |
			each.repunit(operand)
		}
	}

	rescale { :self :a :b |
		self.collect(rescaleFunction(a, b))
	}

	rescale { :self :a |
		self.collect(rescaleFunction(a, [0L, 1L]))
	}

	riemannXi { :self |
		self.collect(riemannXi/1)
	}

	romanNumeral { :self |
		self.collect(romanNumeral/1)
	}

	round { :self |
		self.collect(round/1)
	}

	roundTiesEven { :self |
		self.collect(roundTiesEven/1)
	}

	roundTowardsZero { :self |
		self.collect(roundTowardsZero/1)
	}

	rudinShapiro { :self |
		self.collect(rudinShapiro/1)
	}

	schroderNumber { :self |
		self.collect(schroderNumber/1)
	}

	sign { :self |
		self.collect(sign/1)
	}

	signedSqrt { :self |
		self.collect(signedSqrt/1)
	}

	softClip { :self |
		self.collect(softClip/1)
	}

	square { :self |
		self.collect(square/1)
	}

	squareFreePart { :self |
		self.collect(squareFreePart/1)
	}

	squarePyramidalNumber { :self |
		self.collect(squarePyramidalNumber/1)
	}

	[squareRoot, sqrt] { :self |
		self.collect(squareRoot/1)
	}

	stirlingS1 { :self :k |
		self.collect { :n |
			n.stirlingS1(k)
		}
	}

	[subtract, -] { :self :operand |
		self.collect(-.bindRight(operand))
	}

	superCatalanNumber { :self |
		self.collect(superCatalanNumber/1)
	}

	tan { :self |
		self.collect(tan/1)
	}

	tau { :self |
		self.collect(tau/1)
	}

	ternaryExpansion { :self |
		self.collect(ternaryExpansion/1)
	}

	tetrahedralNumber { :self |
		self.collect(tetrahedralNumber/1)
	}

	thueMorse { :self |
		self.collect(thueMorse/1)
	}

	[times, *] { :self :operand |
		self.collect(*.bindRight(operand))
	}

	triangularNumber { :self |
		self.collect(triangularNumber/1)
	}

	tribonacciNumber { :self |
		self.collect(tribonacciNumber/1)
	}

	truncate { :self |
		self.collect(truncate/1)
	}

	twosComplement { :self :wordSize |
		self.collect { :each |
			each.twosComplement(wordSize)
		}
	}

	unitDegree { :self |
		self.collect(unitDegree/1)
	}

	unitStep { :self |
		self.collect(unitStep/1)
	}

	unitize { :self |
		self.collect(unitize/1)
	}

	vanDerCorputNumber { :self :base |
		self.collect { :n |
			n.vanDerCorputNumber(base)
		}
	}

	withoutTrailingZeroes { :self |
		self.collect(withoutTrailingZeroes/1)
	}

	wrap { :self |
		self.wrap(-1, 1)
	}

	wrapExclusive { :self :lo :hi |
		self.collect { :each |
			each.wrapExclusive(lo, hi)
		}
	}

	wrapIndex { :self :size |
		self.collect { :each |
			each.wrapIndex(size)
		}
	}

	wythoffLower { :self |
		self.collect(wythoffLower/1)
	}

	wythoffUpper { :self |
		self.collect(wythoffUpper/1)
	}

	zeckendorfRepresentation { :self |
		self.collect(zeckendorfRepresentation/1)
	}

	zeta { :self |
		self.collect(zeta/1)
	}

}

+@Sequence {

	[isGreater, >] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, isGreater/2)
	}

	[isGreaterOrEqual, >=] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, isGreaterOrEqual/2)
	}

	[isLess, <] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, isLess/2)
	}

	[isLessOrEqual, <=] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, isLessOrEqual/2)
	}

	[maximum, max] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, max/2)
	}

	[minimum, min] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, min/2)
	}

}

+@Sequence {

	bitAnd { :self :anObject |
		anObject.adaptToCollectionAndApply(self, bitAnd/2)
	}

	bitNot { :self :anObject |
		anObject.adaptToCollectionAndApply(self, bitNot/2)
	}

	bitOr { :self :anObject |
		anObject.adaptToCollectionAndApply(self, bitOr/2)
	}

	[bitShiftLeft, <<] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, bitShiftLeft/2)
	}

	[bitShiftRight, >>] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, bitShiftRight/2)
	}

	bitShiftRightUnsigned { :self :anObject |
		anObject.adaptToCollectionAndApply(self, bitShiftRightUnsigned/2)
	}

	bitXor { :self :anObject |
		anObject.adaptToCollectionAndApply(self, bitXor/2)
	}

}

+@Sequence {

	[divide, /] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, divide/2)
	}

	[modulo, mod, %] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, mod/2)
	}

	[plus, +] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, plus/2)
	}

	[power, ^] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, power/2)
	}

	[quotient, //] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, quotient/2)
	}

	[remainder, \\] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, remainder/2)
	}

	[signedPower, ^*] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, signedPower/2)
	}

	[subtract, -] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, subtract/2)
	}

	[times, *] { :self :anObject |
		anObject.adaptToCollectionAndApply(self, times/2)
	}

}

+@Sequence {

	[absoluteValueArgument, absArg] { :self |
		self.collect(absoluteValueArgument/1)
	}

	amClip { :self :anObject |
		anObject.adaptToCollectionAndApply(self, amClip/2)
	}

	[argument, arg] { :self |
		self.collect(argument/1)
	}

	arithmeticGeometricMean { :self :anObject |
		anObject.adaptToCollectionAndApply(self, arithmeticGeometricMean/2)
	}

	beta { :self :anObject |
		anObject.adaptToCollectionAndApply(self, beta/2)
	}

	bilateralClip { :self :operand |
		self.clip(-operand, operand)
	}

	bilateralFold { :self :operand |
		self.fold(-operand, operand)
	}

	bilateralWrap { :self :operand |
		self.wrap(-operand, operand)
	}

	binomial { :self :anObject |
		anObject.adaptToCollectionAndApply(self, binomial/2)
	}

	binomialGamma { :self :anObject |
		anObject.adaptToCollectionAndApply(self, binomialGamma/2)
	}

	clip { :self :min :max |
		self.withWithCollect(min.nest, max.nest, clip/3)
	}

	digitalRoot { :self :anObject |
		anObject.adaptToCollectionAndApply(self, digitalRoot/2)
	}

	divisible { :self :anObject |
		anObject.adaptToCollectionAndApply(self, divisible/2)
	}

	fold { :self :low :high |
		self.withWithCollect(low.nest, high.nest, fold/3)
	}

	gcd { :self :anObject |
		anObject.adaptToCollectionAndApply(self, gcd/2)
	}

	hypotenuse { :self :anObject |
		anObject.adaptToCollectionAndApply(self, hypotenuse/2)
	}

	ieeeRemainder { :self :anObject |
		anObject.adaptToCollectionAndApply(self, ieeeRemainder/2)
	}

	integerBinomial { :self :anObject |
		anObject.adaptToCollectionAndApply(self, integerBinomial/2)
	}

	integerDigits { :self :anObject |
		anObject.adaptToCollectionAndApply(self, integerDigits/2)
	}

	isCloseBy { :self :anObject :epsilon |
		anObject.adaptToCollectionAndApply(self) { :a :b |
			a.isCloseBy(b, epsilon)
		}
	}

	lcm { :self :anObject |
		anObject.adaptToCollectionAndApply(self, lcm/2)
	}

	lucasL { :n :x |
		x.adaptToCollectionAndApply(n, lucasL/2)
	}

	mediant { :self |
		Fraction(
			self.collect(numerator/1).sum,
			self.collect(denominator/1).sum
		)
	}

	[modularDistance, modDif] { :i :j :m |
		i.withWithCollect(j.nest, m.nest, modularDistance/3)
	}

	[modulo, mod] { :m :n :d |
		n.adaptToCollectionAndApply(m) { :i :j |
			i.mod(j, d)
		}
	}

	nimMultiplication { :self :anObject |
		anObject.adaptToCollectionAndApply(self, nimMultiplication/2)
	}

	nthRoot { :self :anObject |
		anObject.adaptToCollectionAndApply(self, nthRoot/2)
	}

	[plus, +] { :a :b :c :d |
		a + b + c + d
	}

	round { :self :operand |
		operand.adaptToCollectionAndApply(self, round/2)
	}

	roundTowardsZero { :self :operand |
		operand.adaptToCollectionAndApply(self, roundTowardsZero/2)
	}

	scaleNegative { :self :operand |
		operand.adaptToCollectionAndApply(self, scaleNegative/2)
	}

	signedGcd { :self :operand |
		operand.adaptToCollectionAndApply(self, signedGcd/2)
	}

	signedLcm { :self :operand |
		operand.adaptToCollectionAndApply(self, signedLcm/2)
	}

	[timesPlus, *+] { :self :mul :add |
		(self * mul) + add
	}

	trinomial { :self :anObject |
		anObject.adaptToCollectionAndApply(self, trinomial/2)
	}

	truncate { :self :anObject |
		anObject.adaptToCollectionAndApply(self, truncate/2)
	}

	wrap { :self :lo :hi |
		self.withWithCollect(lo.nest, hi.nest, wrap/3)
	}

}

+List {

	atMatrixOrElementwise { :self :aFunction/1 |
		self.isEmpty.if {
			[]
		} {
			self.isVector.if {
				self.error('rank < 2')
			} {
				self.isMatrix.if {
					aFunction(self)
				} {
					self.collect{ :each |
						each.atMatrixOrElementwise(aFunction/1)
					}
				}
			}
		}
	}

}

+[List, Range] {

	atVectorOrElementwise { :self :aFunction/1 |
		self.isEmpty.if {
			self
		} {
			self.isVector.if {
				aFunction(self)
			} {
				self.collect { :each |
					each.atVectorOrElementwise(aFunction/1)
				}
			}
		}
	}

}

+@Collection {

	atIntegerOrElementwise { :self :aFunction/1 |
		self.collect { :each |
			each.atIntegerOrElementwise(aFunction/1)
		}
	}

	atNumberOrElementwise { :self :aFunction/1 |
		self.collect { :each |
			each.atNumberOrElementwise(aFunction/1)
		}
	}

}

+Integer {

	atIntegerOrElementwise { :self :aFunction/1 |
		aFunction(self)
	}

}

+@Number {

	atNumberOrElementwise { :self :aFunction/1 |
		aFunction(self)
	}

}
