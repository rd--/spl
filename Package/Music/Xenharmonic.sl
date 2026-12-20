/* Requires: Fraction */

+Float {

	plompLeveltDissonance { :f1 :f2 :u1 :u2 |
		let a = -3.51;
		let b = -5.75;
		let dStar = 0.24;
		let s1 = 0.0207;
		let s2 = 18.96;
		let c1 = 5.0;
		let c2 = -5.0;
		let s = dStar / ((s1 * min(f1, f2)) + s2);
		let fDif = abs(f2 - f1);
		let e1 = c1 * exp(a * s * fDif);
		let e2 = c2 * exp(b * s * fDif);
		u1 * u2 * (e1 + e2)
	}

}

+List {

	setharesDissonance { :p :q |
		{ :a :b |
			let [f1, u1] = a;
			let [f2, u2] = b;
			plompLeveltDissonance(f1, f2, u1, u2)
		}.table(p, q).sum.sum
	}

}

+Fraction {

	barlowDisharmonicity { :self |
		self.isOne.if {
			0/1
		} {
			1 / self.barlowHarmonicity
		}
	}

	barlowHarmonicity { :self |
		self.isOne.if {
			Infinity
		} {
			let q = self.numerator.barlowIndigestibility;
			let p = self.denominator.barlowIndigestibility;
			(q - p).sign / (p + q)
		}
	}

	benedettiHeight { :self |
		self.numerator * self.denominator
	}

	eulerGradusSuavitatis { :self |
		let n = self.numerator;
		let d = self.denominator;
		n.isCoprime(d).if {
			let factors = n.primeFactors ++ d.primeFactors;
			factors.sum - factors.size + 1
		} {
			self.error('Fraction>>eulerGradusSuavitatis: n/d not coprime')
		}
	}

	gralMethod { :g :h |
		(g / h).sternBrocotBoundaryPath.collect { :each |
			let [l, r] = each;
			let [a, c] = l.numeratorDenominator;
			let [b, d] = r.numeratorDenominator;
			let s = (-d * g) + (b * h);
			let t = (c * g) - (a * h);
			[l, r, mediant(l, r), a, b, c, d, s, t]
		}
	}

	isPythagorean { :self |
		self.primeLimit <= 3
	}

	keesSemiHeight { :self |
		let [n, d] = self.withoutFactorsOfTwo.numeratorDenominator;
		n.max(d)
	}

	octaveReduceLogRule { :self :octaveRatio |
		let exponent = self.log(octaveRatio).floor.negate;
		self * (2/1 ^ exponent)
	}

	tenneyHeight { :self :base |
		(self.numerator * self.denominator).log(base)
	}

	tenneyHeight { :self |
		self.tenneyHeight(2)
	}

	weilHeight { :self |
		self.numerator.max(self.denominator).log2 * 2
	}

	wilsonHeight { :self |
		(self.numerator * self.denominator).primeFactors.sum
	}

	withoutFactorsOfTwo { :self |
		self.primeFactors.reject { :each |
			[1/2 2].includes(each)
		}.product / 1L
	}

}

+Integer {

	barlowIndigestibility { :p |
		p.isOne.if {
			0L
		} {
			p.isPrime.if {
				(p - 1L).square / p * 2L
			} {
				p.primeFactors.collect { :n |
					(n - 1L).square / n * 2L
				}.sum
			}
		}
	}

	eulerGradusSuavitatis { :self |
		self.isOne.if {
			1L
		} {
			let factors = self.primeFactors;
			factors.sum - factors.size + 1L
		}
	}

	octaveReduce { :self |
		Fraction(self, 1L).octaveReduce(2L)
	}

}

+@Collection {

	benedettiHeight { :self |
		self.collect(benedettiHeight/1)
	}

	eulerGradusSuavitatis { :self |
		self.collect(eulerGradusSuavitatis/1)
	}

	keesSemiHeight { :self |
		self.collect(keesSemiHeight/1)
	}

	octaveReduce { :self |
		self.collect(octaveReduce/1)
	}

	octaveReduce { :self :octave |
		self.collect { :each |
			each.octaveReduce(octave)
		}
	}

	tenneyHeight { :self :base |
		self.collect { :each |
			each.tenneyHeight(base)
		}
	}

	tenneyHeight { :self |
		self.collect(tenneyHeight/1)
	}

	weilHeight { :self |
		self.collect(weilHeight/1)
	}

	wilsonHeight { :self |
		self.collect(wilsonHeight/1)
	}

}

+@Collection {

	kurenniemiMajorMinorIndex { :self |
		let l = self.lcm.log;
		let g = self.gcd.log;
		self.collect { :each |
			each.log.rescale([g, l], [-1, 1])
		}.sum / self.size
	}

}

+@Number {

	diaschisma { :self |
		2048/2025 ^ self
	}

	diesis { :self |
		128/125 ^ self
	}

	holdersComma { :self |
		2.nthRoot(53) ^ self
	}

	mercatorsComma { :self |
		Fraction(3L ^ 53L, 2L ^ 84L) ^ self
	}

	octaveReduce { :self :octaveRatio |
		{ self < 1L }.whileTrue {
			self := self * octaveRatio
		};
		{ self >= octaveRatio }.whileTrue {
			self := self / octaveRatio
		};
		self
	}

	octaveReduce { :self |
		self.octaveReduce(2L)
	}

	pythagoreanChroma { :self |
		2187/2048 ^ self
	}

	pythagoreanComma { :self |
		531441/524288 ^ self
	}

	pythagoreanLimma { :self |
		256/243 ^ self
	}

	ragisma { :self |
		4375/4374 ^ self
	}

	schisma { :self |
		32805/32768 ^ self
	}

	septimalComma { :self |
		64/63 ^ self
	}

	syntonicComma { :self |
		81/80 ^ self
	}

}

+Integer {

	tonalityDiamond { :self |
		let n = [1L, 3L .. self];
		let o = n.collect { :i |
			i.octaveReduce
		}.sort;
		let u = 1L / o;
		{ :i :j |
			(i * j).octaveReduce
		}.table(u, o)
	}

}

+Integer {

	yunikSwiftConsonanceTable { :self :operand |
		2L.toCollect(self) { :n |
			let m = (n / 2L).ceiling;
			Range(m, n - 1L).select { :d |
				d.isCoprime(n)
			}.collect { :d |
				(n / d)
				->
				(n * d).sqrt./
			}
		}.catenate.sortOn!(value/1).reverse.first(operand)
	}

	yunikSwiftScaleMerit { :k |
		let s = 1200L / k;
		yunikSwiftConsonanceTable(21L, 50L).collect { :j |
			1L.to(k - 1L).sum { :i |
				let r = (s * i).centsToRatio;
				(j.key.relativeChange(r).abs < 0.005).if {
					j.value
				} {
					0.0
				}
			}
		}.sum / k
	}

}
