/* Requires: Cache Collection Fraction Integer */

+[Integer, @SmallInteger] {

	assertIsPrime { :self |
		self.assert {
			self.isPrime
		}
	}

	carmichaelLambda { :n |
		(n > 0L).if {
			let e = n.eulerPhi;
			(
				[1L 2L 4L].includes(n) | {
					n.isOdd & {
						n.isPrimePower
					}
				}
			).if {
				e
			} {
				n.log(2L).isIntegerValuedNumber.if {
					e / 2L
				} {
					n.factorInteger.collect { :x |
						(x[1] ^ x[2]).carmichaelLambda
					}.lcm
				}
			}
		} {
			n.error('carmichaelLambda: negative')
		}
	}

	compositePi { :n |
		1L.toCollect(n) { :i |
			{ :x |
				i + x.primePi + 1L
			}.fixedPoint(i + i.primePi + 1L)
		}.select { :x |
			x <= n
		}.size
	}

	copelandErdosSequence { :n |
		let answer = [];
		let i = 1L;
		{ answer.size < n }.whileTrue {
			answer.addAll!(
				i.prime.integerDigits(10L)
			);
			i := i + 1L
		};
		answer.take(n)
	}

	distinctPrimeFactors { :self |
		self.primeFactorization.Set.List
	}

	euclidNumber { :n |
		1L + n.primorial
	}

	factorInteger { :self |
		let i = Integer(self);
		[-1L 0L 1L].includes(i).if {
			[[i, 1L]]
		} {
			self.isNegative.if {
				let answer = self.negate.factorInteger;
				answer.addFirst!([-1L, 1L]);
				answer
			} {
				self.primeFactorization
				.sortedElements
				.collect(keyAndValue/1)
			}
		}
	}

	fermatQuotient { :a :p |
		let n = a ^ (p - 1L) - 1L;
		n // p
	}

	fortunateNumber { :n |
		let p = primorial(n);
		nextPrime(p + 1L) - p
	}

	greatestPrimeFactor { :n |
		(n <= 1L).if {
			1L
		} {
			n.primeFactors.last
		}
	}

	indexOfPrime { :self |
		system
		.cachedPrimesListExtendedToPrime(self)
		.binarySearch(self)
	}

	interprime { :n |
		let a = (n + 1L).prime;
		let b = (n + 2L).prime;
		(a + b) / 2L
	}

	isAlmostPrime { :self :k |
		self.primeFactors.size = k
	}

	isBalancedPrime { :n |
		(n >= 3) & {
			n.isPrime & {
				n.primeBalance = 0
			}
		}
	}

	isCarmichaelNumber { :n |
		let m = n.carmichaelLambda;
		((n % m) = 1) & {
			n.isPrime.not
		}
	}

	isChenPrime { :self |
		self.isPrime & {
			(self + 2).isPrime | {
				(self + 2).isSemiprime
			}
		}
	}

	isComposite { :self |
		let n = self.abs;
		(n < 3).if {
			false
		} {
			n.isPrime.not
		}
	}

	isCoprime { :self :anInteger |
		self.gcd(anInteger) = 1
	}

	isFullReptendPrime { :n :p |
		multiplicativeOrder(p, n) = (n - 1)
	}

	isFullReptendPrime { :self |
		self = 7 | {
			self.isPrime & {
				self.primitiveRootList.includes(10)
			}
		}
	}

	isGaussianPrime { :self |
		isGaussianPrimePair(self, 0L)
	}

	isGaussianPrimePair { :a :b |
		let f = { :n |
			n.isPrime & {
				(n % 4L) = 3L
			}
		};
		(a = 0L).if {
			b.abs.isPrime & {
				f(b.abs)
			}
		} {
			(b = 0L).if {
				a.abs.isPrime & {
					f(a.abs)
				}
			} {
				(a.square + b.square).isPrime
			}
		}
	}

	isLesserCousinPrime { :self |
		self.isPrime & {
			(self + 4).isPrime
		}
	}

	isLesserTwinPrime { :self |
		self.isPrime & {
			self + 2L = self.nextPrime
		}
	}

	isLucasCarmichaelNumber { :n |
		n.isPrime.not & {
			let f = n.factorInteger.transpose;
			let a = f[2].unique(==);
			a = [1L] & {
				let b = ((n + 1L) % (f[1] + 1L)).unique(==);
				b = [0L]
			}
		}
	}

	isPowerfulNumber { :self |
		self.primeFactorization.valuesAndCounts.allSatisfy { :each |
			each > 1
		}
	}

	isPrime { :n |
		n.isPrimeTrialDivision
		/*
		n.isInteger & {
			(n > 1) & {
				n.isSmallPrime | {
					n.isSmallPrimeMultiple.not & {
						n.isPrimeTrialDivision
					}
				}
			}
		}
		*/
	}

	isPrimeTrialDivision { :self |
		self.isIntegerValuedNumber & {
			(self <= 1L).if {
				false
			} {
				(self % 2L = 0L).if {
					self = 2L
				} {
					let limit = self.isqrt;
					3L.toBy(limit, 2L).noneSatisfy { :each |
						self % each = 0L
					}
				}
			}
		}
	}

	isPrimeWilson { :self |
		(self < 2L).if {
			false
		} {
			((self - 1L).factorial + 1L).divisible(self)
		}
	}

	isProperPrime { :n |
		(n % 10L) = 1L & {
			n.isFullReptendPrime
		}
	}

	isPythagoreanPrime { :self |
		self.isPrime & {
			((self - 1L) % 4L) = 0L
		}
	}

	isRegularPrime { :p |
		p > 2L & {
			p.isPrime & {
				let k = 1L;
				{
					(2L * k) <= (p - 3L) & {
						(2L * k)
						.bernoulliNumber
						.numerator % p != 0L
					}
				}.whileTrue {
					k := k + 1L
				};
				(2L * k) > (p - 3L)
			}
		}
	}

	isSemiprime { :n |
		n.factorInteger.column(2L).sum = 2L
	}

	isSmallPrime { :n |
		n < 212L & {
			system.smallPrimes.includes(n)
		}
	}

	isSmallPrimeMultiple { :n |
		system.smallPrimes.anySatisfy { :p |
			n % p = 0L
		}
	}

	isSternPrime { :n |
		n.isPrime & {
			let k = (n / 2L).isqrt;
			{
				k > 0L & {
					(n - (2L * k.square)).isPrime.not
				}
			}.whileTrue {
				k := k - 1L
			};
			k.isZero
		}
	}

	isStrongPrime { :n |
		(n >= 3L) & {
			n.isPrime & {
				n.primeBalance > 0L
			}
		}
	}

	isStrongPseudoprime { :n :b |
		n.isEven.not & {
			n.isPrime.not & {
				let s = integerExponent(n - 1L, 2L);
				let d = (n - 1L) / (2L ^ s);
				powerMod(b, d, n) = 1L | {
					1L.to(s).anySatisfy { :i |
						let z = d * (2L ^ (i - 1L));
						powerMod(b, z, n) = (n - 1L)
					}
				}
			}
		}
	}

	isWeakPrime { :n |
		(n >= 3L) & {
			n.isPrime & {
				n.primeBalance < 0L
			}
		}
	}

	leastPrimeFactor { :n |
		[
			{ n < 2L } -> { 1L },
			{ divisible(n, 2L) } -> { 2L },
			{ divisible(n, 3L) } -> { 3L },
			{ divisible(n, 5L) } -> { 5L },
			{ true } -> {
				withReturn { :return/1 |
					let inc = [4L 2L 4L 2L 4L 6L 2L 6L];
					let k = 7L;
					let i = 1L;
					{
						k * k <= n
					}.whileTrue {
						divisible(n, k).ifTrue {
							k.return
						};
						k := k + inc[i];
						i := (i < 8L).if { i + 1L } { 1L }
					};
					n
				}
			}
		].which
	}

	leastPrimeFactorList { :n |
		let lp = List(n, 0L);
		let pr = [];
		lp[1L] := 1L;
		2L.toDo(n) { :i |
			let j = 1L;
			let break = false;
			(lp[i] = 0L).ifTrue {
				lp[i] := i;
				pr.add!(i)
			};
			{
				break | {
					i * pr[j] > n
				}
			}.whileFalse {
				lp[i * pr[j]] := pr[j];
				(pr[j] = lp[i]).ifTrue {
					break := true
				};
				j := j + 1L
			}
		};
		[lp, pr]
	}

	liouvilleFunction { :self |
		1L.to(self).sum { :i |
			-1L ^ i.primeOmega
		}
	}

	liouvilleLambda { :self |
		self.primeFactors.size.isEven.if {
			1L
		} {
			-1L
		}
	}

	luckyNumbers { :n |
		let l = [1L, 3L .. n];
		let j = 2L;
		{
			j < l.size & {
				l[j] <= l.size
			}
		}.whileTrue {
			let i = Range(l[j], l.size, l[j] - 1L);
			i.collect { :k |
				(k <= l.size).ifTrue {
					l.removeAt!(k)
				}
			};
			j := j + 1L
		};
		l
	}

	ludicNumbers { :n |
		let t = [2L .. n];
		let r = [1L];
		{
			t.size > 0L
		}.whileTrue {
			let k = t[1L];
			r.add!(k);
			t.removeAtAll!(
				Range(1L, t.size, k)
			)
		};
		r
	}

	mangoldtLambda { :n |
		let primeFactors = n.factorInteger;
		let isPrimePower = primeFactors.size = 1L & {
			primeFactors[1][1].isPrime
		};
		isPrimePower.if {
			primeFactors[1][1].log
		} {
			0L
		}
	}

	mertensFunction { :self |
		1L.to(self).sum { :k |
			k.moebiusMu
		}
	}

	millerRabinPrimalityTest { :self :k |
		withReturn { :return/1 |
			(self = 1L).ifTrue {
				false.return
			};
			(self <= 3L).ifTrue {
				true.return
			};
			self.isEven.ifTrue {
				false.return
			};
			let d = self - 1L;
			let s = 0L;
			{
				d \\ 2L = 0L
			}.whileTrue {
				d := d // 2L;
				s := s + 1L
			};
			{
				k := k - 1L;
				k >= 0L
			}.whileTrue {
				let [a] = system.randomInteger([2L, self - 2L], [1L]);
				let x = (a ^ d) \\ self;
				(x = 1L).ifFalse {
					let r = -1L;
					{
						r := r + 1L;
						r < s & {
							x != (self - 1L)
						}
					}.whileTrue {
						x := (x ^ 2L) \\ self
					};
					(x != (self - 1L)).ifTrue {
						false.return
					}
				}
			};
			true
		}
	}

	moebiusMu { :self |
		self.isSquareFree.if {
			self.liouvilleLambda
		} {
			0L
		}
	}

	nearestPrime { :n |
		(n <= 2L).if {
			2L
		} {
			let a = n.nextPrime;
			let b = (a.primePi - 1L).prime;
			(a < (2L * n - b)).if {
				a
			} {
				b
			}
		}
	}

	nextPrime { :n :k |
		let s = k.sign;
		let m = s.caseOf(
			[
				1L -> { n.nextPrime },
				-1L -> { n.previousPrime }
			]
		);
		(k.abs = 1L).if {
			m
		} {
			m.nextPrime(k - s)
		}
	}

	nextPrime { :n |
		(n < 2L).if {
			2L
		} {
			n := n.floor + 1L;
			n.isEven.ifTrue {
				n := n + 1L
			};
			{
				n.isPrime
			}.whileFalse {
				n := n + 2L
			};
			n
		}
	}

	nonPrime { :n |
		{ :x |
			n + x.primePi + 1L
		}.fixedPoint(n)
	}

	previousPrime { :n |
		(n <= 3L).if {
			(n = 3L).if {
				2L
			} {
				n.error('previousPrime')
			}
		} {
			n := n.ceiling - 1L;
			n.isEven.ifTrue {
				n := n - 1L
			};
			{
				n.isPrime
			}.whileFalse {
				n := n - 2L
			};
			n
		}
	}

	prime { :self |
		self.isPositive.if {
			let primesList = system.cachedPrimesListExtendedToIndex(self);
			primesList[self]
		} {
			self.error('prime?')
		}
	}

	primeBalance { :n |
		let k = n.primePi;
		let a = (k - 1L).prime;
		let b = (k + 1L).prime;
		(n - a) <=> (b - n)
	}

	primeDistance { :n |
		(n - n.nearestPrime).abs
	}

	primeDivisors { :self |
		self.factorInteger.column(1)
	}

	primeFactorization { :self |
		Multiset(self.primeFactors, ==)
	}

	primeFactors { :self :rule |
		let i = Integer(self);
		rule.caseOf(
			[
				'Extended' -> {
					(i < 0).if {
						let factors = i.negate.primeFactors;
						factors.addFirst!(-1L);
						factors
					} {
						(i < 2).if {
							[self]
						} {
							i.uncheckedPrimeFactors
						}
					}
				},
				'Standard' -> {
					i.primeFactors
				}
			]
		)
	}

	primeFactors { :self |
		self.assertIsPositiveInteger('primeFactors');
		(self < 2).if {
			[]
		} {
			self.uncheckedPrimeFactors
		}
	}

	primeFactorsTrialDivision { :self |
		let n = Integer(self);
		let m = 3L;
		let answer = [];
		{
			n % 2L = 0
		}.whileTrue {
			answer.add!(2L);
			n := n // 2L
		};
		{
			m * m <= n
		}.whileTrue {
			(n % m = 0).if {
				answer.add!(m);
				n := n // m
			} {
				m := m + 2L
			}
		};
		(n != 1L).ifTrue {
			answer.add!(n)
		};
		answer
	}

	primeFactorsWheel { :self |
		let n = Integer(self);
		let inc = [4L 2L 4L 2L 4L 6L 2L 6L];
		let factors = [];
		let k = 7L;
		let i = 1;
		{
			divisible(n, 2L)
		}.whileTrue {
			factors.add!(2L);
			n := n // 2L
		};
		{
			divisible(n, 3L)
		}.whileTrue {
			factors.add!(3L);
			n := n // 3L
		};
		{
			divisible(n, 5L)
		}.whileTrue {
			factors.add!(5L);
			n := n // 5L
		};
		{
			k * k <= n
		}.whileTrue {
			divisible(n, k).if {
				factors.add!(k);
				n := n // k
			} {
				k := k + inc[i];
				i := (i < 8).if { i + 1 } { 1 }
			}
		};
		(n > 1L).ifTrue {
			factors.add!(n)
		};
		factors
	}

	primeGap { :self |
		(self + 1).prime - self.prime
	}

	primeLimit { :self |
		(self < 2).if {
			0
		} {
			self.uncheckedPrimeFactors.max
		}
	}

	primeNu { :self |
		self.primeFactorization.valuesAndCounts.size
	}

	primeOmega { :self |
		self.primeFactors.size
	}

	primePi { :self |
		let answer = 0L;
		self.floor.wheelSieveDo { :unusedItem |
			answer := answer + 1L
		};
		answer
	}

	primeSignature { :self |
		self.isOne.if {
			[]
		} {
			self.factorInteger.column(2).sort(isGreater/2)
		}
	}

	primesBetween { :iMin :iMax |
		let startIndex = iMin.isPrime.if {
			iMin.indexOfPrime
		} {
			iMin.nextPrime.indexOfPrime
		};
		system.cachedPrimesList.copyFromTo(
			startIndex,
			iMax.nextPrime.indexOfPrime - 1L
		)
	}

	primesList { :self |
		system
		.cachedPrimesListExtendedToIndex(self)
		.take(self)
	}

	primesUpTo { :self |
		let a = self.nextPrime;
		let b = a.indexOfPrime - 1L;
		let c = system.cachedPrimesList;
		c.copyFromTo(1,	b)
	}

	primesUpToDo { :self :aFunction/1 |
		let k = self.nextPrime.indexOfPrime - 1L;
		let primesList = system.cachedPrimesListExtendedToIndex(k);
		1L.toDo(k) { :index |
			aFunction(primesList[index])
		}
	}

	primitiveRootList { :n |
		let e = n.eulerPhi;
		let p = e.primeFactors;
		1L.to(n - 1L).select { :g |
			g.isCoprime(n)
		}.select { :g |
			p.collect { :i |
				g.powerMod(e / i, n)
			}.allSatisfy { :m |
				m > 1L
			}
		}
	}

	primorial { :n |
		1L.to(n).product(prime/1)
	}

	radical { :self |
		self.primeDivisors.product
	}

	sieveOfAtkin { :limit |
		let p = [];
		limit.sieveOfAtkinDo { :i |
			p.add!(i)
		};
		p
	}

	sieveOfAtkinDo { :limit :aFunction/1 |
		let a = List(limit + 1, false);
		let k = limit.integerSquareRoot;
		(limit > 2).ifTrue {
			a[2] := true
		};
		(limit > 3).ifTrue {
			a[3] := true
		};
		1.toDo(k) { :x |
			1.toDo(k) { :y |
				let n = (4 * x * x) + (y * y);
				(n <= limit & { n % 12 = 1 | { n % 12 = 5 } }).ifTrue {
					a[n] := a[n].not
				};
				n := (3 * x * x) + (y * y);
				(n <= limit & { n % 12 = 7 }).ifTrue {
					a[n] := a[n].not
				};
				n := (3 * x * x) - (y * y);
				(x > y & { n <= limit & { n % 12 = 11 } }).ifTrue {
					a[n] := a[n].not
				}
			}
		};
		5.toDo(k) { :i |
			a[i].ifTrue {
				(i * i).toByDo(limit, i * i) { :j |
					a[j] := false
				}
			}
		};
		2.toDo(limit) { :i |
			a[i].ifTrue {
				aFunction(i)
			}
		};
		nil
	}

	sieveOfEratosthenes { :self |
		let answer = [];
		self.sieveOfEratosthenesDo { :each |
			answer.add!(each)
		};
		answer
	}

	sieveOfEratosthenesDo { :self :aFunction/1 |
		let size = self;
		let flags = List(size, true);
		2.toDo(size) { :i |
			flags[i - 1].ifTrue {
				let k = i + i;
				aFunction(i);
				{
					k <= size
				}.whileTrue {
					flags[k - 1] := false;
					k := k + i
				}
			}
		}
	}

	sieveOfPritchard { :limit |
		let itemAfter = { :c :x |
			let i = c.indexOf(x);
			c[i + 1]
		};
		let itemBefore = { :c :x |
			let i = c.indexOf(x);
			c[i - 1]
		};
		let extend = { :c :m :n |
			let w = 1;
			let x = m + 1;
			{ x <= n }.whileTrue {
				c.add!(x);
				w := c.itemAfter(w);
				x := m + w
			}
		};
		let deleteMultiples = { :a :m :p |
			let w = p;
			{ p * w <= m }.whileTrue {
				w := a.itemAfter(w)
			};
			{ w > 1 }.whileTrue {
				w := a.itemBefore(w);
				a.remove!(p * w)
			}
		};
		(limit < 2).if {
			[]
		} {
			let k = 1;
			let wList = SortedList([1]);
			let length = 2;
			let p = 3;
			let pList = SortedList([2]);
			{ p.square <= limit}.whileTrue {
				(length < limit).ifTrue {
					let n = limit.min(p * length);
					extend(wList, length, n);
					length := n
				};
				deleteMultiples(wList, length, p);
				pList.add!(p);
				k := k + 1;
				p := wList.itemAfter(1)
			};
			(length < limit).ifTrue {
				extend(wList, length, limit)
			};
			pList.addAll!(wList);
			pList.remove!(1);
			pList.collection
		}
	}

	sieveOfSundaram { :n |
		let k = (n - 3) // 2 + 1;
		let z = List(k, true);
		let m = (integerSquareRoot(n) - 3) // 2 + 1;
		let a = [2];
		0.toDo(m - 1) { :i |
			let p = 2 * i + 3;
			let s = ((p * p) - 3) // 2;
			s.toByDo(k - 1, p) { :j |
				z[j + 1] := false
			}
		};
		z.withIndexDo { :b :i |
			b.ifTrue {
				a.add!(i - 1 * 2 + 3)
			}
		};
		a
	}

	uncheckedPrimeFactors { :self |
		withReturn { :return/1 |
			let index = 1L;
			let k = Integer(self);
			let answer = [];
			{
				let p = index.prime;
				{
					k % p = 0
				}.whileTrue {
					answer.add!(p);
					k := k // p;
					k.isOne.ifTrue {
						answer.return
					}
				};
				(p.square > k).ifTrue {
					answer.add!(k);
					answer.return
				};
				index := index + 1
			}.repeatForever;
			answer
		}
	}

	wheelSieve { :limit |
		let p = [];
		limit.wheelSieveDo { :i |
			p.add!(i)
		};
		p
	}

	wheelSieveDo { :limit :aFunction/1 |
		(limit >= 2L).ifTrue {
			let c = List(limit + 1L, false);
			let k = 9L;
			let p1 = 11L;
			let p2 = 121L;
			/* First differences of 11-rough numbers: not divisible by 2, 3, 5 or 7. https://oeis.org/A049296 */
			let z = [2L 4L 2L 4L 6L 2L 6L 4L 2L 4L 6L 6L 2L 6L 4L 2L 6L 4L 6L 8L 4L 2L 4L 2L 4L 8L 6L 4L 6L 2L 4L 6L 2L 6L 6L 4L 2L 4L 6L 2L 6L 4L 2L 4L 2L 10L 2L 10L];
			let w = 0L;
			let j = 3L;
			c[1] := true;
			c[2] := true;
			{
				k <= limit
			}.whileTrue {
				c[k + 1L] := true;
				k := k + 6L
			};
			k := 25L;
			{
				k <= limit
			}.whileTrue {
				c[k + 1L] := true;
				k := k + 10L
			};
			k := 49L;
			{
				k <= limit
			}.whileTrue {
				c[k + 1L] := true;
				k := k + 14L
			};
			{
				p2 <= limit
			}.whileTrue {
				let i = p2;
				let ok = true;
				{
					i <= limit
				}.whileTrue {
					c[i + 1L] := true;
					i := i + (2L * p1)
				};
				{
					ok
				}.whileTrue {
					p1 := p1 + z[w + 1L];
					w := (w + 1L) % 48L;
					ok := c[p1 + 1L]
				};
				p2 := p1 * p1
			};
			aFunction(2L);
			{
				j <= limit
			}.whileTrue {
				c[j + 1L].ifFalse {
					aFunction(j)
				};
				j := j + 2L
			};
			nil
		}
	}

}

+@Number {

	isPrimePower { :self |
		let primeFactors = self.factorInteger;
		primeFactors.size = 1 & {
			primeFactors[1][1].isPrime
		}
	}

}

+[Float, Fraction, Integer] {

	primeExponents { :self |
		let p = self.factorInteger;
		let [q, _] = p.last;
		let m = p.matrixToMap;
		q.primesUpTo.collect { :each |
			m.atIfAbsent(each) {
				0L
			}
		}
	}

}

+Fraction {

	factorInteger { :self |
		let n = self.numerator;
		let d = self.denominator;
		let a = n.factorInteger;
		(d = 1L).if {
			a
		} {
			let b = d.factorInteger;
			b.do { :each |
				each[2] := each[2].negate
			};
			(n = 1L).if {
				b
			} {
				(a ++ b).sortBy!(precedes/2)
			}
		}
	}

	primeFactors { :self :convention |
		let a = self.numerator.primeFactors(convention);
		let b = self.denominator.primeFactors(convention).collect { :each |
			uncheckedFraction(1L, each)
		};
		a ++ b
	}

	primeFactors { :self |
		self.primeFactors('Standard')
	}

	primeLimit { :self |
		self.numerator.primeLimit.max(self.denominator.primeLimit)
	}

}

+@ImplicitInteger {

	primePi { :self |
		self.floor.primePi
	}

}

+Complex {

	gaussianPrimeSpiral { :c :k :d |
		let t = Dictionary[
			1J0 -> 0J1,
			0J1 -> -1J0,
			-1J0 -> 0J-1,
			0J-1 -> 1J0
		];
		let z = c + d;
		let p = [c, z];
		let i = 1;
		{
			i := i + 1;
			z.isGaussianPrime.ifTrue {
				p.add!(z);
				d := t.at(d)
			};
			z := z + d
		}.doWhileTrue {
			i < k & {
				z != c
			}
		};
		[p, i]
	}

	gaussianPrimeSpiral { :c |
		c.gaussianPrimeSpiral(1_000_000, 1J0)
	}

	isComposite { :self |
		self.isGaussianPrime.not
	}

	isGaussianPrime { :self |
		isGaussianPrimePair(
			self.real.L,
			self.imaginary.L
		)
	}

}

+@Collection {

	isCoprime { :self |
		withReturn { :return/1 |
			1.toDo(self.size - 1) { :i |
				(i + 1).toDo(self.size) { :j |
					self[i].isCoprime(self[j]).ifFalse {
						false.return
					}
				}
			};
			true
		}
	}

}

+@Collection {

	nonPrime { :self |
		self.collect(nonPrime/1)
	}

	prime { :self |
		self.collect(prime/1)
	}

	primeNu { :self |
		self.collect(primeNu/1)
	}

	primeOmega { :self |
		self.collect(primeOmega/1)
	}

}

+List {

	ludicArray { :shape |
		let [m, n] = shape;
		let l = (m * n).square / 2;
		let t = [2 .. l];
		let a = [];
		{
			a.size <= m
		}.whileTrue {
			let k = t[1];
			let r = Range(1, t.size, k);
			let u = t.rejectIndices(r);
			let v = t.complement(u);
			a.add!(v.first(n));
			t := u
		};
		a
	}

	primesListExtendedToIndex { :self :anInteger |
		let p = self.last;
		(anInteger - self.size).timesRepeat {
			p := p.nextPrime;
			self.add!(p)
		};
		p
	}

}

+@Cache {

	cachedPrimesList { :self |
		self.cached('primesList') {
			200L.wheelSieve
		}
	}

	cachedPrimesListExtendedToIndex { :self :anInteger |
		let primesList = self.cachedPrimesList;
		(anInteger > primesList.size).ifTrue {
			let limit = anInteger.primeBounds.max.ceiling;
			primesList := limit.wheelSieve;
			self.cache.put!('primesList', primesList)
		};
		primesList
	}

	cachedPrimesListExtendedToPrime { :self :anInteger |
		let primesList = self.cachedPrimesList;
		(primesList.last < anInteger).ifTrue {
			primesList := anInteger.wheelSieve;
			self.cache.put!('primesList', primesList)
		};
		primesList
	}

	isCachedPrime { :self :anInteger |
		let p = self.cachedPrimesList;
		(p.last >= anInteger) & {
			p.binarySearch(anInteger) != 0L
		}
	}

	isMultipleOfCachedPrime { :self :anInteger |
		self.cachedPrimesList.anySatisfy { :p |
			anInteger.divisible(p)
		}
	}

	smallPrimes { :self |
		self.cached('smallPrimes') {
			[
				2L  3L  5L  7L 11L
				13L 17L 19L 23L 29L
				31L 37L 41L 43L 47L
				53L 59L 61L 67L 71L
				73L 79L 83L 89L 97L
				101L 103L 107L 109L 113L
				127L 131L 137L 139L 149L
				151L 157L 163L 167L 173L
				179L 181L 191L 193L 197L
				199L 211L
			]
		}
	}

}

+@RandomNumberGenerator {

	randomPrime { :self :iMin :iMax :shape |
		let list = iMin.primesBetween(iMax);
		{
			let index = self.randomSmallInteger([1, list.size], []);
			list[index]
		} ! shape
	}

}

+[Integer, @SmallInteger] {

	erdosTuranConstruction { :n |
		(
			n.isOdd & {
				n.isPrime
			}
		).if {
			0L.toCollect(n - 1L) { :k |
				(2L * n * k) + k.powerMod(2L, n)
			}
		} {
			n.error('erdosTuranConstruction: not odd prime')
		}
	}

	optimalGolombRulers { :m |
		let table = [
			[1 0] -> [0],
			[2 1] -> [0 1],
			[3 3] -> [0 1 3],
			[4 6] -> [0 1 4 6],
			[5 11] -> [0 1 4 9 11; 0 2 7 8 11],
			[6 17] -> [0 1 4 10 12 17; 0 1 4 10 15 17; 0 1 8 11 13 17; 0 1 8 12 14 17],
			[7 25] -> [0 1 4 10 18 23 25; 0 1 7 11 20 23 25; 0 1 11 16 19 23 25; 0 2 3 10 16 21 25; 0 2 7 13 21 22 25],
			[8 34] -> [0 1 4 9 15 22 32 34],
			[9 44] -> [0 1 5 12 25 27 35 41 44],
			[10 55] -> [0 1 6 10 23 26 34 41 53 55],
			[11 72] -> [0 1 4 13 28 33 47 54 64 70 72; 0 1 9 19 24 31 52 56 58 69 72],
			[12 85] -> [0 2 6 24 29 40 43 55 68 75 76 85],
			[13 106] -> [0 2 5 25 37 43 59 70 85 89 98 99 106],
			[14 127] -> [0 4 6 20 35 52 59 77 78 86 89 99 122 127],
			[15 151] -> [0 4 20 30 57 59 62 76 100 111 123 136 144 145 151],
			[16 177] -> [0 1 4 11 26 32 56 68 76 115 117 134 150 163 168 177],
			[17 199] -> [0 5 7 17 52 56 67 80 81 100 122 138 159 165 168 191 199],
			[18 216] -> [0 2 10 22 53 56 82 83 89 98 130 148 153 167 188 192 205 216],
			[19 246] -> [0 1 6 25 32 72 100 108 120 130 153 169 187 190 204 231 233 242 246],
			[20 283] -> [0 1 8 11 68 77 94 116 121 156 158 179 194 208 212 228 240 253 259 283],
			[21 333] -> [0 2 24 56 77 82 83 95 129 144 179 186 195 255 265 285 293 296 310 329 333],
			[22 356] -> [0 1 9 14 43 70 106 122 124 128 159 179 204 223 253 263 270 291 330 341 353 356],
			[23 372] -> [0 3 7 17 61 66 91 99 114 159 171 199 200 226 235 246 277 316 329 348 350 366 372],
			[24 425] -> [0 9 33 37 38 97 122 129 140 142 152 191 205 208 252 278 286 326 332 353 368 384 403 425],
			[25 480] -> [0 12 29 39 72 91 146 157 160 161 166 191 207 214 258 290 316 354 372 394 396 431 459 467 480],
			[26 492] -> [0 1 33 83 104 110 124 163 185 200 203 249 251 258 314 318 343 356 386 430 440 456 464 475 487 492],
			[27 553] -> [0 3 15 41 66 95 97 106 142 152 220 221 225 242 295 330 338 354 382 388 402 415 486 504 523 546 553],
			[28 585] -> [0 3 15 41 66 95 97 106 142 152 220 221 225 242 295 330 338 354 382 388 402 415 486 504 523 546 553 585]
		];
		table.detectIfFoundIfNone { :each |
			each.key.at(1) = m
		} { :each |
			let r = each.value;
			r.isVector.if {
				[r]
			} {
				r
			}
		} {
			[m n].error('optimalGolombRulers: no such ruler')
		}
	}

	welchCostasArrayList { :n |
		n.isPrime.if {
			let r = n.primitiveRootList;
			r.collect { :g |
				1.toCollect(n - 1) { :i |
					g.powerMod(i, n)
				}
			}
		} {
			n.error('welchCostasArrayList: not prime')
		}
	}

	welchCostasMatrixList { :n |
		n.welchCostasArrayList.collect { :each |
			each.columnBinaryMatrix.normalArray
		}
	}

	welchCostasSparseArrayList { :n |
		n.welchCostasArrayList.collect(
			columnBinaryMatrix/1
		)
	}

}

+[Integer, @SmallInteger] {

	ellipticCurveOverFiniteField { :a :b :q |
		let p = UnivariatePolynomial([b, a, 0L, 1L]);
		let c = [];
		0L.to(q - 1L).collect { :x |
			let a = p.at(x);
			let l = legendreSymbol(a, q);
			(l = 0L).ifTrue {
				c.add!([x, 0L])
			};
			(l = 1L).ifTrue {
				let r = tonelliShanksAlgorithm(a, q);
				let s = q - r;
				let i = r.min(s);
				let j = r.max(s);
				c.add!([x, i]);
				c.add!([x, j])
			}
		};
		c
	}

}

+@ImplicitInteger {

	nextPrime { :self |
		self.floor.nextPrime
	}

	previousPrime { :self |
		self.ceiling.previousPrime
	}

}

+[Integer, @SmallInteger] {

	primeBounds { :n |
		(n.primeLowerBound -- n.primeUpperBound)
	}

	primeLowerBound { :n |
		[
			{ n > 2.0 } -> { n * (n.log + n.log.log - 1.5) }
		].which
	}

	primeUpperBound { :n |
		[
			{ n > 20.0 } -> { n * (n.log + n.log.log - 0.5) },
			{ n > 6.0 } -> { n * (n.log + n.log.log) },
			{ n > 4.0 } -> { n * (n.log + (2.0 * n.log.log)) }
		].which
	}

}

+[Integer, @SmallInteger] {

	primePiBounds { :x |
		(x.primePiLowerBound -- x.primePiUpperBound)
	}

	primePiLowerBound { :x |
		[
			{ x > 55.0 } -> { x / (x.log + 2.0) }
		].which
	}

	primePiUpperBound { :x |
		[
			{ x > 55.0 } -> { x / (x.log - 4.0) }
		].which
	}

}

+Integer {

	brentPollardAlgorithm { :self |
		self.uncheckedBrentPollardAlgorithm(2L ^ 20L)
	}

	uncheckedBrentPollardAlgorithm { :self :limit |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_limit);
		/* https://github.com/Yaffle/PollardsRho/blob/main/PollardsRho.js */
		const n = p1;
		const maxSteps = Number(p2);
		function gcd(a, b) {
			while (b !== 0n) {
				const r = a % b;
				a = b;
				b = r;
			}
			return a;
		}
		function f(x, c, n) {
			let y = (x * x) % n + c;
			y = y >= n ? y - n : y;
			return y;
		}
		function absDiff(a, b) {
			return a < b ? b - a : a - b;
		}
		function internal(n, x0, c, maxSteps) {
			let hare = x0;
			let i = 0;
			let power = 1;
			let product = 1n;
			let productStartHare = hare;
			let productStartStep = i;
			let cycleFound = false;
			while (i <= maxSteps) {
				const tortoise = hare;
				do {
					hare = f(hare, c, n);
					i += 1;
					if (i <= ((power * 3) >> 2)) {
						product = 1n;
						productStartHare = hare;
						productStartStep = i;
					} else {
						const d = absDiff(hare, tortoise);
						if (product === 1n) {
							product = d;
						} else {
							product = (product * d) % n;
						}
						if (i === power || i % 128 === 0 || cycleFound) {
							const factor = gcd(product, n);
							if (factor !== 1n) {
								if (factor !== n) {
									return factor;
								}
								if (cycleFound) {
									return n;
								}
								cycleFound = true;
								hare = productStartHare;
								i = productStartStep;
							}
							product = 1n;
							productStartHare = hare;
							productStartStep = i;
						}
					}
				} while (i !== power);
				power <<= 1;
			}
			return 0n;
		}
		const x0 = 2n;
		let c = 0n;
		let g = n;
		do {
			c += 1n;
			if (c > n) {
				return 0n;
			}
			g = internal(n, x0, c, maxSteps);
		} while (g === n);
		return g;
		>
	}

}

+[Integer, @SmallInteger] {

	isLucasProbablePrime { :n :d |
		let p = 1L;
		let q = (1L - d) // 4L;
		let u = 0L;
		let v = 2L;
		let u2 = 1L;
		let v2 = 1L;
		let q2 = 2L * q;
		let bits = [];
		let t = (n + 1L) // 2L;
		let h = 1L;
		{
			t > 0L
		}.whileTrue {
			bits.add!(t % 2L);
			t := t // 2L
		};
		{
			h <= bits.size
		}.whileTrue {
			u2 := (u2 * v2) % n;
			v2 := ((v2 * v2) - q2) % n;
			(bits[h] = 1L).ifTrue {
				let uOld = u;
				u := (u2 * v) + (u * v2);
				(u % 2L = 0L).ifFalse {
					u := u + n
				};
				u := (u // 2L) % n;
				v := (v2 * v) + (u2 * uOld * d);
				(v % 2L = 0L).ifFalse {
					v := v + n
				};
				v := (v // 2L) % n
			};
			(h < bits.size).ifTrue {
				q := (q * q) % n;
				q2 := q + q
			};
			h := h + 1L
		};
		u = 0L
	}

	isLucasProbablePrime { :n |
		(
			n < 2L | {
				n.isEven
			}
		).if {
			false
		} {
			let d = n.selfridgeMethodA;
			isLucasProbablePrime(n, d)
		}
	}

	selfridgeMethodA { :n |
		withReturn { :return/1 |
			let d = 5L;
			n.isPerfectSquare.ifTrue {
				0L.return
			};
			1L.toDo(1000L) { :i |
				let js = d.jacobiSymbol(n);
				(
					js = 0L & {
						d.abs != n
					}
				).ifTrue {
					0L.return
				};
				(js = -1L).ifTrue {
					d.return
				};
				d := (d < 0L).if { 2L - d } { 0L - (d + 2L) }
			};
			0L
		}
	}

}

+List {

	factoredInteger { :self |
		self.isPrimeFactorization.if {
			self.product { :each |
				let [p, e] = each;
				e.isNegative.if {
					Fraction(p, 1) ^ e
				} {
					p ^ e
				}
			}
		} {
			self.error('Not prime factorization')
		}
	}

	isPrimeFactorization { :self |
		let [m, n] = self.shape;
		n = 2 & {
			self.allSatisfy { :each |
				let [p, e] = each;
				p.isPrime & {
					e.isIntegerValuedNumber
				}
			}
		}
	}

}

+Float {

	isStrongProbablePrime { :n :b |
		let d = n - 1.0;
		let s = 0.0;
		{
			d.bitAnd(1.0) = 0.0
		}.whileTrue {
			s := s + 1.0;
			d := d.bitShiftRightUnsigned(1.0) /* I32 */
		};
		withReturn { :return/1 |
			let x = powerMod(b, d, n);
			(
				x = 1.0 | {
					x = (n - 1.0)
				}
			).ifTrue {
				true.return
			};
			1.0.toDo(s - 1.0) { :r |
				x := (x * x) % n;
				(x = 1.0).if {
					false.return
				} {
					(x = (n - 1.0)).ifTrue {
						true.return
					}
				}
			};
			false
		}
	}

	isStrongProbablePrime { :n |
		n.isStrongProbablePrime(2.0)
	}

}
