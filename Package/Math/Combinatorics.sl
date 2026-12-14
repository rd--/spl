+[Integer, @SmallInteger] {

	bellNumber { :self |
		(self < 0L).if {
			self.error('bellNumber: n < 0')
		} {
			(self < 2L).if {
				1L
			} {
				let list = List(self, nil);
				list[1L] := 1L;
				2L.toDo(self) { :i |
					1L.toDo(i - 2L) { :j |
						let k = i - j - 1L;
						list[k] := list[k] + list[i - j]
					};
					list[i] := list[1L] + list[i - 1L]
				};
				list[self]
			}
		}
	}

	bellStrings { :n |
		let answer = [];
		bellStringsDo(n) { :each |
			answer.add!(each.copy)
		};
		answer
	}

	bellStringsDo { :n :receive/1 |
		let word = List(n, 0L);
		let focus = (n + 1L).iota;
		let start = List(n, 0L);
		let maxima = [];
		let first = List(n, true);
		receive(word);
		{
			focus[1L] < n
		}.whileTrue {
			let index = focus[1L];
			focus[1L] := 1L;
			(word[index] = start[index]).if {
				let m = 0L;
				first[index].if {
					first[index] := false
				} {
					maxima.isEmpty.if {
						m := 1L
					} {
						m := word[maxima[1L]]
					}
				};
				word[index] := m + 1L;
				(m + 1L != 1L).ifTrue {
					maxima.addFirst!(index)
				}
			} {
				(
					word[index] = 2L & {
						start[index] = 1L
					}
				).if {
					word[index] := word[index] - 2L;
					(maxima[1L] = index).ifTrue {
						maxima.removeFirst!
					}
				} {
					word[index] := word[index] - 1L;
					(maxima[1L] = index).ifTrue {
						maxima.removeFirst!
					}
				}
			};
			receive(word);
			((word[index] + start[index]) = 1L).ifTrue {
				focus[index] := focus[index + 1L];
				focus[index + 1L] := index + 1L;
				start[index] := word[index]
			}
		};
		nil
	}

	binaryCombinations { :s :t |
		let r = [];
		binaryCombinationsDo(s, t) { :b |
			r.add!(b.copy)
		};
		r
	}

	binaryCombinationsDo { :s :t :visit/1 |
		let n = s + t;
		let b = List(t, 1) ++ List(s, 0);
		let x = t;
		let y = t;
		visit(b);
		{ x < n }.whileTrue {
			b[x] := 0;
			b[y] := 1;
			x := x + 1;
			y := y + 1;
			(b[x] = 0).ifTrue {
				b[x] := 1;
				b[1] := 0;
				(y > 2).ifTrue {
					x := 2
				};
				y := 1
			};
			visit(b)
		}
	}

	braceletCount { :n :k |
		let t1 = 0;
		1.toDo(n) { :d |
			((n % d) = 0).ifTrue {
				t1 := t1 + (d.eulerPhi * (k ^ (n // d)))
			}
		};
		n.isEven.if {
			let m = n // 2;
			(t1 + (m * (1 + k) * (k ^ m))) // (2 * n)
		} {
			(t1 + (n * (k ^ ((n + 1) // 2)))) // (2 * n)
		}
	}

	bracelets { :n Integer :k Integer |
		let answer = [];
		braceletsDo(n, k) { :v IntegerVector |
			answer.add!(v)
		};
		answer
	}

	braceletsDo { :self :anInteger :aFunction/1 |
		/* https://www.jasondavies.com/necklaces/necklaces.js */
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_anInteger);
		const p3 = sl.primitiveValue(_aFunction_1);
		const n = Number(p1);
		const k = Number(p2);
		function f(x) { p3(_List(x.map((y) => _Integer(BigInt(y))))); }
		let a = [];
		let i = -1;
		function checkRev(t, i) {
			while (++i < (t + 1) / 2 + 1) {
				if (a[i] < a[t - i + 1]) {
					return 0;
				}
				if (a[i] > a[t - i + 1]) {
					return -1;
				}
			}
			return 1;
		}
		function genBracelets(t, p, r, u, v, rs) {
			if (t - 1 > (n - r) / 2 + r) {
				if (a[t - 1] > a[n - t + 2 + r]) {
					rs = false;
				} else if (a[t - 1] < a[n - t + 2 + r]) {
					rs = true;
				}
			}
			if (t > n) {
				if (!rs && n % p === 0) {
					f(a.slice(1));
				}
			} else {
				a[t] = a[t - p];
				v = a[t] === a[1] ? v + 1 : 0;
				if (u === -1 && a[t - 1] !== a[1]) {
					u = r = t - 2;
				}
				if (u === -1 || t !== n || a[n] !== a[1]) {
					if (u === v) {
						let rev = checkRev(t, u);
						if (rev !== -1) {
							genBracelets(t + 1, p, rev ? t : r, u, v, rev ? false : rs);
						}
					} else {
						genBracelets(t + 1, p, r, u, v, rs);
					}
				}
				for (let j = a[t - p] + 1; j < k; j++) {
					a[t] = j;
					if (t === 1) {
						/* Errata: https://www.socs.uoguelph.ca/~sawada/pub.html */
						genBracelets(t + 1, t, 1, 1, 1, rs);
					} {
						genBracelets(t + 1, t , r, u, 0, rs);
					}
				}
			}
		}
		while (++i < n) {
			a[i] = 0;
		}
		genBracelets(1, 1, 1, -1, 0, false);
		>
		nil
	}

	catalanStrings { :n :k |
		let answer = [];
		catalanStringsDo(n, k) { :each |
			answer.add!(each.copy)
		};
		answer
	}

	catalanStringsDo { :n :k :receive/1 |
		let word = List(n, 0);
		let focus = (n + 1).iota;
		let start = List(n, 0);
		receive(word);
		{
			focus[1] < n
		}.whileTrue {
			let index = focus[1];
			focus[1] := 1;
			(word[index] = start[index]).if {
				(word[index] = 1 & { word[index + 1] = 0 & { k = 2 } }).if {
					word[index] := 0
				} {
					word[index] := word[index + 1] + k - 1
				}
			} {
				(word[index] = 2 & { start[index] = 1 }).if {
					word[index] := word[index] - 2
				} {
					word[index] := word[index] - 1
				}
			};
			receive(word);
			((word[index] + start[index]) = 1).ifTrue {
				focus[index] := focus[index + 1];
				focus[index + 1] := index + 1;
				start[index] := word[index]
			}
		};
		nil
	}

	eulerianNumber { :n :m |
		0L.to(m).sum { :i |
			(-1L ^ i)
			*
			binomial(n + 1L, i)
			*
			((m + 1L - i) ^ n)
		}
	}

	eulerianNumberSecondOrder { :n :m |
		0L.to(n - m).sum { :k |
			(-1L ^ (n + k))
			*
			binomial(2L * n + 1L, k)
			*
			stirlingS1(2L * n - m - k + 1L, n - m - k + 1L)
		}
	}

	fibonacciFactorial { :self |
		self.fibonacciSequence.allButFirst.product
	}

	gaussFactorial { :m :n |
		1L.to(m).select { :i |
			gcd(i, n) = 1
		}.product
	}

	gaussFactorial { :n |
		1L.to(n).select { :i |
			n.isCoprime(i)
		}.product
	}

	hyperfactorial { :self |
		let one = self.one;
		self.isIntegerValuedNumber.if {
			one.to(self).collect { :k |
				k ^ k
			}.product
		} {
			self.unimplementedCase('hyperfactorial')
		}
	}

	integerDoubleFactorial { :self |
		self.isNegative.if {
			self.isOdd.if {
				(self + 2L).integerDoubleFactorial / (self + 2L)
			} {
				self.error('@integerDoubleFactorial: negative even')
			}
		} {
			(self <= 3L).if {
				self.max(1L)
			} {
				self * (self - 2L).integerDoubleFactorial
			}
		}
	}

	integerFactorial { :self |
		self.isNegative.ifTrue {
			self.error('integerFactorial: not valid for negative integers')
		};
		(self <= 1L).if {
			1L
		} {
			let answer = 1L;
			1L.toDo(self) { :each |
				answer := answer * each
			};
			answer
		}
	}

	involutionNumber { :n |
		0L.to(n // 2L).sum { :k |
			((2L * k) - 1L).doubleFactorial * integerBinomial(n, 2L * k)
		}.L
	}

	kempnerFunction { :n |
		let m = 1L;
		{
			m.!.divisible(n)
		}.whileFalse {
			m := m + 1L
		};
		m
	}

	motzkinWords { :t :s |
		(s = 0).if {
			[List(t, 1)]
		} {
			let r = [];
			motzkinWordsDo(t, s) { :b |
				r.add!(b.copy)
			};
			r
		}
	}

	motzkinWordsDo { :t :s :visit/1 |
		let n = (2 * s) + t;
		let b = List(s, 2) ++ List(t, 1) ++ List(s, 0);
		let x = n - 1;
		let y = t + s + 1;
		let z = s + 1;
		visit(b);
		{ x < (n - 1) | { b[x] < 2 } }.whileTrue {
			let p = nil;
			let q = b[x - 1];
			let r = b[x];
			((x + 1) <= n).ifTrue {
				p := b[x + 1]
			};
			b[x] := b[x - 1];
			b[y] := b[y - 1];
			(z > 1).ifTrue {
				b[z] := b[z - 1]
			};
			b[1] := r;
			y := y + 1;
			z := z + 1;
			x := x + 1;
			(p = 0).if {
				((z - 2) > (x - y)).if {
					b[1] := 2;
					b[2] := 0;
					b[x] := r;
					z := 2;
					y := 2;
					x := 3
				} {
					x := x + 1
				}
			} {
				(x <= n & { q >= b[x] }).ifTrue {
					b[x] := 2;
					b[x - 1] := 1;
					b[1] := 1;
					z := 1
				}
			};
			(b[2] > b[1]).ifTrue {
				z := 1;
				y := 2;
				x := 2
			};
			visit(b)
		}
	}

	necklaceCount { :n :k |
		k.isList.if {
			let [m] = k;
			n.divisors.sum { :d |
				d.eulerPhi * stirlingS2(n // d, m) * m.factorial
			} // n
		} {
			n.divisors.sum { :d |
				d.eulerPhi * (k ^ (n // d)) / n
			}.L
		}
	}

	necklaces { :n Integer :k Integer |
		IntegerMatrix(
			uncheckedNecklaces(Float(n), Float(k))
		)
	}

	polygonalNumber { :r |
		{ :n |
			n * (n * (r - 2L) - r + 4L) // 2L
		}
	}

	polygonalNumber { :r :n |
		n * (n * (r - 2L) - r + 4L) // 2L
	}

	restrictedGrowthStrings { :n |
		let answer = [];
		n.restrictedGrowthStringsDo { :each |
			answer.add!(each.copy)
		};
		answer
	}

	restrictedGrowthStrings { :n :k |
		let answer = [];
		restrictedGrowthStringsDo(n, k) { :each |
			answer.add!(each.copy)
		};
		answer
	}

	restrictedGrowthStringsDo { :n :f/1 |
		/* https://github.com/gstamatelat/partitions-enumeration/blob/master/v.cpp */
		let a = List(n, 1);
		let b = List(n, 1);
		let r = true;
		f(a);
		{ r }.whileTrue {
			let c = n;
			{ a[c] = n | { a[c] > b[c] } }.whileTrue {
				c := c - 1
			};
			(c = 1).if {
				r := false
			} {
				a[c] := a[c] + 1;
				(c + 1).toDo(n) { :i |
					a[i] := 1;
					b[i] := max(a[i - 1], b[i - 1])
				};
				f(a)
			}
		};
		nil
	}

	restrictedGrowthStringsDo { :n :k :f/1 |
		/* https://github.com/gstamatelat/partitions-enumeration/blob/master/x.cpp */
		let a = List(n, 1);
		let b = List(n, 1);
		let r = true;
		let m = -1;
		(n - 1).downToDo(n - k + 1) { :i |
			let x = k - n + i + 1;
			a[i + 1] := x;
			b[i + 1] := x - 1
		};
		f(a);
		{ r }.whileTrue {
			let m = nil;
			{ r & { m != k } }.whileTrue {
				let c = n;
				{ a[c] = k | { a[c] > b[c] } }.whileTrue {
					c := c - 1
				};
				(c = 1).if {
					r := false
				} {
					a[c] := a[c] + 1;
					(c + 1).toDo(n) { :i |
						a[i] := 1;
						b[i] := max(a[i - 1], b[i - 1])
					};
					m := max(a[n], b[n])
				}
			};
			m.ifNotNil {
				f(a)
			}
		};
		nil
	}

	secondOrderEulerianTriangle { :self |
		1.to(self).triangularArray(
			eulerianNumberSecondOrder/2
		)
	}

	setPartitions { :n :k |
		restrictedGrowthStrings(n, k).collect(setPartition/1)
	}

	setPartitions { :n |
		restrictedGrowthStrings(n).collect(setPartition/1)
	}

	setPartitionsDo { :n :k :f/1 |
		restrictedGrowthStringsDo(n, k) { :x |
			f(x.setPartition)
		}
	}

	setPartitionsDo { :n :f/1 |
		restrictedGrowthStringsDo(n) { :x |
			f(x.setPartition)
		}
	}

	stirlingS1 { :n :k |
		(k = 0L).if {
			(n < 1L).boole
		} {
			(k > n).if {
				0L
			} {
				stirlingS1(n - 1L, k - 1L) - ((n - 1L) * stirlingS1(n - 1L, k))
			}
		}
	}

	stirlingS2 { :n :k |
		(
			(1L / k.factorial) * 0L.to(k).sum { :i |
				(-1L ^ (k - i)) * binomial(k, i) * (i ^ n)
			}
		).round
	}

	wedderburnEtheringtonNumbers { :self |
		let a/1 = { :n |
			let f = { :k |
				a(k) * a(n - k)
			};
			[
				{ n < 2L } -> {
					n
				},
				{ n.isOdd } -> {
					1L.to((n - 1L) // 2).sum(f/1)
				},
				{ n.isEven } -> {
					1L.to((n // 2L) - 1L).sum(f/1)
					+
					(a(n // 2L) * (1L + a(n // 2L)) // 2L)
				}
			].which
		}.memoize(true);
		0L.to(self - 1L).collect(a/1)
	}

}

+Float {

	uncheckedNecklaces { :n :k |
		/* https://www.jasondavies.com/necklaces/necklaces.js */
		<primitive:
		const p1 = sl.primitiveValue(_n);
		const p2 = sl.primitiveValue(_k);
		function fkm(n, k) {
			let necklaces = [];
			let a = [];
			let i = -1;
			let j = null;
			while (++i < n) {
				a[i] = 0;
			}
			necklaces.push(a.slice());
			while (1) {
				i = n;
				while (--i >= 0) {
					if (a[i] < k - 1) {
						break;
					}
				}
				if (i < 0) {
					break;
				}
				a[j = i++]++;
				while (++j < n) {
					a[j] = a[j % i];
				}
				if (n % i === 0) {
					necklaces.push(a.slice());
				}
			}
			return necklaces;
		};
		return _List(fkm(p1, p2).map(sl.slFloatList));
		>
	}

}

+@Number {

	[doubleFactorial, !!] { :self |
		self.isIntegerValuedNumber.if {
			Integer(self).integerDoubleFactorial
		} {
			self.generalisedDoubleFactorial
		}
	}

	factorialPower { :self :anInteger |
		(self - 0.to(anInteger - 1)).product
	}

	lowerChristoffelWord { :self :m |
		let x = 1;
		let y = 0;
		let answer = [0];
		1.toDo(m - 1) { :n |
			((y + 1) <= (self * x)).if {
				answer.add!(1);
				y := y + 1
			} {
				answer.add!(0);
				x := x + 1
			}
		};
		answer
	}

	stirlingsApproximation { :n |
		(2.pi * n).sqrt * ((n / 1.e) ^ n)
	}

}

+[Float, Fraction, Complex] {

	generalisedDoubleFactorial { :self |
		let n = self + 2;
		let a = n.pi.cos;
		let b = 2 ^ (0.25 * (-3 + (2 * n) - a));
		let c = 1.pi ^ (0.25 * (-1 + a));
		b * c * (n * 0.5).gamma
	}

}

+[Integer, @SmallInteger] {

	[factorial, !] { :self |
		(self >= 0L).if {
			self.integerFactorial
		} {
			Infinity
		}
	}

}

+List {

	canonicalSetPartition { :self |
		self.collect(sort/1).sortOn!(first/1)
	}

	isIntegerPartition { :self :n |
		self.sum = n & {
			self.allSatisfy(isPositiveInteger/1) & {
				self.isSortedBy(isGreaterOrEqual/2)
			}
		}
	}

	isLukasiewiczWord { :y :least |
		let n = y.size;
		let w = least.caseOf(
			[
				-1 -> { y },
				0 -> { y - 1 }
			]
		);
		1.to(n - 1).allSatisfy { :i |
			1.to(i).sum { :j |
				y[j]
			}.isNonNegative
		} & { w.sum.isZero }
	}

	isLukasiewiczWord { :y |
		isLukasiewiczWord(y, 0)
	}

	isMotzkinWord { :self |
		self.nub.sort = [0 1 2] & {
			self.isLukasiewiczWord
		}
	}

	isRestrictedGrowthString { :a :one |
		let n = a.size;
		a[1] = one & {
			1.to(n - 1).allSatisfy { :i |
				a[i + 1] <= (1 + ListView(a, 1, i, 1).max)
			}
		}
	}

	isRestrictedGrowthString { :a |
		a.isRestrictedGrowthString(1)
	}

	isTableau { :self |
		self.collect(size/1).isSortedBy(isGreaterOrEqual/2) & {
			self.catenate.isPermutationList & {
				self.allSatisfy(isSorted/1) & {
					self.transposeTableau.allSatisfy(isSorted/1)
				}
			}
		}
	}

	setPartition { :self |
		let answer = { [] } ! self.size;
		self.withIndexDo { :each :index |
			answer.at(each).add!(index)
		};
		answer.reject(isEmpty/1).canonicalSetPartition
	}

	transposeTableau { :self |
		let n = self.collect(size/1).max;
		1.toAsCollect(n, self.first) { :index |
			self.collect { :row |
				row.atOrNil(index)
			}.deleteMissing
		}
	}

}

+@Sequence {

	combinations { :self :m |
		let answer = [];
		self.combinationsAtATimeDo(m) { :each |
			answer.add!(each.copy)
		};
		answer
	}

	combinationsAtATimeDo { :self :kk :aFunction/1 |
		let aCollection = List(kk, nil);
		self.combinationsAtInAfterDo(1, aCollection, 0, aFunction/1)
	}

	combinationsAtInAfterDo { :self :j :aCollection :n :aFunction/1 |
		(n + 1).toDo(self.size) { :index |
			aCollection[j] := self[index];
			(j = aCollection.size).if {
				aFunction(aCollection)
			} {
				self.combinationsAtInAfterDo(j + 1, aCollection, index, aFunction/1)
			}
		}
	}

	deBruijnSequence { :self :anInteger |
		self.lyndonWords(anInteger).select { :each |
			anInteger.divisible(each.size)
		}.catenate
	}

	isDeBruijnSequence { :x :k :n |
		let a = x.nub.sort;
		(a.size = k) & {
			x.size = (k ^ n) & {
				let b = a.tuples(n);
				let c = x ++ x.first(n - 1);
				b.allSatisfy { :d |
					c.includesSubstring(d)
				}
			}
		}
	}

}

+[Integer, @SmallInteger] {

	deBruijnSequenceCount { :k :n |
		(k.factorial ^ (k ^ (n - 1L))) // (k ^ n)
	}

}

+List {

	bockerLiptakAlgorithm { :a |
		let k = a.size;
		let n = List(a[1], Infinity);
		let t = [];
		n[1] := 0;
		t.add!(n.copy);
		2.toDo(k) { :i |
			let d = gcd(a[1], a[i]);
			1.toDo(d) { :r |
				let q = [r, r + d .. r + (a[1] - d)];
				let m = min(n.atAll(q));
				(m < Infinity).ifTrue {
					(a[1] // d).timesRepeat {
						m := m + a[i];
						let p = m % a[1];
						m := min(m, n[p + 1]);
						n[p + 1] := m
					}
				}
			};
			t.add!(n.copy)
		};
		t
	}

	frobeniusNumber { :self |
		self.includes(1).if {
			-1
		} {
			(self.gcd != 1).if {
				Infinity
			} {
				let r = self.sort.bockerLiptakAlgorithm.last;
				r.max - self.min
			}
		}
	}

	frobeniusSolve { :a :b |
		let ert = a.bockerLiptakAlgorithm;
		let c = List(a.size, 0);
		let answer = [];
		let f = { :m :i |
			(i = 1).if {
				c[1] := m // a[1];
				answer.add!(c.copy)
			} {
				let lc = lcm(a[1], a[i]);
				let l = lc // a[i];
				0.toDo(l - 1) { :j |
					let mm = m - (j * a[i]);
					let r = mm % a[1];
					let lb = ert[i - 1][r + 1];
					c[i] := j;
					(lb != Infinity).ifTrue {
						{
							mm >= lb
						}.whileTrue {
							f(mm, i - 1);
							mm := mm - lc;
							c[i] := c[i] + l
						}
					}
				}
			}
		};
		f(b, a.size);
		answer.sortBy!(precedes/2)
	}

	isLatticeWord { :self :alphabet |
		let letters = alphabet.allButLast;
		self.prefixes.allSatisfy { :word |
			let a = Multiset(word, ==);
			letters.allSatisfy { :i |
				let b = a.occurrencesOf(i);
				let c = a.occurrencesOf(i + 1);
				b >= c
			}
		}
	}

	isLatticeWord { :self |
		let alphabet = self.nub.sort;
		self.isLatticeWord(alphabet)
	}

	isYamanouchiWord { :self |
		self.reverse.isLatticeWord
	}

}

+String {

	deBruijnSequence { :self :anInteger |
		self.characters.deBruijnSequence(anInteger).stringCatenate
	}

}

+Fraction {

	lowerChristoffelWord { :self |
		let [n, d] = self.numeratorDenominator;
		self.lowerChristoffelWord(n + d)
	}

	upperChristoffelWord { :self |
		let [n, d] = self.numeratorDenominator;
		self.lowerChristoffelWord(n + d)
	}

}

+List {

	duvalsAlgorithm { :self |
		let n = self.size;
		let factorisation = [];
		let i = 1;
		{ i <= n }.whileTrue {
			let j = i + 1;
			let k = i;
			{ j <= n & { self[k].precedesOrEqual(self[j]) } }.whileTrue {
				self[k].precedes(self[j]).if {
					k := i
				} {
					k := k + 1
				};
				j := j + 1
			};
			{ i <= k }.whileTrue {
				factorisation.add!(
					self.copyFromTo(i, i + j - k - 1)
				);
				i := i + j - k
			}
		};
		factorisation
	}

}

+String {

	duvalsAlgorithm { :self |
		self.characters.duvalsAlgorithm.collect(stringJoin/1)
	}

}

+@Collection {

	stirlingS2 { :n :m |
		n.collect { :each |
			stirlingS2(each, m)
		}
	}

}
