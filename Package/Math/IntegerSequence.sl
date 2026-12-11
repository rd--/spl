+[Integer, @SmallInteger] {

	decimalSelvageNumber { :k :d |
		k.caseOf(
			[
				1L -> { [1L 2L 3L] },
				2L -> { [2L 4L 7L] },
				3L -> { [2L 5L 7L] },
				4L -> { [3L 7L 1L] },
				5L -> { [4L 9L 4L] },
				6L -> { [5L 0L 5L] }
			]
		).decimalSelvageNumber(d)
	}

	mahonianNumber { :n :k |
		[1L .. n].permutations.count { :p |
			p.majorIndex = k
		}
	}

	mahonianNumbers { :r |
		1L.toCollect(r) { :n |
			let m = (n - 1L).triangularNumber;
			0L.toCollect(m) { :k |
				mahonianNumber(n, k)
			}
		}
	}

	noergaardInfinityNumber { :n |
		let w = n.integerDigits(2L);
		let a = 1L;
		let b = 0L;
		1L.toDo(w.size) { :i |
			(w[i] = 0L).if {
				b := b * -1L
			} {
				b := b + 1L
			}
		};
		b.clearZeroSignBit
	}

	tchoukaillonNumbers { :self |
		0L.toCollect(self - 1L) { :n |
			let x = 1L;
			x.toDo(n) { :p |
				let a = n + 2L - p;
				let b = n + 1L - p;
				let c = (a * x / b).ceiling;
				x := c
			};
			x - 1L
		}
	}

}

+Float {

	kimberlingFractalSequence { :r :k |
		1L.toCollect(k) { :n |
			let x = (Range(1L, n) * r).fractionalPart;
			let y = x.sort;
			y.collect { :z |
				x.indexOf(z)
			}
		}
	}

}

+[Float, Integer] {

	harmonicNumber { :n :r |
		let one = n.one;
		one.to(n).sum { :i |
			one / (i ^ r)
		}
	}

	harmonicNumber { :n |
		n.harmonicNumber(1L)
	}

	kroneckerSequence { :alpha :n |
		(0L.to(n - 1L) * alpha) % 1L
	}

	kroneckerSequence { :alpha :n :k0 |
		let s = List(n, nil);
		s[1L] := k0;
		2L.toDo(n) { :i |
			s[i] := (s[i - 1L] + alpha) % 1L
		};
		s
	}

}

+[Float, Fraction, Integer] {

	cantorStaircase { :x :n |
		let f = { :x :n |
			(n = 0L).if {
				x
			} {
				let y = 3L * x;
				(y < 1L).if {
					f(y, n - 1L) / 2L
				} {
					(y < 2).if {
						1/2
					} {
						1/2 + (f(y - 2L, n - 1L) / 2L)
					}
				}
			}
		};
		f(x, n)
	}

	cantorStaircase { :x |
		x.cantorStaircase(12L)
	}

}

+[Integer, @SmallInteger] {

	aliquotSequence { :n :k |
		let a = n;
		let b = a.aliquotSum;
		let r = [a];
		let i = 1L;
		{
			i < k & {
				b != n & {
					r.includes(b).not & {
						a > 1L
					}
				}
			}
		}.whileTrue {
			r.add!(b);
			i := i + 1L;
			a := b;
			(a > 0L).ifTrue {
				b := a.aliquotSum
			}
		};
		r
	}

	aliquotSequence { :n |
		aliquotSequence(n, 21L)
	}

	arshonsSequence { :n :i IntegerVector |
		let oddRules = IntegerMap[
			[1L, [1L, 2L, 3L]],
			[2L, [2L, 3L, 1L]],
			[3L, [3L, 1L, 2L]]
		];
		let evenRules = oddRules.collect(reverse/1);
		{ :w |
			let k = w.size;
			1L.toCollect(k) { :n |
				let e = w[n];
				n.isOdd.if {
					oddRules.at(e)
				} {
					evenRules.at(e)
				}
			}.catenate
		}.iterate(i, n - 1L)
	}

	arshonsSequence { :n |
		n.arshonsSequence([1L])
	}

	baumSweetSequence { :n |
		let a/1 = { :i |
			(i < 2L).if {
				1L
			} {
				let k = i;
				{
					(k % 4L) = 0L
				}.whileTrue {
					k := k // 4L
				};
				k.isOdd.if {
					a((k - 1L) // 2L)
				} {
					0L
				}
			}
		}.memoize(true);
		0L.toCollect(n - 1L, a/1)
	}

	beattySequence { :n :theta |
		(1L.to(n) * theta).floor
	}

	bernoulliNumber { :k |
		(k + 1L).bernoulliSequence.last
	}

	bernoulliSequence { :k |
		let a = List(k, nil);
		let b = List(k, nil);
		0L.toDo(k - 1L) { :n |
			a[n + 1L] := Fraction(1L, n + 1L);
			n.toByDo(1L, -1L) { :j |
				a[j] := j * (a[j] - a[j + 1L])
			};
			b[n + 1L] := a[1L]
		};
		(k > 1L).ifTrue {
			b[2L] := -1/2
		};
		b
	}

	butcherTreeCount { :self |
		let a = Map { :n |
			(n < 2L).if {
				n
			} {
				Range(1L, n - 1L).sum { :m |
					Range(1L, (n - 1L) / m).sum { :k |
						m * a[m] * a[n - (k * m)]
					}
				} // (n - 1L)
			}
		};
		a[1L .. self]
	}

	calkinWilfSequence { :self |
		let answer = List(self, nil);
		answer[1] := 1/1;
		2L.toDo(self) { :i |
			let p = answer[i - 1L];
			let t = p.floor * 2L - p + 1L;
			answer[i] := 1L / t
		};
		answer
	}

	cantorNumbers { :self |
		let answer = [];
		let n = 0L;
		{
			answer.size < self
		}.whileTrue {
			(n.digitCount(3L, 1L) = 0L).ifTrue {
				answer.add!(n)
			};
			n := n + 1L
		};
		answer
	}

	champernowneSequence { :b :n |
		let answer = [];
		let i = 0;
		{ answer.size < n }.whileTrue {
			answer.addAll!(i.integerDigits(b));
			i := i + 1L
		};
		answer.take(n)
	}

	collatzFunction { :n |
		n.isEven.if {
			n // 2L
		} {
			(n * 3L + 1L) // 2L
		}
	}

	collatzMap { :n |
		n.isEven.if {
			n // 2L
		} {
			n * 3L + 1L
		}
	}

	collatzSequence { :z :p |
		let q = (p - 1L).primesUpTo;
		let a = [z];
		let e = nil;
		{ :break/0 |
			let x = z * p + 1L;
			let y = x.divideOutAll(q);
			y.do { :i |
				a.includes(i).if {
					e := i;
					break()
				} {
					a.add!(i)
				}
			};
			z := y.last
		}.repeatForeverWithBreak;
		[a, e]
	}

	collatzSequence { :z :p :k |
		k.caseOf(
			[
				'Direct' -> {
					let q = p.previousPrime;
					{ :n |
						(p * n + 1L)
						.primeFactors
						.select { :x |
							x > q
						}.product
					}.nestListDistinct(z)
				},
				'Indirect' -> {
					collatzSequence(z, p)
				}
			]
		)
	}

	collatzSequence { :self |
		{ :n |
			n.isOdd.if {
				3L * n + 1L
			} {
				n // 2L
			}
		}.nestWhileList(self) { :n |
			n > 1L
		}
	}

	collatzTerrasSequence { :self |
		collatzFunction/1
		.nestWhileList(self) { :x |
			x > 1L
		}
	}

	collatzTerrasTree { :depth :x |
		depth.unfoldTree(x) { :y |
			(y % 3L = 2L).if {
				[(2L * y - 1L) // 3L, 2L * y]
			} {
				[2L * y]
			}
		}
	}

	connellSequence { :self |
		0L.toCollect(self - 1L) { :n |
			2L * 1L.to(n + 1L) + (n ^ 2L) - 1L
		}
	}

	conwayASequence { :self |
		let a = Map { :n |
			(n <= 2).if {
				1
			} {
				a[a[n - 1]] + a[n - a[n - 1]]
			}
		};
		a[1 .. self]
	}

	doudnaSequence { :n |
		0.toCollect(n - 1, doudnaSequenceFunction/1)
	}

	doudnaSequenceFunction { :n |
		let a = n.integerDigits(2);
		let b = a.reverse;
		let c = b.indicesOf(1);
		let d = 1.to(n.digitCount(2, 1));
		let e = c - d + 1;
		e.prime.product
	}

	ehrenfeuchtMycielskiSequence { :n |
		let a = system.oeisBFileData.at('A038219');
		let k = a.size;
		(n < k).if {
			a.first(n).L
		} {
			n.error('ehrenfeuchtMycielskiSequence')
		}
	}

	ekgSequence { :n :i |
		i.leastExcludedSequence(n) { :a :n :m |
			m.gcd(a[n - 1L]) != 1L
		}
	}

	ekgSequence { :n |
		let l = [1L 2L];
		let i = 2L;
		{
			i < n
		}.whileTrue {
			let k = 3L;
			{
				gcd(l[i], k) = 1L | {
					l.includes(k)
				}
			}.whileTrue {
				k := k + 1L
			};
			l.add!(k);
			i := i + 1L
		};
		l
	}

	entringerNumber { :n :k |
		(n + 1).entringerTriangle.last.at(k + 1)
	}

	entringerTriangle { :self |
		let f/2 = { :n :k |
			k.isZero.if {
				n.isZero.boole
			} {
				f(n, k - 1L) + f(n - 1L, n - k)
			}
		}.memoize(true);
		0L.to(self - 1L).triangularArray(f/2)
	}

	erdosSelfridgeFunction { :n |
		let m = n + 2L;
		{
			let z = factorInteger(binomial(m, n));
			z[1][1] <= n
		}.whileTrue {
			m := m + 1L
		};
		m
	}

	eulerUpDownNumber { :n |
		n.isEven.if {
			n.eulerNumber.abs
		} {
			let a = n + 1;
			let b = 2 ^ a;
			let c = a.bernoulliNumber;
			let d = b * (b - 1) * c;
			(d // a).abs
		}
	}

	fareySequence { :n |
		let answer = [];
		n.fareySequenceDo { :each |
			answer.add!(each)
		};
		answer
	}

	fareySequenceDo { :n :visit/1 |
		let [a, b, c, d] = [0, 1, 1, n];
		visit(Fraction(a, b));
		{
			c <= n
		}.whileTrue {
			let k = (n + b) // d;
			[a, b, c, d] := [c, d, k * c - a, k * d - b];
			visit(Fraction(a, b))
		}
	}

	finesSequence { :self |
		0L.toCollect(self) { :n |
			0L.to(n).collect { :m |
				(-1L ^ (m + n))
				*
				((n + m).! / n.! / m.!)
				*
				((n - m + 1) / (n + 1))
			}.sum.Integer
		}
	}

	genocchiNumber { :n |
		let b = n.bernoulliNumber;
		2L * (1L - (2L ^ n)) * b
	}

	gijswijtsSequence { :n |
		let k = { :s |
			let z = 1;
			withReturn { :return/1 |
				1.toDo(s.size) { :m |
					let i = 1;
					let y = s.last(m);
					let kk = s.size // m;
					(kk <= z).ifTrue {
						z.return
					};
					{
						let k = s.size;
						let a = k - ((i + 1) * m) + 1;
						let b = k - (i * m);
						(i * m < k) & { s.copyFromTo(a, b) = y }
					}.whileTrue {
						i := i + 1
					};
					z := max(z, i)
				};
				nil
			}
		};
		let answer = [1];
		2.toDo(n) { :i |
			answer.add!(k(answer))
		};
		answer
	}

	goebelsSequence { :m |
		let a = List(m, nil);
		0L.toDo(m - 1L) { :n |
			a[n + 1L] := (n < 2L).if {
				1L
			} {
				0L.to(n - 1L).sum { :k |
					a[k + 1L] ^ 2L
				} // (n - 1L)
			}
		};
		a
	}

	golombsSequence { :n |
		let a = List(n, 1L);
		2L.toDo(n) { :i |
			a[i] := 1L + a[i - a[a[i - 1L]]]
		};
		a
	}

	gouldsNumber { :self |
		2L ^ self.hammingWeight
	}

	gouldsSequence { :k |
		0L.to(k - 1L).collect(
			gouldsNumber/1
		)
	}

	grahlSequence { :self |
		let answer = [];
		0.toDo(self - 1L) { :n |
			let i = 1L;
			let j = 1L;
			let b = IdentitySet();
			{
				n - (2L * i) >= 0L
			}.whileTrue {
				let x = answer[n - (2L * i) + 1L];
				let y = answer[n - i + 1L];
				let z = (y * 2L) - x;
				b.include!(z);
				i := i + 1L;
				{
					b.includes(j)
				}.whileTrue {
					b.remove!(j);
					j := j + 1L
				}
			};
			answer.add!(j)
		};
		answer
	}

	grahlSequence { :self :kind |
		kind.caseOf(
			[
				'Stanley' -> { self.grahlSequenceStanely },
				'Grahl' -> { self.grahlSequence }
			]
		)
	}

	grahlSequenceStanely { :self |
		let answer = [];
		0L.toDo(self - 1L) { :n |
			let i = 1L;
			let j = 1L;
			let b = IdentitySet();
			{
				n - (2L * i) >= 0L
			}.whileTrue {
				let x = answer[n - (2L * i) + 1L];
				let y = answer[n - i + 1L];
				let z = (y * 2L) - x;
				i := i + 1L;
				(
					x <= y & {
						y <= z
					}
				).ifTrue {
					b.include!(z);
					{ b.includes(j) }.whileTrue {
						j := j + 1L
					}
				}
			};
			answer.add!(j)
		};
		answer
	}

	hammersleyPointSet { :d :n |
		(d = 2).if {
			1.to(n).collect { :i |
				[i.vanDerCorputNumber(2), Fraction(i, n)]
			}
		} {
			d.unimplementedCase('hammersleyPointSet')
		}
	}

	harmoniousNumber { :d :n |
		let x = 2L;
		n.timesRepeat {
			x := (1L + x) ^ (1L / (d + 1L))
		};
		x
	}

	harmoniousNumber { :d |
		d.harmoniousNumber(25L)
	}

	hofstadterQSequence { :self |
		let f/1 = { :n |
			(n <= 2L).if {
				1L
			} {
				f(n - f(n - 1L)) + f(n - f(n - 2L))
			}
		}.memoize(true);
		1.to(self).collect(f/1)
	}

	inventorySequence { :terms |
		let number = 0L;
		let answer = [0L];
		let inventory = Multiset([0L], ==);
		2L.toDo(terms) { :n |
			let count = inventory.occurrencesOf(number);
			number := (count = 0L).if {
				0L
			} {
				number + 1L
			};
			answer.add!(count);
			inventory.add!(count)
		};
		answer
	}

	isHarshadNumber { :self :base |
		self.divisible(
			self.integerDigits(base).sum
		)
	}

	isHarshadNumber { :self |
		self.isHarshadNumber(10)
	}

	isPoliteNumber { :self |
		self.isPositive & {
			self.isPowerOfTwo.not
		}
	}

	isPracticalNumber { :n |
		let product = 1;
		(
			n < 1 | {
				n > 1 & {
					n.isOdd
				}
			}
		).if {
			false
		} {
			(n = 1).if {
				true
			} {
				let factors = factorInteger(n);
				let [p, e] = factors.transpose;
				let i = 1;
				let ok = true;
				{
					ok & {
						i <= p.size
					}
				}.whileTrue {
					(p[i] > (1 + divisorSigma(1, product))).if {
						ok := false
					} {
						product := product * (p[i] ^ e[i]);
						i := i + 1
					}
				};
				ok
			}
		}
	}

	isPureCollatzNumber { :n |
		(n != 2) & {
			let m = n - 1;
			0.to(m).noneSatisfy { :i |
				i.collatzSequence.includes(n)
			}
		}
	}

	jacobsthalNumber { :n |
		((2 ^ n) - (-1 ^ n)) / 3
	}

	josephusProblem { :n :k |
		(k = 2).if {
			fromDigits(rotateLeft(integerDigits(n, 2), 1), 2)
		} {
			(n <= 1).if {
				n
			} {
				let m = mod(josephusProblem(n - 1, k) + k, n);
				(m != 0).if {
					m
				} {
					n
				}
			}
		}
	}

	josephusSequence { :n :k |
		let z = [];
		{ :x |
			let y = x.rotateLeft(k);
			z.add!(y.removeLast!);
			y
		}.iterate([1 .. n], n);
		z
	}

	jugglerMap { :n |
		n.isIntegerValuedNumber.if {
			n.isEven.if {
				n.isqrt
			} {
				let m = n.cube;
				m.isqrt
			}
		} {
			n.error('jugglerMap: not small integer')
		}
	}

	jugglerSequence { :self |
		(self < 1).if {
			[]
		} {
			let n = self;
			let a = [n];
			{ n != 1 }.whileTrue {
				n := n.jugglerMap;
				n.isFinite.ifFalse {
					self.error('jugglerSequence: not finite', [n])
				};
				a.add!(n)
			};
			a
		}
	}

	kaprekarMap { :self :base :fixedLength |
		let d = self.integerDigits(base);
		fixedLength.ifNotNil {
			d := d.padLeft([fixedLength], 0L)
		};
		d.sort(isGreater/2).fromDigits(base) - d.sort(isLess/2).fromDigits(base)
	}

	kaprekarMap { :self :base |
		self.kaprekarMap(base, nil)
	}

	kaprekarMap { :self |
		self.kaprekarMap(10L)
	}

	kaprekarSequence { :self :base :fixedLength |
		let answer = [];
		{
			answer.includes(self)
		}.whileFalse {
			answer.add!(self);
			self := self.kaprekarMap(base, fixedLength)
		};
		answer
	}

	kaprekarSequence { :self :base |
		self.kaprekarSequence(base, nil)
	}

	kaprekarSequence { :self |
		self.kaprekarSequence(10L, nil)
	}

	kolakoskiSequence { :n |
		let a = [1L 2L 2L];
		[3L .. n].injectInto(a) { :i :j |
			i ++ List(i[j], mod(j, 2L, 1L))
		}.take(n)
	}

	kolakoskiSequence { :k :s |
		let n = s.size;
		let a = [];
		let i = 1L;
		{
			a.size < k
		}.whileTrue {
			let j = (i - 1L) % n + 1L;
			let u = (i > a.size).if { s } { a };
			let m = u[i];
			a := a ++ List(m, s[j]);
			i := i + 1L
		};
		(a.size = k).if {
			a
		} {
			a.take(k)
		}
	}

	lookAndSay { :n :b |
		n.integerDigits(b)
		.split(isEqual/2)
		.collectCatenate { :x |
			[x.size, x.first]
		}
	}

	lookAndSay { :n |
		n.lookAndSay(10L)
	}

	lookAndSaySequence { :m :k |
		k.caseOf(
			[
				'A' -> {
					{ :n |
						n.split(isEqual/2)
						.collectCatenate { :x |
							[x.size, x.first]
						}
					}.nestList([1L], m - 1L)
				},
				'LS' -> {
					0L.to(m - 1L).collect(lookAndSay/1)
				}
			]
		)
	}

	mallowsSequence { :n |
		let a = List(n, 1);
		3.toDo(n) { :i |
			a[i] := a[a[i - 2]] + a[i - a[i - 2]]
		};
		a
	}

	mersennePrimeExponent { :self |
		Integer[
			2 3 5 7 13 17 19 31 61 89
			107 127 521 607 1279 2203 2281 3217 4253 4423
			9689 9941 11213 19937 21701 23209 44497 86243 110503 132049
			216091 756839 859433 1257787 1398269 2976221 3021377 6972593 13466917 20996011
			24036583 25964951 30402457 32582657 37156667 42643801 43112609 57885161 74207281 77232917
		].at(self)
	}

	moserDeBruijnSequence { :self |
		0L.toCollect(self - 1L) { :n |
			n.integerDigits(2L).riffle([0L]).fromDigits(2L)
		}
	}

	motzkinNumber { :k |
		k.motzkinSequence.last
	}

	motzkinSequence { :k |
		let s = [1L, 1L];
		2L.toDo(k - 1L) { :n |
			let a = ((2L * n) + 1L) / (n + 2L);
			let b = ((3L * n) - 3L) / (n + 2L);
			let c = (a * s[n]) + (b * s[n - 1L]);
			s.add!(
				Integer(c)
			)
		};
		s
	}

	narayanaSequence { :self |
		let answer = [1L 1L 1L];
		4L.toDo(self) { :i |
			answer.add!(answer[i - 1L] + answer[i - 3L])
		};
		answer
	}

	noergaardInfinitySequence { :self :variant |
		variant.caseOf(
			[
				'A' -> {
					let f/1 = { :n |
						[
							{ n = 0L } -> { 0L },
							{ n % 2L = 0L } -> { 0L - f(n // 2L) },
							{ n % 2L = 1L } -> { f((n - 1L) // 2L) + 1L }
						].which
					}.memoize(true);
					0L.toCollect(self - 1L, f/1)
				},
				'B' -> {
					let f/1 = { :n |
						[
							{ n = 0L } ->  { 0L },
							{ n % 3L = 0L } -> { 0L - f(n // 3L) },
							{ n % 3L = 1L } -> { f(n // 3L) - 2L },
							{ n % 3L = 2L } -> { f(n // 3L) - 1L }
						].which
					}.memoize(true);
					0L.toCollect(self - 1L, f/1)
				},
				'C' -> {
					let f/1 = { :n |
						[
							{ n = 0L } ->  { 0L },
							{ n % 3 = 0L } -> { 0L - f(n // 3L) },
							{ n % 3 = 1L } -> { f(n // 3L) - 3L },
							{ n % 3 = 2L } -> { -2L - f(n // 3L) }
						].which
					}.memoize(true);
					0L.toCollect(self - 1L, f/1)
				},
				'Z' -> {
					let f/1 = { :n |
						[
							{ n = 0L } ->  { 0L },
							{ n % 4 = 0L } -> { f(n // 4L) },
							{ n % 4 = 1L } -> { f(n // 4L) - 2L },
							{ n % 4 = 2L } -> { -1L - f(n // 4L) },
							{ n % 4 = 3L } -> { 2L + f(n // 4L) }
						].which
					}.memoize(true);
					0L.toCollect(self - 1L, f/1)
				}
			]
		)
	}

	noergaardInfinitySequence { :self |
		self.noergaardInfinitySequence('A')
	}

	noergaardRhythmicInfinitySystem { :n |
		let z = [3L];
		1L.toDo(n - 1L) { :i |
			z.add!(
				(
					i.integerDigits(2L)
					.split(isEqual/2)
					.size + 4L
				).fibonacci
			)
		};
		z
	}

	padovanSequence { :self :initial |
		let answer = initial.copy;
		4L.toDo(self) { :i |
			answer.add!(answer[i - 2L] + answer[i - 3L])
		};
		answer
	}

	padovanSequence { :self |
		self.padovanSequence([1L 1L 1L])
	}

	periodDoublingSequence { :n |
		let k = n.log(2L).ceiling;
		[
			0L -> [0L 1L],
			1L -> [0L 0L]
		].substitutionSystem([0L 1L], k)
		.last
		.first(n)
	}

	perrinSequence { :self |
		self.padovanSequence([3L 0L 2L])
	}

	pinnDSequence { :self |
		let a = Map { :n |
			(n < 3L).if {
				1L
			} {
				a[a[n - 1L]] + a[n - a[n - 2L] - 1L]
			}
		};
		a[1L .. self]
	}

	politeness { :n |
		(n.divisors.count(isOdd/1) - 1L).max(0L)
	}

	rationalUnrank { :n :m |
		m.caseOf(
			[
				'Canonical' -> {
					Fraction(
						n.oeisA020652,
						n.oeisA020653
					)
				},
				'CalkinWilf' -> {
					Fraction(
						n.sternBrocotNumber,
						(n + 1L).sternBrocotNumber
					)
				}
			]
		)
	}

	recamanSequence { :self |
		let answer = List(self, 0L);
		let seen = Set([0L], ==);
		1L.toDo(self - 1L) { :n |
			let nextItem = answer[n] - n;
			(
				(nextItem <= 0L) | {
					seen.includes(nextItem)
				}
			).ifTrue {
				nextItem := answer[n] + n
			};
			answer[n + 1L] := nextItem;
			seen.include!(nextItem)
		};
		answer
	}

	regularPaperfoldingSequence { :self |
		0L.toCollect(self - 1L) { :n |
			let a = n + 1L;
			let b = 2L ^ integerExponent(a, 2L);
			let c = ((a / b) - 1L) / 2L;
			c.isEven.boole
		}
	}

	repunit { :n :b |
		(b ^ n - 1L) / (b - 1L)
	}

	rowlandsSequence { :k :m :f/2 |
		{ :a :n |
			a[n - 1L] + f(a[n - 1L], n)
		}.recurrenceTable([k], m)
	}

	rowlandsSequence { :k :m |
		rowlandsSequence(k, m, gcd/2)
	}

	schroderNumber { :k |
		k.schroderSequence.last
	}

	schroderSequence { :k |
		let s = [1L, 2L];
		2L.toDo(k - 1L) { :n |
			let a = ((6L * n) - 3L) / (n + 1L);
			let b = (n - 2L) / (n + 1L);
			let c = (a * s[n]) - (b * s[n - 1]);
			s.add!(Integer(c))
		};
		s
	}

	seidelEntringerArnoldTriangle { :self |
		let answer = self.entringerTriangle;
		2L.toByDo(self, 2L) { :i |
			answer[i].reverse!
		};
		answer
	}

	seidelTriangle { :m |
		let t/2 = { :n :k |
			(
				n = 1L & {
					k = 1L
				}
			).if {
				1L
			} {
				(
					1L <= k & {
						k <= ((n + 1L) // 2L)
					}
				).if {
					n.isEven.if {
						Range(k, m).sum { :i |
							t(n - 1L, i)
						}
					} {
						Range(1L, k).sum { :i |
							t(n - 1L, i)
						}
					}
				} {
					0L
				}
			}
		}.memoize(true);
		1L.toCollect(m) { :n |
			1L.toCollect((n + 1L) // 2L) { :k |
				t(n, k)
			}
		}
	}

	selfCountingNumber { :n |
		(0.5 + (2L * n).sqrt).floor
	}

	selfCountingSequence { :k |
		1L.toCollect(k, selfCountingNumber/1)
	}

	somosSequence { :k :m |
		let a = List(m, nil);
		0L.toDo(m - 1L) { :n |
			a[n + 1L] := (n < k).if {
				1L
			} {
				1L.to((k / 2L).floor).sum { :j |
					a[n - j + 1L] * a[n - (k - j) + 1L]
				} / a[n - k + 1L]
			}
		};
		a
	}

	sortingNumber { :n |
		let m = n.log(2).ceiling;
		(n * m) - (2 ^ m) + 1
	}

	stanleySequence { :self |
		let answer = [];
		let n = 0;
		{ answer.size < self }.whileTrue {
			(n.digitCount(3, 2) = 0).ifTrue {
				answer.add!(n)
			};
			n := n + 1
		};
		answer
	}

	sternBrocotNumber { :self |
		let f/1 = { :n |
			(n < 2L).if {
				n
			} {
				n.isEven.if {
					f(n // 2L)
				} {
					let m = (n - 1L) // 2L;
					f(m) + f(m + 1L)
				}
			}
		}.memoize(true);
		f(self)
	}

	sternBrocotSequence { :n |
		let answer = [0 1 1];
		let index = 3;
		{
			answer.size < n
		}.whileTrue {
			let c = answer[index];
			answer.add!(c + answer[index - 1]);
			answer.add!(c);
			index := index + 1
		};
		(answer.size > n).ifTrue {
			answer.removeLast!(answer.size - n)
		};
		answer
	}

	sternsDiatomicArray { :n :k |
		(k = 'C').if {
			let a = n.sternsDiatomicArray('B');
			a.do { :r |
				r.removeLast!
			};
			a
		} {
			let i = k.caseOf(
				[
					'A' -> { [1L 1L] },
					'B' -> { [1L 0L] },
					'D' -> { [0L 1L] }
				]
			);
			{ :x |
				x.riffle(
					x.partition(2, 1)
					.collect(sum/1)
				)
			}.nestList(i, n - 1)
		}
	}

	sternsDiatomicArray { :n |
		n.sternsDiatomicArray('A')
	}

	sylvestersSequence { :n |
		{ :x |
			(x ^ 2L) - x + 1L
		}.nestList(2L, n - 1L)
	}

	szekeresSequence { :self |
		0L.toCollect(self - 1L) { :n |
			fromDigits(integerDigits(n, 2L), 3L) + 1L
		}
	}

	thueMorse { :index |
		index.digitCount(2L, 1L) % 2L
	}

	thueMorseSequence { :k |
		(k <= 0L).if {
			[]
		} {
			let answer = List(k, nil);
			let i = 2L;
			let iMax = 1L;
			answer[1L] := 0L;
			{
				i <= k
			}.whileTrue {
				{
					i <= k & {
						i <= (2L * iMax)
					}
				}.whileTrue {
					answer[i] := 1L - answer[i - iMax];
					i := i + 1L
				};
				iMax := iMax * 2L
			};
			answer
		}
	}

	toothpickSequence { :self |
		let a/1 = { :n |
			(n = 0L).if {
				0L
			} {
				let m = 2L ^ (n.integerDigits(2L).size - 1L);
				let k = (2L * (m ^ 2L) + 1L) // 3L;
				(n = m).if {
					k
				} {
					k + (2L * a(n - m)) + a(n - m + 1L) - 1L
				}
			}
		}.memoize(true);
		0L.toCollect(self - 1L, a/1)
	}

	ulamSequence { :self :initialTerms |
		let isUlam = { :n :h :u :r |
			(h = 2).if {
				false
			} {
				let hu = u[1];
				let hr = r[1];
				(hr <= hu).if {
					h = 1
				} {
					(hr + hu > n).if {
						r.removeFirst!
					} {
						(hr + hu < n).if {
							u.removeFirst!
						} {
							h := h + 1;
							r.removeFirst!;
							u.removeFirst!
						}
					};
					isUlam(n, h, u, r)
				}
			}
		};
		let u = initialTerms;
		let r = initialTerms.reverse;
		let n = 2;
		{
			u.size < self
		}.whileTrue {
			n := n + 1;
			isUlam(n, 0, u.copy, r.copy).ifTrue {
				u.addLast!(n);
				r.addFirst!(n)
			}
		};
		u
	}

	ulamSequence { :self |
		self.ulamSequence([1, 2])
	}

	ulamSequenceUpTo { :n |
		let v = List(n, 0);
		let u = [];
		v[1] := v[2] := 1;
		1.toDo(n) { :i |
			(v[i] = 1).ifTrue {
				let j = 1;
				let k = u.size;
				let m = nil;
				{
					j <= k & {
						m := i + u[j];
						m <= n
					}
				}.whileTrue {
					v[m] := v[m] + 1;
					j := j + 1
				};
				u.add!(i)
			}
		};
		u
	}

	vanDerCorputNumber { :n :base |
		let p = 0L;
		let q = 1L;
		let nn = n;
		{
			nn = 0L
		}.whileFalse {
			p := (p * base) + (nn % base);
			q := q * base;
			nn := nn // base
		};
		Fraction(p, q)
	}

	vanDerLaanSequence { :self |
		self.padovanSequence([1L 0L 1L])
	}

	vanEckSequence { :n :l |
		let a = l.copy;
		2L.toDo(n - 1L) { :i |
			let k = Range(1L, i - 1L).findLast { :m |
				a[i] = a[m]
			};
			a.add!(
				(k = 0L).if { 0L } { i - k }
			)
		};
		a
	}

	vanEckSequence { :n |
		n.vanEckSequence([0L 0L])
	}

	yellowstonePermutation { :n |
		let l = [1L 2L 3L];
		let i = 3L;
		{
			i < n
		}.whileTrue {
			let k = 4L;
			{
				gcd(l[i - 1L], k) = 1L | {
					gcd(l[i], k) > 1L | {
						l.includes(k)
					}
				}
			}.whileTrue {
				k := k + 1L
			};
			l.add!(k);
			i := i + 1L
		};
		l
	}

}

+List {

	decimalSelvageNumber { :z :d |
		let n0 = 3L;
		let a = List(d, 0L);
		a[1] := z[1];
		a[2] := z[2];
		a[3] := z[3];
		(n0 + 1L).toDo(d) { :n |
			a[n] := (
				10L * n * 1L.to(n).sum { :k |
					a[k] / (10L ^ k)
				}
			).floor % 10L
		};
		a
	}

	haltonSequence { :self :k |
		self.collect { :b |
			1L.to(k).vanDerCorputNumber(b)
		}.transpose
	}

	integerSequenceCompress { :a |
		let b = a.deleteDuplicates(==).sort!;
		let k = b.size;
		let l = b.min;
		let m = Map(
			[
				b,
				[l .. l + k - 1L]
			].transpose
		);
		a.collect { :i |
			m.at(i)
		}
	}

	integerSequenceNormalize { :a |
		let b = a.deleteDuplicates(==);
		a.collect { :i |
			b.indexOf(i)
		}
	}

	kroneckerSequence { :alpha :n :k0 |
		alpha.collect { :each |
			each.kroneckerSequence(n, k0)
		}.transpose
	}

	kroneckerSequence { :alpha :n |
		alpha.collect { :each |
			each.kroneckerSequence(n)
		}.transpose
	}

	locallyCatenativeSequence { :w :i :n :fList |
		let u = w.copy;
		let k = i.size;
		n.timesRepeat {
			let j = u.size;
			u.add!(
				1.toCollect(k) { :m |
					let f/1 = fList[m];
					f(u[j - i[m] + 1])
				}.catenate
			)
		};
		u
	}

	locallyCatenativeSequence { :w :i :n |
		locallyCatenativeSequence(w, i, n, List(w.size, identity/1))
	}

	stanleySequence { :s1 :m :mmm |
		/* https://oeis.org/A185256 */
		let t1 = s1.size;
		let s2 = List(t1 + m, s1).flatten;
		let chvec = List(mmm + 1, 0);
		let swi = nil;
		1.toDo(t1) { :i |
			chvec[s2[i] + 1] := 1
		};
		(t1 + 1).toDo(t1 + m) { :n |
			(s2[n - 1] + 1).toDoWithBreak(mmm) { :i :break/0 |
				swi := -1;
				1.toDoWithBreak(n - 2) { :j :break/0 |
					let p = s2[n - j];
					let k = 2 * p - i;
					(k < 0).ifTrue {
						break()
					};
					(
						k <= mmm & {
							chvec[k + 1] = 1
						}
					).ifTrue {
						swi := 1;
						break()
					}
				};
				(swi = -1).ifTrue {
					s2[n] := i;
					chvec[i + 1] := 1;
					break()
				}
			};
			(swi = 1).ifTrue {
				s1.warning('stanleySequence: no solution at n=' ++ n)
			}
		};
		s2.first(m)
	}

	stanleySequence { :s1 :m |
		stanleySequence(s1, m, 4000)
	}

}

+[Integer, @SmallInteger] {

	faurePermutation { :n |
		(n = 1L).if {
			[0L]
		} {
			n.isEven.if {
				let a = 2L * (n // 2).faurePermutation;
				let b = a + 1L;
				a ++ b
			} {
				let a = (n - 1L).faurePermutation;
				let b = (n - 1L) // 2L;
				let c = a.collect { :x |
					(x >= b).if {
						x + 1L
					} {
						x
					}
				};
				c.first(b) ++ [b] ++ c.last(b)
			}
		}
	}

	tagSystem { :m :r :i :k |
		let word = i;
		let answer = [word];
		let rules = Map(r);
		let j = 2L;
		{
			word.size >= m & {
				j <= k
			}
		}.whileTrue {
			let initial = word.first;
			let suffix = word.allButFirst(m);
			word := suffix ++ rules.at(initial);
			answer.add!(word);
			j := j + 1L
		};
		answer
	}

}

+[Float, Integer] {

	signatureSequence { :theta :n :p :q |
		{ :i :j |
			[i + (j * theta), i]
		}.table(1L.to(p), 1L.to(q))
		.catenate
		.sortOn!(first/1)
		.collect(second/1)
		.take(n)
	}

	signatureSequence { :theta :n |
		let m = n.isqrt + 1L;
		let s = [];
		let z = s;
		{
			s := { :i :j |
				[i, i + (j * theta)]
			}.table(1L.to(m), 1L.to(m))
			.catenate
			.sortOn!(second/1)
			.collect(first/1)
			.take(n);
			s != z
		}.whileTrue {
			z := s;
			m := 2L * m
		};
		s
	}

}

+List {

	isMarkovTriple { :self |
		self.square.sum = (3L * self.product)
	}

	markovTripleNeighbours { :self |
		let [x, y, z] = self;
		[
			[x, y, z].nextMarkovTriple,
			[x, z, y].nextMarkovTriple,
			[z, y, x].nextMarkovTriple
		].nub
	}

	nextMarkovTriple { :self |
		let [x, y, z] = self;
		[x, y, 3L * x * y - z].sort
	}

}

+[Integer, @SmallInteger] {

	isMarkovNumber { :self |
		let u = 100L.markovNumberSequence;
		(self > u.max).if {
			self.unimplementedCase('isMarkovNumber')
		} {
			u.includes(self)
		}
	}

	lagrangeNumber { :n |
		let m = n.markovNumber;
		(9.0 - (4.0 / m.square)).sqrt
	}

	markovNumber { :self |
		self.markovNumberSequence.last
	}

	markovNumberGenerator { :k |
		let m = SortedList([1L]);
		k.timesRepeat {
			1L.toDo(m.size) { :i |
				1L.toDo(i) { :j |
					let x = m[i];
					let y = m[j];
					let a = (3.0 * x * y + sqrt((-4.0 * (x ^ 2.0)) - (4.0 * (y ^ 2.0)) + (9.0 * (x ^ 2.0) * (y ^ 2.0)))) / 2.0;
					a.isIntegerValuedNumber.ifTrue {
						m.addIfNotPresent!(a.L)
					}
				}
			}
		};
		m.collection
	}

	markovNumberSequence { :self |
		/* https://oeis.org/A002559/b002559.txt */
		Integer[1, 2, 5, 13, 29, 34, 89, 169, 194, 233, 433, 610, 985, 1325, 1597, 2897, 4181, 5741, 6466, 7561, 9077, 10946, 14701, 28657, 33461, 37666, 43261, 51641, 62210, 75025, 96557, 135137, 195025, 196418, 294685, 426389, 499393, 514229, 646018, 925765, 1136689, 1278818, 1346269, 1441889, 1686049, 2012674, 2423525, 2922509, 3276509, 3524578, 4400489, 6625109, 7453378, 8399329, 9227465, 9647009, 11485154, 13782649, 16609837, 16964653, 20031170, 21531778, 24157817, 38613965, 43484701, 48928105, 63245986, 78442645, 94418953, 111242465, 137295677, 144059117, 165580141, 205272962, 225058681, 253191266, 285018617, 298045301, 321534781, 375981346, 433494437, 447626321, 537169541, 576298801, 647072098, 780291637, 941038565, 981277621, 1134903170, 1311738121, 1405695061, 1475706146, 1873012681, 2151239746, 2561077037, 2971215073, 3057250481, 3778847945, 4434764269, 4801489937].first(self)
	}

	markovNumberTree { :n |
		n.unfoldTree(
			[1L 1L 1L],
			{ :triple |
				let k = triple.sum;
				triple
				.markovTripleNeighbours
				.select { :each |
					each.sum > k
				}
			}
		)
	}

}

+Function {

	binomialTransform { :f/1 |
		{ :n |
			0L.to(n).sum { :k |
				binomial(n, k) * f(k)
			}
		}
	}

	dispersionArray { :f/1 :shape |
		let [m, n] = shape - 1L;
		let g = { :x |
			let y = x.nub.sort;
			let k = y.size;
			{ :i |
				i + 1L
			}.nestWhile(1L) { :i |
				i <= k & {
					y[i] <= i
				}
			}
		};
		let r = [f/1.nestList(1, n)];
		m.timesRepeat {
			r.add!(f/1.nestList(g(r.flatten), n))
		};
		r
	}

	eulerTransform { :a/1 |
		let b/1 = { :n |
			(n = 0L).if {
				1L
			} {
				let s = 1L.to(n).sum { :j |
					j.divisors.sum { :d |
						d * a(d)
					} * b(n - j)
				};
				s // n
			}
		}.memoize(true);
		b/1
	}

	inverseBinomialTransform { :f/1 |
		{ :n |
			0L.to(n).sum { :k |
				let a = -1L ^ (n - k);
				let b = binomial(n, k);
				a * b * f(k)
			}
		}
	}

}

+@Sequence {

	runLengthTransform { :x :f/1 |
		x.collect { :n |
			n.binaryExpansion
			.runLengthsOf(1L)
			.collect(f/1).product
		}
	}

}

+[Integer, @SmallInteger] {

	runLengthTransform { :n :f/1 |
		runLengthTransform(Range(0L, n - 1L, 1L), f/1)
	}

}

+List {

	binomialTransform { :self |
		self.zeroIndexedListTransform(
			binomialTransform/1
		)
	}

	dispersionArray { :a :shape |
		{ :n |
			a[n]
		}.dispersionArray(shape)
	}

	inverseBinomialTransform { :self |
		self.zeroIndexedListTransform(
			inverseBinomialTransform/1
		)
	}

	inverseMoebiusTransform { :a |
		let k = a.size;
		1.toCollect(k) { :n |
			n.divisorSum { :d |
				a[d]
			}
		}
	}

	lodumoTransform { :a :m |
		let z = IdentitySet();
		a.collect { :i |
			let e = 0L.to(Infinity).detect { :j |
				z.includes(j).not & {
					(i % m) = (j % m)
				}
			};
			z.add!(e);
			e
		}
	}

	moebiusTransform { :a |
		let k = a.size;
		1.toCollect(k) { :n |
			n.divisorSum { :d |
				(n // d).moebiusMu * a[d]
			}
		}
	}

	ordinalTransform { :a |
		let c = Dictionary();
		let k = a.size;
		1.toCollect(k) { :n |
			let e = a[n];
			let i = c.lookup(e, 0);
			c[e] := i + 1;
			i + 1
		}
	}

	restrictedGrowthSequenceTransform { :a |
		let m = Dictionary();
		let b = List(a.size, nil);
		let u = 1;
		1.toDo(a.size) { :i |
			let e = a[i];
			m.includesKey(e).if {
				let p = m[e];
				b[i] := b[p]
			} {
				m[e] := i;
				b[i] := u;
				u := u + 1
			}
		};
		b
	}

	shadowTransform { :x |
		1L.toCollect(x.size - 1L) { :n |
			1L.to(n).sum { :j |
				(x[j] % n = 0L).boole
			}
		}
	}

	zeroIndexedListTransform { :self :aFunction/1 |
		let n = self.size - 1L;
		let f/1 = aFunction(
			{ :i |
				self[i + 1]
			}
		);
		0L.toCollect(n, f/1)
	}

}

+List {

	integerSequenceColumnSparseArray { :x :reverse |
		let r = x.size;
		let [m, n] = x.minMax;
		let c = n - m + 1L;
		1L.toCollect(r) { :i |
			let j = reverse.if {
				c - x[i] + 1L
			} {
				x[i]
			};
			[i, j] -> 1L
		}.SparseArray([r, c], 0L)
	}

	integerSequenceMatrix { :v IntegerVector :kind String |
		v.integerSequenceSparseArray(kind).normalArray
	}

	integerSequenceRowSparseArray { :y :reverse |
		let c = y.size;
		let [m, n] = y.minMax.L;
		let r = n - m + 1L;
		1L.toCollect(c) { :i |
			let j = reverse.if {
				r - y[i] + 1L
			} {
				y[i]
			};
			[j, i] -> 1L
		}.SparseArray([r, c], 0L)
	}

	integerSequenceSparseArray { :v :kind |
		kind.caseOf(
			[
				'Column' -> {
					v.integerSequenceColumnSparseArray(false)
				},
				'ColumnReverse' -> {
					v.integerSequenceColumnSparseArray(true)
				},
				'Row' -> {
					v.integerSequenceRowSparseArray(false)
				},
				'RowReverse' -> {
					v.integerSequenceRowSparseArray(true)
				}
			]
		)
	}

}

+Fraction {

	collatzSequence { :x |
		let r = [];
		{
			r.includes(x)
		}.whileFalse {
			r.add!(x);
			x.numerator.isEven.if {
				x := x / 2L
			} {
				x := 3L * x + 1L
			}
		};
		r.add!(x);
		r
	}

}

+List {

	leastExcludedSequence { :i :k :f/3 |
		let j = i.size;
		let u = 1L.to(Infinity);
		let a = Map { :n |
			(n <= j).if {
				i[n]
			} {
				u.detect { :m |
					a.includes(m).not & {
						f(a, n, m)
					}
				}
			}
		};
		a[1L .. k]
	}

}

+@Collection {

	characteristicFunction { :a :i |
		i.collect { :n |
			a.includes(n).boole
		}
	}

	characteristicFunction { :a |
		let k = a.max;
		a.characteristicFunction(1.to(k))
	}

}

+Function {

	characteristicFunction { :f/1 :i |
		i.collect { :n |
			f(n).boole
		}
	}

}

+String {

	pisotSequence { :k :x :y :m |
		k.caseOf(
			[
				'E' -> {
					{ :a :n |
						(a[n - 1] ^ 2L / a[n - 2] + (1L / 2)).floor
					}.recurrenceTable([x, y], m)
				},
				'L' -> {
					{ :a :n |
						(a[n - 1] ^ 2L / a[n - 2]).ceiling
					}.recurrenceTable([x, y], m)
				},
				'P' -> {
					{ :a :n |
						(a[n - 1] ^ 2L / a[n - 2] - 1/2).ceiling
					}.recurrenceTable([x, y], m)
				},
				'T' -> {
					{ :a :n |
						(a[n - 1] ^ 2L / a[n - 2]).floor
					}.recurrenceTable([x, y], m)
				},
				'S' -> {
					{ :a :n |
						(a[n - 1] ^ 2L / a[n - 2] + 1L).floor
					}.recurrenceTable([x, y], m)
				}
			]
		)
	}

}

+[Integer, @SmallInteger] {

	langtonsAntPath { :n :c :b :d |
		let steps = [1L 0L; 0L 1L; -1L 0L; 0L -1L];
		let cells = IdentitySet(b.squareSpiralRank);
		let [x, y] = c;
		let path = [c];
		(n - 1L).timesRepeat {
			let r = squareSpiralRank(x, y, 1L);
			cells.includes(r).if {
				cells.remove!(r);
				d := d + 1L
			} {
				cells.add!(r);
				d := d - 1L
			};
			[x, y] := [x, y] + steps[d.mod(4L, 1L)];
			path.add!([x, y])
		};
		path
	}

	langtonsAntPath { :n |
		n.langtonsAntPath([0L, 0L], [], 3L)
	}

}

+[Integer, @SmallInteger] {

	cantorPairingFunction { :x :y |
		x.square + x + (2L * x * y) + (3L * y) + y.square // 2L
	}

	inverseCantorPairingFunction { :z |
		let w = ((((8.0 * z) + 1.0).sqrt - 1.0) / 2.0).floor.L;
		let t = (w.square + w) // 2L;
		let y = z - t;
		let x = w - y;
		[x, y]
	}

	inverseRosenbergStrongPairingFunction { :z |
		let m = z.integerSquareRoot;
		let n = m.square;
		(z - n < m).if {
			[z - n, m]
		} {
			[m, n + (2L * m) - z]
		}
	}

	rosenbergStrongPairingFunction { :x :y |
		let a = x.max(y);
		a.square + a + x - y
	}

}

+List {

	cantorPairingFunction { :self |
		self.atVectorOrElementwise { :v |
			let [x, y] = v;
			cantorPairingFunction(x, y)
		}
	}

	rosenbergStrongPairingFunction { :self |
		self.atVectorOrElementwise { :v |
			let [x, y] = v;
			let a = x.max(y);
			a.square + a + x - y
		}
	}

}

+@Collection {

	inverseCantorPairingFunction { :self |
		self.collect(inverseCantorPairingFunction/1)
	}

	inverseRosenbergStrongPairingFunction { :self |
		self.collect(inverseRosenbergStrongPairingFunction/1)
	}

}

+@Number {

	christoffelWord { :c :k |
		let x = 1;
		let y = 0;
		let a = [0];
		1.toDo(k - 1) { :n |
			((y + 1) <= (c * x)).if {
				a.add!(1);
				y := y + 1
			} {
				a.add!(0);
				x := x + 1
			}
		};
		a
	}

	sturmianWord { :c :k |
		1.toCollect(k) { :n |
			floor((n + 1) * c) - floor(n * c)
		}
	}

}

+[Integer, @SmallInteger] {

	rationalOrderingFibonacci { :self |
		{ :r |
			(
				r.collect { :x |
					(x > 1L).if {
						[x, 1L / x - 1L]
					} {
						[x / 1L]
					}
				}.catenate
			) + 1L
		}.nestList([1/1], self - 1L)
	}

}

+String {

	rationalOrdering { :self :anInteger |
		self.caseOf(
			[
				'Fibonacci' -> {
					let a = anInteger.fibonacciSequenceUpTo;
					let b = a.size - 2L;
					let c = b.rationalOrderingFibonacci;
					c.catenate.first(anInteger)
				}
			]
		)
	}

}
