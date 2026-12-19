/* Requires: LibraryItem */

@Tuning {

	cents { :self |
		self.typeResponsibility('@Tuning>>cents')
	}

	integers { :self |
		self.typeResponsibility('@Tuning>>integers')
	}

	isRational { :self |
		self.typeResponsibility('@Tuning>>isRational')
	}

	isTuning { :self |
		true
	}

	octave { :self |
		self.typeResponsibility('@Tuning>>octave')
	}

	primeLimit { :self |
		self.integers.collect { :each |
			(each = 1).if {
				each
			} {
				each.primeFactors.max
			}
		}.max
	}

	ratios { :self |
		self.typeResponsibility('@Tuning>>ratios')
	}

	size { :self |
		self.typeResponsibility('@Tuning>>size')
	}

}

+@Object {

	isTuning { :self |
		false
	}

}

+@Number {

	centsToRatio { :self |
		2 ^ (self / 1200)
	}

	millioctavesToRatio { :n |
		2 ^ (n / 1000)
	}

	ratioToCents { :self |
		(12 * self.log2) * 100
	}

	ratioToMillioctaves { :n |
		n.log(2) * 1000
	}

	ratioToSavarts { :n |
		n.log(10) * 1000
	}

	savartsToCents { :n |
		n * (1.2 / 2.log(10))
	}

	savartsToRatio { :n |
		10 ^ (n / 1000)
	}

}

+@Collection {

	centsToRatio { :self |
		self.collect(centsToRatio/1)
	}

	ratioToCents { :self |
		self.collect(ratioToCents/1)
	}

	ratioToSavarts { :self |
		self.collect(ratioToSavarts/1)
	}

}

+Fraction {

	integerLimit { :self |
		let n = self.numerator;
		let d = self.denominator;
		n.max(d)
	}

	oddLimit { :self |
		let n = self.numerator;
		let d = self.denominator;
		{
			n.isEven
		}.whileTrue {
			n := n // 2
		};
		{ d.isEven }.whileTrue {
			d := d // 2
		};
		n.max(d)
	}

}

+Integer {

	oddLimitSet { :self |
		let n = 1L.toBy(self, 2L);
		let l = [];
		let r = [n, n].tuplesDo { :each |
			l.add!(Fraction(each[1], each[2]))
		};
		l.nub(=).octaveReduce.sort!
	}

}

+List {

	combinationProductSet { :self :anInteger :octave |
		self.eulerFokkerGenus(octave) { :each |
			each.size = anInteger
		}
	}

	combinationProductSet { :self :anInteger |
		self.combinationProductSet(anInteger, 2/1)
	}

	eulerFokkerGenus { :self :octave :aFunction/1 |
		let combinations = self.subsets(aFunction/1);
		let products = combinations.collect(product/1);
		let normalized = Fraction(products, products.min);
		let reduced = normalized.octaveReduce(octave);
		reduced.nub(=).sort!
	}

	eulerFokkerGenus { :self :octave |
		self.eulerFokkerGenus(octave) { :each |
			true
		}
	}

	eulerFokkerGenus { :self |
		self.eulerFokkerGenus(2/1)
	}

	kurenniemiNotation { :self |
		let lineDegrees = [2 5 9 12 16 19 23];
		let staffLines = [
			19 23 26 29 33
			40 43 47 50 53
		];
		let allLines = 0.to(3).collectCatenate { :each |
			each * 24 + lineDegrees
		};
		self.withIndexCollect { :chordRatios :index |
			let chordDegrees = chordRatios.ratioToCents / 100.0;
			let minDegree = chordDegrees.min - 1.0;
			let maxDegree = chordDegrees.max + 1.0;
			let lower = minDegree.min(53);
			let upper = maxDegree.max(19);
			let inRangeLines = allLines.select { :each |
				each <= upper & {
					each >= lower
				}
			};
			let linesToDraw = (staffLines ++ inRangeLines).unique(==);
			let xLeft = (index - 1) * 15;
			[
				linesToDraw.collect { :y |
					let [x1, x2] = staffLines.includes(y).if {
						[0 15]
					} {
						[5 10]
					} + xLeft;
					Line([x1 y; x2 y])
				},
				chordDegrees.collect { :y |
					Ellipse(
						[xLeft + 7.5, y],
						[4.0 / 5.0, 2.0 / 3.0]
					)
				}
			]
		}.LineDrawing(
			(
				height: 300
			)
		)
	}

}

+System {

	masinaConsonanceData { :self |
		self.requireLibraryItem('MasinaConsonanceData')
	}

}

LibraryItem(
	name: 'MasinaConsonanceData',
	category: 'Music/Tuning',
	url: 'https://rohandrape.net/sw/hmt/data/json/masina-consonance-data.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.at('data').collect { :each |
			let [f2, f1, m, sd] = each;
			[Fraction(f2, f1), m, sd]
		}
	}
)
