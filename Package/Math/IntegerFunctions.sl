/* Requires: List String */

+[Integer, @SmallInteger] {

	additivePersistence { :x :b |
		x.digitalRootSet(b, sum/1).second.size - 1L
	}

	aliquotSum { :n |
		n.divisors.allButLast.sum
	}

	alternatingBitSum { :self |
		self.integerDigits(2L)
		.reverse
		.alternatingSum
	}

	amusicalPermutation { :n |
		n.isEven.if {
			3L * n // 2L
		} {
			(3L * n + 2L) // 4L
		}
	}

	antiDivisors { :n |
		let m = n - 1L;
		2L.to(m).select { :x |
			((n % x) - (x / 2L)).abs < 1L
		}
	}

	antiDivisorsClassSum { :n |
		let m = n - 1L;
		2L.to(m).sum { :d |
			let a = n % d;
			let b = (d - 1L) / 2L;
			let c = (d + 1L) / 2L;
			[
				{ a = b } -> { -1L },
				{ a = c } -> { 1L },
				{ true } -> { 0L }
			].which
		}
	}

	assertIsInteger { :self :origin |
		self.isIntegerValuedNumber.if {
			self
		} {
			self.error('Not an integer', [origin])
		}
	}

	assertIsNonNegativeInteger { :self :origin |
		self.isNonNegativeInteger.if {
			self
		} {
			self.error('Negative integer', [origin])
		}
	}

	assertIsPositiveInteger { :self :origin |
		self.isPositiveInteger.if {
			self
		} {
			self.error('Not a positive integer', [origin])
		}
	}

	assertIsPositiveOddInteger { :self :origin |
		self.isPositiveOddInteger.if {
			self
		} {
			self.error('Not a positive odd integer', [origin])
		}
	}

	balancedTernaryDigits { :self |
		let f = { :n |
			(n = 0L).if {
				[]
			} {
				(n % 3L).caseOf(
					[
						0L -> { [0L] ++ f(n // 3L) },
						1L -> { [1L] ++ f(n // 3L) },
						2L -> { [-1L] ++ f((n + 1L) // 3L) }
					]
				)
			}
		};
		f(self).reverse
	}

	bernsteinBasis { :d :n :x |
		x := x.clip(0L, 1L);
		d.binomial(n) * (x ^ n) * ((1L - x) ^ (d - n))
	}

	binaryExpansion { :n :k |
		n.integerDigits(2L, k)
	}

	binaryExpansion { :n |
		n.integerDigits(2L)
	}

	binaryExponents { :self |
		let answer = [];
		1L.toDo(self.bitLength) { :index |
			(self.bitAt(index) = 1L).ifTrue {
				answer.add!(index - 1L)
			}
		};
		answer
	}

	binaryRunLengthEncode { :self |
		(self < 0L).if {
			self.error('binaryRunLengthEncode: negative integer')
		} {
			(self = 0L).if {
				[]
			} {
				self.binaryExpansion.runLengths
			}
		}
	}

	bitIff { :p :q |
		let k = p.bitLength.max(q.bitLength);
		Range(k, 1L, -1L).collect { :i |
			p.bitAt(i) = q.bitAt(i)
		}.boole.binaryContraction
	}

	bitImplies { :p :q |
		let k = p.bitLength.max(q.bitLength);
		let r = p.bitNot(k);
		r.bitOr(q)
	}

	bitLength { :self |
		self.isBetween(-1L, 0L).if {
			0L
		} {
			self.isPositive.if {
				self.integerLength(2L)
			} {
				self.bitNot.integerLength(2L)
			}
		}
	}

	bitNor { :a :b :k |
		bitOr(a, b).bitNot(k)
	}

	bitNot { :self :k |
		let d = self.integerDigits(2L, k);
		(1L - d).fromDigits(2L)
	}

	bjorklundsAlgorithm { :k :n |
		k.bjorklundsAlgorithmDo(n) { :each | nil }
	}

	bjorklundsAlgorithmDo { :k :n :aFunction/1 |
		let s = 1L.toCollect(n) { :i |
			(i <= k).if {
				[1L]
			} {
				[0L]
			}
		};
		let d = n - k;
		let z = d;
		aFunction(s);
		n := k.max(d);
		k := k.min(d);
		{
			z > 0L | {
				k > 1L
			}
		}.whileTrue {
			1L.toDo(k) { :i |
				s[i].addAll!(s[s.size - i + 1L])
			};
			s.removeLast!(k);
			aFunction(s);
			z := z - k;
			d := n - k;
			n := k.max(d);
			k := k.min(d)
		};
		s.flatten
	}

	bjorklundsAlgorithmSequence { :k :n |
		let a = [];
		k.bjorklundsAlgorithmDo(n) { :each |
			a.add!(each.flatten)
		};
		a
	}

	boole { :self |
		self.isZero.if {
			0L
		} {
			self.isOne.if {
				1L
			} {
				self.error('boole')
			}
		}
	}

	byteHexString { :self |
		self.isByte.if {
			self
			.integerString(16L)
			.padLeft([2L], '0')
		} {
			self.error(
				'Float>>byteHexString: not a byte'
			)
		}
	}

	carryLessMultiplication { :m :n :b |
		(b = 2L).if {
			let s = m.zero;
			{
				n > 0L
			}.whileTrue {
				(1L = (n % 2L)).ifTrue {
					s := bitXor(s, m)
				};
				n := floor(n / 2L);
				m := m * 2L
			};
			s
		} {
			b.error('carryLessMultiplication: b!=2')
		}
	}

	carryLessMultiplication { :m :n |
		carryLessMultiplication(m, n, 2L)
	}

	carryLessPower { :n :m :b |
		{ :x |
			carryLessMultiplication(x, n, b)
		}.iterate(n.one, m)
	}

	carryLessPower { :n :m |
		carryLessPower(m, n, 2L)
	}

	characterRange { :self :anInteger |
		self.toCollect(anInteger, fromCodePoint/1)
	}

	combinations { :n :m |
		1L.to(n).combinations(m)
	}

	commonResidue { :self :modulus |
		self % modulus
	}

	congruencePredicate { :c :m |
		{ :b |
			b % m = c
		}
	}

	decimalExpansion { :n |
		n.integerDigits(10L)
	}

	decimalPeriod { :self |
		self.assertIsInteger('decimalPeriod');
		0L
	}

	dedekindPsi { :n |
		let m = n.divisorSum { :d |
			d.moebiusMu ^ 2L / d
		};
		(n * m).round
	}

	dedekindPsi { :n :k |
		(k * 2L).jordanTotient(n) / k.jordanTotient(n)
	}

	digitCount { :n :b :d |
		n.integerDigits(b).count { :each |
			each = d
		}
	}

	digitCount { :n :b |
		let digits = n.integerDigits(b);
		(b - 1L).toBy(0L, -1L).collect { :d |
			digits.count { :each |
				each = d
			}
		}
	}

	digitCount { :n |
		n.digitCount(10L)
	}

	digitProduct { :self :base |
		self.integerDigits(base).product
	}

	digitProduct { :self |
		self.digitProduct(10L)
	}

	digitSum { :self :base |
		self.integerDigits(base).sum
	}

	digitSum { :self |
		self.digitSum(10L)
	}

	digitalRoot { :x :b |
		x.digitalRootSet(b, sum/1).first
	}

	digitalRootSet { :x :b :f/1 |
		let seen = Set([], =);
		{
			seen.includes(x)
		}.whileFalse {
			seen.add!(x);
			x := x.integerDigits(b).f
		};
		[x, seen]
	}

	divideOutAll { :n :d |
		let a = [n];
		{ :break/0 |
			let m = d.detectIfNone { :x |
				n.divisible(x)
			} {
				break()
			};
			n := n // m;
			a.add!(n)
		}.repeatForeverWithBreak;
		a
	}

	dividesImmediately { :self :operand |
		(self / operand).isPrime
	}

	divisorSum { :self :aFunction/1 |
		self.divisors.sum(aFunction/1)
	}

	divisorSummatoryFunction { :x |
		let u = x.isqrt;
		2L * 1L.to(u).sum { :k |
			(x / k).floor
		} - u.square
	}

	divisors { :self |
		let n = Integer(self);
		1L.to(n).select { :each |
			n \\ each = 0L
		}
	}

	elementaryCellularAutomaton { :ruleNumber :initialState :stepLimit |
		let stateSize = initialState.size;
		let ruleTable = ruleNumber.integerDigits(2L, 8L);
		let stepCount = 0L;
		let answer = [initialState];
		let previousState = initialState;
		{
			stepCount < stepLimit
		}.whileTrue {
			let nextState = 1L.toCollect(stateSize) { :i |
				let j = [i - 1L, i, i + 1L];
				let k = previousState.atAllWrap(j).fromDigits(2L);
				ruleTable[8L - k]
			};
			answer.add!(nextState);
			previousState := nextState;
			stepCount := stepCount + 1L
		};
		answer
	}

	euclideanAlgorithm { :a :b |
		{
			b != 0L
		}.whileTrue {
			let t = b;
			b := a % b;
			a := t
		};
		a
	}

	euclidsFormula { :m :n :k |
		let a = k * (m.square - n.square);
		let b = k * 2L * m * n;
		let c = k * (m.square + n.square);
		[a, b, c]
	}

	euclidsFormula { :m :n |
		euclidsFormula(m, n, 1L)
	}

	eulerPhi { :self |
		self.isZero.if {
			0L
		} {
			let l = self.isNegative.if {
				-1L.toBy(self, -1L)
			} {
				1L.to(self)
			};
			l.select { :each |
				self.gcd(each) = 1L
			}.size
		}
	}

	eulerPhiInverse { :m |
		(m = 1L).if {
			[1L, 2L]
		} {
			m.isOdd.if {
				[]
			} {
				let p = select(divisors(m) + 1L, isPrime/1);
				let nmax = m * (p / (p - 1L)).product;
				let n = m;
				let nn = [];
				{ n <= nmax }.whileTrue {
					(n.eulerPhi = m).ifTrue {
						nn.add!(n)
					};
					n := n + 1L
				};
				nn
			}
		}
	}

	evenPart { :n |
		(n = 0L).if {
			1L
		} {
			2L ^ n.integerExponent(2L)
		}
	}

	extendedEuclideanAlgorithm { :a :b |
		let [r0, r] = [a, b];
		let [s0, s] = [1L, 0L];
		let [t0, t] = [0L, 1L];
		{
			r != 0L
		}.whileTrue {
			let quotient = r0 // r;
			[r0, r] := [r, r0 - (quotient * r)];
			[s0, s] := [s, s0 - (quotient * s)];
			[t0, t] := [t, t0 - (quotient * t)]
		};
		(r0 < 0).if {
			[r0.-, [s0, t0].-]
		} {
			[r0, [s0, t0]]
		}
	}

	extendedGcd { :self :anInteger |
		self.extendedEuclideanAlgorithm(anInteger)
	}

	foldIndex { :self :size |
		self.fold(1L, size)
	}

	gcd { :self :anInteger |
		anInteger.isIntegerValuedNumber.if {
			let a = self.abs;
			let b = anInteger.abs;
			{
				b = 0L
			}.whileFalse {
				let r = a % b;
				a := b;
				b := r
			};
			a
		} {
			anInteger.adaptToIntegerAndApply(self, gcd/2)
		}
	}

	gcdSum { :n |
		1L.to(n).sum { :k |
			gcd(n, k)
		}
	}

	hammingNumbers { :end :start |
		let answer = IdentitySet();
		let step = { :n |
			(n <= end).ifTrue {
				answer.includes(n).ifFalse {
					answer.uncheckedInclude!(n);
					step(n * 2L);
					step(n * 3L);
					step(n * 5L)
				}
			}
		};
		step(start);
		SortedList(answer).collection
	}

	hammingNumbers { :end |
		hammingNumbers(end, 1L)
	}

	hammingWeight { :self |
		self.digitCount(2L, 1L)
	}

	hexDigitCharacter { :self |
		'0123456789ABCDEF'.at(self + 1L)
	}

	inEnglishWords { :self |
		let mils = [
			'',
			' thousand',
			' million', ' billion',
			' trillion', ' quadrillion',
			' quintillion', ' sextillion',
			' septillion', ' octillion',
			' nonillion', ' decillion',
			' undecillion', ' duodecillion',
			' tredecillion', ' quattuordecillion',
			' quindecillion', ' sexdecillion',
			' septendecillion', ' octodecillion',
			' novemdecillion', ' vigintillion'
		];
		(self = 0L).if {
			'zero'
		} {
			let minus = '';
			let num = self;
			let answer = '';
			let milCount = 1L;
			(self < 0L).ifTrue {
				minus := 'negative ';
				num := self.negate
			};
			{
				num > 0L
			}.whileTrue {
				let three = (num % 1000L).threeDigitName;
				num := num // 1000L;
				three.isEmpty.ifFalse {
					answer.isEmpty.ifFalse {
						answer := ', ' ++ answer
					};
					answer := three ++ mils[milCount] ++ answer
				};
				milCount := milCount + 1L
			};
			minus ++ answer
		}
	}

	integerCompositions { :n |
		let answer = [];
		n.integerCompositionsDo { :each |
			answer.add!(each.copy)
		};
		answer
	}

	integerCompositions { :n :k |
		let answer = [];
		n.integerCompositionsDo(k) { :each |
			answer.add!(each.copy)
		};
		answer
	}

	integerCompositionsDo { :n :kList :aFunction/1 |
		kList.do { :k |
			n.integerCompositionsExactlyDo(k, aFunction/1)
		}
	}

	integerCompositionsDo { :n :aFunction/1 |
		integerCompositionsDo(n, 1L.to(n), aFunction/1)
	}

	integerCompositionsExactly { :n :k |
		let answer = [];
		n.integerCompositionsExactlyDo(k) { :each |
			answer.add!(each.copy)
		};
		answer
	}

	integerCompositionsExactlyDo { :n :k :aFunction/1 |
		(n < k).ifFalse {
			let a = List(k, 1L);
			a[k] := n - k + 1L;
			aFunction(a);
			{
				a[1L] = (n - k + 1L)
			}.whileFalse {
				let last = k;
				{
					a[last] = 1L
				}.whileTrue {
					last := last - 1L
				};
				let z = a[last];
				a[last - 1L] := a[last - 1L] + 1L;
				a[last] := 1L;
				a[k] := z - 1L;
				aFunction(a)
			}
		}
	}

	integerCompositionsWeak { :n |
		integerCompositionsWeak(n, 1L.to(n))
	}

	integerCompositionsWeak { :n :kList |
		let answer = [];
		kList.do { :k |
			n.integerCompositionsWeakExactlyDo(k) { :each |
				answer.add!(each.copy)
			}
		};
		answer
	}

	integerCompositionsWeakExactly { :n :k |
		let answer = [];
		n.integerCompositionsWeakExactlyDo(k) { :each |
			answer.add!(each.copy)
		};
		answer
	}

	integerCompositionsWeakExactlyDo { :n :k :aFunction/1 |
		let a = List(k, 0L);
		a[k] := n;
		aFunction(a);
		{
			a[1L] = n
		}.whileFalse {
			let last = k;
			{
				a[last] = 0L
			}.whileTrue {
				last := last - 1L
			};
			let z = a[last];
			a[last - 1L] := a[last - 1L] + 1L;
			a[last] := 0L;
			a[k] := z - 1L;
			aFunction(a)
		}
	}

	integerConcatenation { :m :n :b |
		(m * (b ^ n.integerLength(b))) + n
	}

	integerConcatenation { :m :n |
		integerConcatenation(m, n, 10L)
	}

	integerExponent { :n :b |
		let answer = 0L;
		{
			n.divisible(b ^ (answer + 1L))
		}.whileTrue {
			answer := answer + 1L
		};
		answer
	}

	integerReverse { :self :base :length |
		self.integerDigits(base, length).reverse.fromDigits(base)
	}

	integerReverse { :self :base |
		self.integerDigits(base).reverse.fromDigits(base)
	}

	integerReverse { :self |
		self.integerReverse(10L)
	}

	isAbundantNumber { :n |
		n.divisors.sum > (2L * n)
	}

	isAmicablePair { :m :n |
		m.divisors.allButLast.sum = n & {
			n.divisors.allButLast.sum = m
		}
	}

	isColossallyAbundantNumber { :n |
		(n > 224403121196654400L).if {
			n.error('isColossallyAbundantNumber: domain error')
		} {
			[
				2L, 6L, 12L, 60L, 120L,
				360L, 2520L, 5040L, 55440L, 720720L,
				1441440L, 4324320L, 21621600L, 367567200L, 6983776800L,
				160626866400L, 321253732800L, 9316358251200L, 288807105787200L, 2021649740510400L,
				6064949221531200L, 224403121196654400L
			].includes(n)
		}
	}

	isCongruence { :b :x :m |
		let c = x % m;
		(b % m) = c
	}

	isCubeFree { :n |
		let [_, d] = n.factorInteger.transpose;
		d.max < 3L
	}

	isCubicResidue { :q :p |
		let r = q.mod(p);
		0L.to(p - 1L).anySatisfy { :x |
			x.cube.mod(p) = r
		}
	}

	isDeficientNumber { :n |
		n.divisors.sum < (2L * n)
	}

	isDyadicRational { :self |
		self.isIntegerValuedNumber
	}

	isFundamentalDiscriminant { :n |
		n != 1L & {
			n % 4L = 1L | {
				let m = n % 16L;
				m = 8L | {
					m = 12L
				}
			}
		} & {
			(n // (2L ^ n.integerExponent(2L))).isSquareFree
		}
	}

	isHappyNumber { :self |
		self.perfectDigitalInvariantSequence(10L, 2L).last = 1L
	}

	isHarmonicDivisorNumber { :n |
		(
			n * divisorSigma(0L, n)
			/
			divisorSigma(1L, n)
		).isIntegerValuedNumber
	}

	isHighlyAbundantNumber { :n |
		let k = n.divisors.sum;
		1L.to(n - 1L).allSatisfy { :i |
			k > i.divisors.sum
		}
	}

	isHighlyCompositeNumber { :self |
		let n = 0L.divisorSigma(self);
		1L.to(self - 1L).allSatisfy { :each |
			n > 0L.divisorSigma(each)
		}
	}

	isIntegerSquare { :self |
		self.isIntegerValuedNumber & {
			self.sqrt.isIntegerValuedNumber
		}
	}

	isKaprekarNumber { :self :base :power |
		let n = self.integerLength(base);
		let d = (self ^ power).integerDigits(base);
		let p = d.last(n).fromDigits(base);
		let q = d.dropLast(n).fromDigits(base);
		(p + q) = self
	}

	isKaprekarNumber { :self |
		self.isKaprekarNumber(10L, 2L)
	}

	isKeithNumber { :n :b |
		let d = n.integerDigits(b);
		let t = d.size;
		let x = d.last;
		{
			x < n
		}.whileTrue {
			x := d.last(t).sum;
			d.add!(x)
		};
		(x = n)
	}

	isKeithNumber { :n |
		n.isKeithNumber(10L)
	}

	isNarcissisticNumber { :self :base |
		let power = self.integerLength(base);
		(self.integerDigits(base) ^ power).sum = self
	}

	isNarcissisticNumber { :self |
		self.isNarcissisticNumber(10L)
	}

	isPalindrome { :self :base |
		self.integerDigits(base).isPalindrome
	}

	isPalindrome { :self |
		self.isPalindrome(10L)
	}

	isPerfectCube { :n |
		n.cubeRoot.isNearInteger(1.0E-14)
	}

	isPerfectDigitalInvariant { :self :base :power |
		self.perfectDigitalInvariantFunction(base, power) = self
	}

	isPerfectNumber { :self |
		self.divisors.allButLast.sum = self
	}

	isPerfectPower { :self |
		(self >= 4L) & {
			let alpha = self.factorInteger.column(2L);
			alpha.gcd > 1L
		}
	}

	isPerfectSquare { :self |
		self.sqrt.isNearInteger(1.0E-14)
	}

	isPositiveOddInteger { :self |
		self.isPositiveInteger & {
			self % 2L = 1L
		}
	}

	isPrimitiveAbundantNumber { :n |
		n.isAbundantNumber & {
			n.divisors.allButLast.allSatisfy(isDeficientNumber/1)
		}
	}

	isPrimitivePythagoreanTriple { :a :b :c |
		[a, b, c].allSatisfy(isIntegerValuedNumber/1) & {
			a.isCoprime(b) & {
				[a, b].collect(isOdd/1).boole.sum = 1L & {
					(a.square + b.square) = c.square
				}
			}
		}
	}

	isPrimitivePythagoreanTriple { :a :b |
		isPrimitivePythagoreanTriple(a, b, (a.square + b.square).sqrt)
	}

	isPronicNumber { :self |
		let x = self.isqrt;
		self = (x * (x + 1L))
	}

	isPseudoperfectNumber { :self |
		self
		.divisors
		.allButLast
		.powerSet
		.anySatisfy { :each |
			each.sum = self
		}
	}

	isPythagoreanTriple { :a :b :c |
		[a, b, c].allSatisfy(isIntegerValuedNumber/1) & {
			(a.square + b.square) = c.square
		}
	}

	isPythagoreanTriple { :a :b |
		isPythagoreanTriple(a, b, (a.square + b.square).isqrt)
	}

	isQuadraticResidue { :q :p |
		let r = q.mod(p);
		1L.to((p / 2L).floor).anySatisfy { :x |
			x.square.mod(p) = r
		}
	}

	isRefactorableNumber { :self |
		self.divisible(
			self.divisors.size
		)
	}

	isRegularNumber { :self |
		self.primeLimit <= 5L
	}

	isRepeatingDecimal { :self |
		self.decimalPeriod > 0L
	}

	isRoughNumber { :self :k |
		self.primeFactors.allSatisfy { :each |
			each >= k
		}
	}

	isSinglyEven { :self |
		self.isEven & {
			self.divisible(4L).not
		}
	}

	isSmoothNumber { :self :k |
		self.primeLimit <= k
	}

	isSphenicNumber { :self |
		self.isSquareFree & {
			self.isAlmostPrime(3L)
		}
	}

	isSquareFree { :self |
		self.isZero.if {
			false
		} {
			self.abs.divisors.allButFirst.noneSatisfy(isPerfectSquare/1)
		}
	}

	isSumOfTwoSquares { :self |
		self.factorInteger.select { :each |
			(each[1L] % 4L) = 3L
		}.allSatisfy { :each |
			each[2L].isEven
		}
	}

	isSumProductNumber { :self :base |
		let d = self.integerDigits(base);
		(d.sum * d.product) = self
	}

	isSumProductNumber { :self |
		self.isSumProductNumber(10L)
	}

	isSuperabundantNumber { :n |
		let x = n.divisors.sum / n;
		1L.to(n - 1L).allSatisfy { :k |
			let y = k.divisors.sum / k;
			x > y
		}
	}

	isSuperiorHighlyCompositeNumber { :n |
		(n > 6064949221531200L).if {
			n.error('isSuperiorHighlyCompositeNumber: domain error')
		} {
			[
				2L, 6L, 12L, 60L, 120L,
				360L, 2520L, 5040L, 55440L, 720720L,
				1441440L, 4324320L, 21621600L, 367567200L, 6983776800L,
				13967553600L, 321253732800L, 2248776129600L, 65214507758400L, 195643523275200L,
				6064949221531200L
			].includes(n)
		}
	}

	isSuperparticular { :self |
		self = 2L
	}

	isTerminatingDecimal { :self |
		self.decimalPeriod = 0L
	}

	isTriangularNumber { :self |
		(self * 8L + 1L).isSquare
	}

	isUnhappyNumber { :self |
		self.isHappyNumber.not
	}

	isWeirdNumber { :self |
		self.isAbundantNumber & {
			self.isPseudoperfectNumber.not
		}
	}

	jacobiSymbol { :n :m |
		m.isOdd.if {
			m.isOne.if {
				1L
			} {
				m.factorInteger.collect { :each |
					n.legendreSymbol(each[1L]) ^ each[2L]
				}.product
			}
		} {
			[n, m].error('jacobiSymbol: even m?')
		}
	}

	jordanTotient { :k :n |
		n.isCollection.if {
			n.collect { :i |
				jordanTotient(k, i)
			}
		} {
			n.divisorSum { :d |
				(d ^ k) * (n // d).moebiusMu
			}
		}
	}

	kroneckerSymbol { :a :b |
		b.isPositive.if {
			b.isOdd.if {
				a.jacobiSymbol(b)
			} {
				a.isEven.if {
					0L
				} {
					let r = a % 8L;
					(
						r = 1L | {
							r = 7L
						}
					).if {
						a.kroneckerSymbol(b // 2L)
					} {
						0L - a.kroneckerSymbol(b // 2L)
					}
				}
			}
		} {
			b.isNegative.if {
				a.isNegative.if {
					0L - a.kroneckerSymbol(0L - b)
				} {
					a.kroneckerSymbol(0L - b)
				}
			} {
				(a.abs = 1L).boole
			}
		}
	}

	lcm { :self :anInteger |
		anInteger.isIntegerValuedNumber.if {
			self.uncheckedLcm(anInteger)
		} {
			anInteger.adaptToIntegerAndApply(self, lcm/2)
		}
	}

	leadingDigit { :self :base |
		self.integerDigits(base).first
	}

	legendreSymbol { :a :p |
		let e = (p - 1L) // 2L;
		let r = powerMod(a, e, p);
		(r > 1L).if { r - p } { r }
	}

	minimalResidue { :self :modulus |
		let p = self % modulus;
		let q = p - modulus;
		(p < q.abs).if {
			p
		} {
			q
		}
	}

	modularInverse { :a :n |
		let t = 0L;
		let t1 = 1L;
		let r = (n < 0L).if { n.negate } { n };
		let r1 = (a < 0L).if { (n - (a.negate % n)) % n } { a % n };
		{
			r1 != 0L
		}.whileTrue {
			let quotient = r // r1;
			[t, t1] := [t1, t - (quotient * t1)];
			[r, r1] := [r1, r - (quotient * r1)]
		};
		(r > 1L).if {
			'modularInverse: not invertible'.error
		} {
			(t < 0L).ifTrue {
				t := t + n
			};
			(n < 0L).ifTrue {
				t := t + n
			};
			t
		}
	}

	multiplicativeDigitalRoot { :x :b |
		x.digitalRootSet(b, product/1).first
	}

	multiplicativeDigitalRoot { :x |
		x.multiplicativeDigitalRoot(10L)
	}

	multiplicativeOrder { :k Integer :n :r |
		r := r % n;
		(n = 1L).if {
			1L
		} {
			k.isCoprime(n).if {
				let m = 1L;
				{
					r.includes(k ^ m % n)
				}.whileFalse {
					m := m + 1L
				};
				m
			} {
				nil
			}
		}
	}

	multiplicativeOrder { :k :n |
		k.multiplicativeOrder(n, [1L])
	}

	multiplicativePersistence { :x :b |
		x.digitalRootSet(b, product/1).second.size - 1L
	}

	multiplicativeSuborder { :a :n |
		(
			n > 1L & {
				a.gcd(n) = 1L
			}
		).if {
			let m = n - 1L;
			1L.to(Infinity).detect { :e |
				let r = (a ^ e) % n;
				r = 1L | { r = m }
			}
		} {
			0L
		}
	}

	negabinaryExpansion { :n |
		let a = n.abs + 1.0;
		let b = a.log(4.0) + 2.0;
		let c = (4.0 ^ b.floorFloat) - 1.0;
		let d = c / 3.0 * 2.0;
		(n + d).bitXor(d).L.integerDigits(2L)
	}

	numberDigit { :x :n :b |
		x := x.abs;
		n.isCollection.if {
			n.collect { :m |
				x.numberDigit(m, b)
			}
		} {
			x.isIntegerValuedNumber.if {
				n.timesRepeat {
					x := x // b
				};
				x % b
			} {
				x.error('numberDigit: not integer')
			}
		}
	}

	numberOfCompositions { :n :k |
		/* (n - 1).factorial / ((k - 1).factorial * (n - k).factorial) */
		binomial(n - 1L, k - 1L)
	}

	numberOfCompositionsWeak { :n :k |
		/* (n + k - 1).factorial / (n.factorial * (k - 1).factorial) */
		binomial(n + k - 1L, n)
	}

	numberOfDigitsInBase { :self :radix |
		self.isNegative.if {
			self.negate.numberOfDigitsInBase(radix)
		} {
			(self < radix).if {
				1L
			} {
				radix.isPowerOfTwo.if {
					(self.highBit + radix.highBit - 2L).quotient(
						radix.highBit - 1L
					)
				} {
					let q = self;
					let total = 0L;
					{
						let nDigits = (radix = 10L).if {
							((q.highBit - 1L) * 1233L >> 12L) + 1L
						} {
							q.highBit.quotient(radix.highBit)
						};
						total := total + nDigits;
						q := q.quotient(radix.raisedToInteger(nDigits));
						(q < radix)
					}.whileFalse;
					(q = 0L).if {
						total
					} {
						total + 1L
					}
				}
			}
		}
	}

	oddPart { :n |
		(n = 0L).if {
			0L
		} {
			n / (2L ^ n.integerExponent(2L))
		}
	}

	onesComplement { :self :wordSize |
		let a = self.twosComplement(wordSize);
		(a < 0L).if {
			a + 1L
		} {
			a
		}
	}

	perfectDigitalInvariantFunction { :self :base :power |
		let sum = 0L;
		{
			self > 0L
		}.whileTrue {
			sum := sum + ((self % base) ^ power);
			self := self // base
		};
		sum
	}

	perfectDigitalInvariantSequence { :self :base :power |
		let answer = [];
		{ answer.includes(self) }.whileFalse {
			answer.add!(self);
			self := self.perfectDigitalInvariantFunction(base, power)
		};
		answer
	}

	perfectNumber { :n |
		[
			6L,
			28L,
			496L,
			8128L,
			33550336L,
			8589869056L,
			137438691328L,
			2305843008139952128L,
			2658455991569831744654692615953842176L,
			191561942608236107294793378084303638130997321548169216L
		].at(n)
	}

	perfectPower { :self |
		(self < 4L).if {
			nil
		} {
			let a = self.factorInteger;
			let b = a.column(2L);
			let c = b.gcd;
			(c > 1L).if {
				let d = a.column(1L);
				[d.product, c]
			} {
				nil
			}
		}
	}

	positiveResidue { :self :modulus |
		let n = self % modulus;
		n.isZero.if {
			modulus
		} {
			n
		}
	}

	primitivePythagoreanTriples { :k |
		let m = (2L * k) + 1L;
		let n = (2L * (k ^ 2L)) + m;
		let t = [[3L, 4L, 5L]];
		let i = 4L;
		let j = 5L;
		{
			i < n
		}.whileTrue {
			(gcd(i, j) = 1L).ifTrue {
				let h = sqrt((i ^ 2L) + (j ^ 2L));
				(
					h.isIntegerValuedNumber & {
						j < n
					}
				).ifTrue {
					t.add!([i, j, h.L])
				}
			};
			(j < n).if {
				j := j + 2L
			} {
				i := i + 1L;
				j := i + 1L
			}
		};
		t.select { :p |
			p[1] < m
		}
	}

	printStringHexadecimal { :self |
		self.radixString(16L)
	}

	quadraticNonresidues { :p |
		2L.to(p - 1L).reject { :q |
			isQuadraticResidue(q, p)
		}
	}

	quadraticResidues { :p |
		1L.to(p - 1L).select { :q |
			isQuadraticResidue(q, p)
		}
	}

	ramanujanTau { :n |
		let a = 65/756 * divisorSigma(11L, n);
		let b = 691/756 * divisorSigma(5L, n);
		let c = 691/3 * 1L.to(n - 1L).sum { :k |
			divisorSigma(5L, k) * divisorSigma(5L, n - k)
		};
		a + b - c
	}

	ramanujansSum { :q :n |
		1L.to(q).sum { :a |
			(a.gcd(q) = 1L).if {
				(2I.pi * (a / q) * n).exp
			} {
				0J0
			}
		}.real.round
	}

	reducedResidueSystem { :self |
		0L.to(self - 1L).select { :each |
			each.isCoprime(self)
		}
	}

	romanDigitsForOn { :self :digits :base :aCollection |
		let n = self % (base * 10L) // base;
		(n = 9L).if {
			aCollection.addAll!([digits.last, digits.first])
		} {
			(n = 4L).if {
				aCollection.addAll!([digits.last, digits.second])
			} {
				(n > 4L).ifTrue {
					aCollection.add!(digits.second)
				};
				(n % 5L).timesRepeat {
					aCollection.add!(digits.last)
				}
			}
		}
	}

	romanDigitsOn { :self :aCollection |
		let integer = self.isNegative.if {
			aCollection.add!('-'.asciiValue);
			self.negate
		} {
			self
		};
		(integer // 1000L).timesRepeat {
			aCollection.add!('M'.asciiValue)
		};
		integer.romanDigitsForOn('MDC'.asciiByteArray, 100L, aCollection);
		integer.romanDigitsForOn('CLX'.asciiByteArray, 10L, aCollection);
		integer.romanDigitsForOn('XVI'.asciiByteArray, 1L, aCollection)
	}

	romanNumeral { :self |
		self.isZero.if {
			'N'
		} {
			{ :aCollection |
				romanDigitsOn(self, aCollection)
			}.asciiStringBuilder
		}
	}

	rudinShapiro { :n |
		let b = n.integerDigits(2L);
		let k = b.size;
		-1L ^ 1L.to(k - 1L).sum { :i |
			b[i] * b[i + 1L]
		}
	}

	rulerFunction { :n |
		(2L * n).integerExponent(2L)
	}

	signedGcd { :self :aNumber |
		(
			self.isNegative & {
				aNumber.isNegative
			}
		).if {
			self.negate.gcd(aNumber.negate).negate
		} {
			self.gcd(aNumber)
		}
	}

	signedLcm { :self :aNumber |
		(
			self.isNegative | {
				aNumber.isNegative
			}
		).if {
			self.abs.lcm(aNumber.abs).negate
		} {
			self.lcm(aNumber)
		}
	}

	squareFreePart { :n |
		let [p, e] = n.factorInteger.transpose;
		(p ^ (e % 2L)).product
	}

	squarePyramidalNumber { :n |
		(n * (n + 1L) * ((2L * n) + 1L)) // 6L
	}

	squaresR { :d :n |
		(n = 0L).if {
			1L
		} {
			d.caseOf(
				[
					1L -> {
						n.sqrt.isIntegerValuedNumber.boole * 2L
					},
					2L -> {
						let f = { :c |
							n.divisors.count { :x |
								(x % 4L) = c
							}
						};
						4L * (f(1L) - f(3L))
					},
					3L -> {
						let m = n.integerSquareRoot + 1L;
						2L.squaresR(n) + (
							1L:m.sum { :k |
								2L.squaresR(n - (k ^ 2L))
							} << 1L
						)
					},
					4L -> {
						8L * n.divisors.select { :x |
							x.divisible(4L).not
						}.sum
					}
				]
			) {
				d.error('squaresR: d≠{1,2,4}')
			}
		}
	}

	subdivide { :self |
		Range(0/1, 1/1, Fraction(1L, self))
	}

	ternaryExpansion { :n |
		n.integerDigits(3L)
	}

	theodorusSpiral { :n |
		let theta = 0.0;
		1.toCollect(n) { :i |
			let r = i.sqrt;
			let p = [r, theta];
			theta := theta + (1.0 / r).arcTan;
			p.fromPolarCoordinates
		}
	}

	threeDigitName { :self |
		let units = [
			'one', 'two', 'three', 'four', 'five',
			'six', 'seven', 'eight', 'nine', 'ten',
			'eleven', 'twelve', 'thirteen', 'fourteen', 'fifteen',
			'sixteen', 'seventeen', 'eighteen', 'nineteen'
		];
		let decades = [
			'twenty', 'thirty', 'forty', 'fifty',
			'sixty', 'seventy', 'eighty', 'ninety'
		];
		withReturn { :return/1 |
			let answer = nil;
			(self = 0L).ifTrue {
				''.return
			};
			(self > 99L).ifTrue {
				answer := (units[self // 100L]) ++' hundred';
				((self % 100L) = 0).ifFalse {
					answer := answer ++ ' ' ++ (self % 100L).threeDigitName
				};
				answer.return
			};
			(self < 20L).ifTrue {
				units[self].return
			};
			answer := decades[self // 10L - 1L];
			((self % 10L) = 0L).ifFalse {
				answer := answer ++ '-' ++ (units[self % 10L])
			};
			answer.return
		}
	}

	timesRepeat { :self :aFunction/0 |
		let remaining = self;
		{
			remaining > 0L
		}.whileTrue {
			aFunction();
			remaining := remaining - 1L
		}
	}

	toCollect { :start :end :aFunction/1 |
		let size = end - start + 1L;
		(size < 1L).if {
			[]
		} {
			let answer = List(size, nil);
			let i = 1L;
			let j = start;
			{
				i <= size
			}.whileTrue {
				answer[i] := aFunction(j);
				i := i + 1L;
				j := j + 1L
			};
			answer
		}
	}

	tonelliShanksAlgorithm { :n :p |
		(legendreSymbol(n, p) != 1L).if {
			[n, p].error('tonelliShanksAlgorithm: not square')
		} {
			let q = p - 1L;
			let s = 0L;
			{ q.isEven }.whileTrue {
				q := q / 2L;
				s := s + 1L
			};
			(s = 1L).if {
				powerMod(n, (p + 1L) / 4L, p)
			} {
				let z = 2L;
				let m = s;
				{
					z < p & {
						legendreSymbol(z, p) != -1L
					}
				}.whileTrue {
					z := z + 1L
				};
				let c = powerMod(z, q, p);
				let r = powerMod(n, (q + 1L) / 2L, p);
				let t = powerMod(n, q, p);
				{
					(t - 1L) % p != 0L
				}.whileTrue {
					let t2 = (t ^ 2L) % p;
					let i = 1L;
					{
						i < m & {
							(t2 - 1L) % p != 0L
						}
					}.whileTrue {
						t2 := (t2 ^ 2L) % p;
						i := i + 1L
					};
					let b = powerMod(c, 2L ^ (m - i - 1L), p);
					r := (r * b) % p;
					c := (b ^ 2L) % p;
					t := (t * c) % p;
					m := i
				};
				r
			}
		}
	}

	totientSummatoryFunction { :n |
		1L.to(n).sum(eulerPhi/1)
	}

	twosComplement { :self :wordSize |
		let m = 2L ^ wordSize;
		let u = self % m;
		(u >= (m / 2L)).if {
			u - m
		} {
			u
		}
	}

	twosComplementBitwise { :self :wordSize |
		let bitMask = (1L << wordSize) - 1L;
		let signBit = 1L << (wordSize - 1L);
		let n = self.bitAnd(bitMask);
		(n.bitAnd(signBit) != 0L).if {
			n - (1L << wordSize)
		} {
			n
		}
	}

	unaryExpansion { :self |
		self.isPositiveInteger.if {
			List(self, 1L)
		} {
			self.error('unaryExpansion')
		}
	}

	uncheckedLcm { :a :b |
		(
			a = 0L | {
				b = 0L
			}
		).if {
			0L
		} {
			let ab = a * b;
			{
				b = 0L
			}.whileFalse {
				let c = b;
				b := a % c;
				a := c
			};
			(ab // a).abs
		}
	}

	unitaryDivisors { :n |
		n.divisors.select { :d |
			d.gcd(n // d) = 1L
		}
	}

	unitaryPhi { :n |
		(n = 1L).if {
			1L
		} {
			n.factorInteger.product { :x |
				let [p, e] = x;
				p ^ e - 1L
			}
		}
	}

	unusedIntegerSquareRoot { :self |
		(self < 0L).if {
			self.error('integerSquareRoot: negative')
		} {
			let x = self;
			let z = self;
			let r = self.zero;
			let q = self.one;
			{
				q <= x
			}.whileTrue {
				q := q.bitShiftLeft(2L)
			};
			{
				q > 1L
			}.whileTrue {
				let t = x - r;
				q := q.bitShiftRight(2L);
				t := t - q;
				r := r.bitShiftRight(1L);
				(t >= 0L).ifTrue {
					x := t;
					r := r + q
				}
			};
			r
		}
	}

	withoutTrailingZeroes { :self |
		self // (10L ^ self.integerExponent(10L))
	}

	wrapIndex { :self :size |
		self - 1L % size + 1L
	}

}

+[Integer, @SmallInteger] {

	digitAt { :self :n |
		let value = Integer(self);
		(n = 1L).if {
			(value < 0L).if {
				-256L - value.bitAnd(255L)
			} {
				value.bitAnd(255L)
			}
		} {
			(value < 0L).if {
				(-256L - value.bitShift(-8L) + 1L).digitAt(n - 1L)
			} {
				value.bitShift(8L - n.bitShift(3L)).bitAnd(255L)
			}
		}
	}

	digitLength { :self |
		let value = Integer(self);
		let length = 1L;
		(value < -255L).ifTrue {
			length := 2L;
			value := (-256L - self.bitShift(-8L)) + 1L
		};
		{
			value > 255L
		}.whileTrue {
			value := value.bitShift(-8L);
			length := length + 1L
		};
		length
	}

}

+List {

	binaryRunLengthDecode { :self |
		self.isEmpty.if {
			0L
		} {
			let k = self.size;
			let b = [1L 0L].reshape([k]);
			b.replicate(self).binaryContraction
		}
	}

	integerString { :self :radix |
		self.collect { :each |
			each.integerString(radix)
		}
	}

	isAmicablePair { :self |
		let [m, n] = self;
		isAmicablePair(m, n)
	}

	isIntegerArray { :self |
		self.isArray(self.arrayDepth, isIntegerValuedNumber/1)
	}

}

+String {

	figurateNumber { :self |
		self.caseOf(
			[
				'Triangular' -> { 3L.polygonalNumber },
				'Square' -> { 4L.polygonalNumber },
				'Pentagonal' -> { 5L.polygonalNumber },
				'Hexagonal' -> { 6L.polygonalNumber },
				'Heptagonal' -> { 7L.polygonalNumber },
				'Octagonal' -> { 8L.polygonalNumber },
				'Enneagonal' -> { 9L.polygonalNumber },
				'Decagonal' ->  { 10L.polygonalNumber },
				'Hendecagonal' -> { 11L.polygonalNumber },
				'Dodecagonal' -> { 12L.polygonalNumber },
				'Tridecagonal' -> { 13L.polygonalNumber },
				'Tetradecagonal' -> { 14L.polygonalNumber },
				'Pentadecagonal' -> { 15L.polygonalNumber },
				'Hexadecagonal' -> { 16L.polygonalNumber },
				'CenteredDodecahedral' -> {
					{ :n |
						(2L * n + 1L) * (5L * (n ^ 2L) + (5L * n) + 1L)
					}
				},
				'CenteredOctahedral' -> {
					{ :n |
						let a = 4L * (n ^ 3L);
						let b = -6L * (n ^ 2L);
						let c = 8L * n;
						(a + b + c - 3L) // 3L
					}
				},
				'Dodecahedral' -> {
					{ :n |
						n * (3 * n - 1L) * (3 * n - 2L) // 2L
					}
				},
				'Icosahedral' -> {
					{ :n |
						n * (5L * (n ^ 2L) - (5L * n) + 2L) // 2L
					}
				},
				'Octahedral' -> {
					{ :n |
						(2L * (n ^ 3L) + n) // 3L
					}
				},
				'RhombicDodecahedral' -> {
					{ :n |
						(n ^ 4L) - ((n - 1L) ^ 4)
					}
				},
				'Tetrahedral' -> {
					{ :n |
						n * (n + 1L) * (n + 2L) // 6
					}
				},
				'TruncatedOctahedral' -> {
					{ :n |
						(16L * (n ^ 3L)) - (33L * (n ^ 2L)) + (24L * n) - 6L
					}
				}
			]
		)
	}

}

+[Integer, @SmallInteger] {

	figurateNumber { :self :k |
		let f/1 = k.figurateNumber;
		f(self)
	}

}

+@Cache {

	akiyamaTanigawaFunction { :self |
		self.cached('akiyamaTanigawaFunction') {
			let a/2 = { :n :m |
				(n = 0L).if {
					1L / (m + 1L)
				} {
					(m + 1L) * (a(n - 1L, m) - a(n - 1L, m + 1L))
				}
			}.memoize(true);
			a/2
		}
	}

}

+[Integer, @SmallInteger] {

	akiyamaTanigawaNumber { :n Integer :m Integer |
		let f/2 = system.akiyamaTanigawaFunction;
		f(n, m)
	}

}
