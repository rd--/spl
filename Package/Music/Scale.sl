Scale : [Object, Store] {

	| intervals description startIndex | <List>

	LineDrawing { :self |
		let i = [0L] ++ self.intervals.prefixSum * 3L;
		[
			i.collect { :x |
				Line([x -1L; x 1L])
			},
			Line([i.min 0L; i.max 0L])
		].LineDrawing(
			(
				height: 50L
			)
		)
	}

	degreeToKey { :scale :operand |
		operand.atNumberOrElementwise { :scaleDegree |
			scale.fractionalDegreeToKey(scaleDegree)
		}
	}

	drawing { :self |
		self.LineDrawing.drawing
	}

	fractionalDegreeToKey { :self :scaleDegree |
		let accidental = (scaleDegree.fractionalPart * 10).round;
		(accidental > 5).ifTrue {
			accidental := (10 - accidental).negate
		};
		self.integerDegreeToKey(scaleDegree.round, accidental)
	}

	integerDegreeToKey { :self :scaleDegree :accidental |
		let stepsPerOctave = self.tuningSize;
		let tuningIndices = self.tuningIndices;
		let baseKey = (
			stepsPerOctave
			* ((scaleDegree - 1).quotientBy(self.size, floor/1))
		) + tuningIndices.atWrap(scaleDegree);
		(accidental = 0).if {
			baseKey
		} {
			baseKey + (accidental * (12 / stepsPerOctave))
		}
	}

	intervalClass { :self :anInteger |
		self.intervalsBy(anInteger).nub.sort
	}

	intervalClasses { :self |
		1.toCollect(self.size) { :each |
			self.intervalClass(each)
		}
	}

	intervalVariety { :self :operand |
		operand.atIntegerOrElementwise { :anInteger |
			self.intervalClass(anInteger).size
		}
	}

	intervalsBy { :self :anInteger |
		anInteger.isBetween(1, self.size).if {
			let intervals = self.intervals;
			let k = anInteger - 1;
			1.toCollect(self.size) { :i |
				i.to(i + k).sum { :j |
					intervals.atWrap(j)
				}
			}
		} {
			self.error('intervalsBy: invalid step size')
		}
	}

	[isBinaryScale, isBinary] { :self |
		self.stepArity = 2L
	}

	isImproper { :self |
		self.isProper.not
	}

	isMomentOfSymmetry { :self |
		1L.toCollect(self.size - 1L) { :each |
			self.intervalClass(each)
		}.allSatisfy { :each |
			each.size = 2L
		}
	}

	isProper { :self |
		self.intervalClasses.isSortedBy { :p :q |
			p.allSatisfy { :i |
				q.allSatisfy { :j |
					i <= j
				}
			}
		}
	}

	isStrictlyProper { :self |
		self.intervalClasses.isSortedBy { :p :q |
			p.allSatisfy { :i |
				q.allSatisfy { :j |
					i < j
				}
			}
		}
	}

	isTernary { :self |
		self.stepArity = 3
	}

	nameList { :self |
		self.description.splitOn(', ')
	}

	size { :self |
		self.intervals.size
	}

	stepArity { :self |
		self.intervals.nub.size
	}

	textDrawing { :self |
		let opening = '├';
		let separator = '┼';
		let closing = '┤';
		let dash = '─';
		[
			opening,
			self.intervals.collect { :each |
				List(each - 1, dash)
			}.intersperse(separator),
			closing
		].stringJoin
	}

	tuningIndices { :self |
		let sum = self.startIndex;
		let answer = [sum];
		let tuningSize = self.tuningSize;
		self.intervals.allButLastDo { :each |
			sum := (sum + each).mod(tuningSize, 1);
			answer.add!(sum)
		};
		answer
	}

	tuningSize { :self |
		self.intervals.sum
	}

}

+List {

	Scale { :intervals :description :startIndex |
		uncheckedScale(intervals, description, startIndex)
	}

	Scale { :intervals :description |
		Scale(intervals, description, 1)
	}

	[Scale, asScale] { :intervals |
		Scale(intervals, '*undescribed scale*', 1)
	}

}

+String {

	namedScale { :self |
		let answers = self.namedScaleList;
		(answers.size != 1).if {
			self.error('namedScale: no such singular scale')
		} {
			answers[1]
		}
	}

	namedScaleList { :self |
		let answer = system.scalaScaleArchive.select { :each |
			each.nameList.includes(self)
		};
		answer.isEmpty.if {
			self.error('namedScaleList: no such scale')
		} {
			answer
		}
	}

}

+List {

	scaleNameList { :self |
		system
		.scalaScaleArchive
		.detect { :each |
			each.intervals = self
		}.nameList
	}

	scaleNameList { :self :count |
		self.scaleNameList.take(count)
	}

}

+@Number {

	momentOfSymmetry { :generator :period :maxDepth |
		let i = generator;
		let j = period - generator;
		let nextPair = { :pair |
			let [i, j] = pair;
			(i < j).if { [i, j - i] } { [i - j, j] }
		};
		let depth = 1;
		let answer = [[i, j]];
		{
			let previousLevel = answer.last;
			let k = i.max(j);
			let [p, q] = [i, j].nextPair;
			let nextLevel = previousLevel.copyReplaceAllWith([k], [p, q]);
			[i, j] := [p, q];
			depth := depth + 1;
			( i ~ j | { i ~ 0 } | { j ~ 0 } | { depth > maxDepth } ).if {
				false
			} {
				answer.add!(nextLevel);
				true
			}
		}.whileTrue;
		answer
	}

	momentOfSymmetry { :generator :period |
		momentOfSymmetry(generator, period, 24)
	}

	momentOfSymmetryPattern { :generator :period :alpha :beta |
		let x = period - generator;
		let y = period - (x * 2);
		momentOfSymmetryXy(x, y, alpha, beta)
	}

	momentOfSymmetryPattern { :generator :period |
		generator.momentOfSymmetryPattern(period, 'L', 's')
	}

	momentOfSymmetryXy { :x :y :l :s |
		let answer = '';
		(x = 1 | { y = 1 }).if {
			(x = 1 & { y = 1 }).if {
				answer := l ++ s
			} {
				(x = 1 & { y > 1 }).if {
					answer := [l, List(y, s)].stringJoin
				} {
					(x > 1 & { y = 1 }).if {
						answer := [List(x, l), s].stringJoin
					} {
						'momentOfSymmetryXy'.error
					}
				}
			}
		} {
			let k = x.gcd(y);
			(k != 1).if {
				let m = momentOfSymmetryXy(x // k, y // k, l, s);
				answer := List(k, m).stringJoin
			} {
				(k = 1).if {
					let m1 = min(x, y);
					let m2 = max(x, y);
					let z = m2 % m1;
					let w = m1 - z;
					let prescale = momentOfSymmetryXy(z, w, l, s);
					let lRule = '';
					let sRule = '';
					(x < y).ifTrue {
						prescale.reverse
					};
					(x > y).if {
						lRule := [List(ceiling(m2 / m1), l), s].stringJoin;
						sRule := [List(floor(m2 / m1), l), s].stringJoin
					} {
						lRule := [l, List(ceiling(m2 / m1), s)].stringJoin;
						sRule := [l, List(floor(m2 / m1), s)].stringJoin
					};
					prescale.characters.do { :step |
						(step = l).if {
							answer := answer ++ lRule
						} {
							(step = s).if {
								answer := answer ++ sRule
							} {
								'momentOfSymmetryXy'.error
							}
						}
					}
				} {
					'momentOfSymmetryXy'.error
				}
			}
		};
		answer
	}

}

+Fraction {

	momentOfSymmetry { :self |
		momentOfSymmetry(self.numerator, self.denominator)
	}

}

+List {

	horogramDrawing { :self |
		self.circularPartitionsDrawing
	}

	horogramDrawingTable { :self |
		let period = self.anyOne.sum;
		(self ++ [List(period, 1)]).integerPartitionsTable
	}

	rectangularHorogramDrawing { :self |
		self.rectangularPartitionsDrawing
	}

}

+List {

	degreeToKey { :scale :operand :stepsPerOctave |
		operand.atNumberOrElementwise { :fractionalScaleDegree |
			let scaleDegree = fractionalScaleDegree.round;
			let accidental = (fractionalScaleDegree - scaleDegree) * 10;
			let baseKey = (
				stepsPerOctave
				* (scaleDegree.quotientBy(scale.size, floor/1))
			) + scale.atWrap(scaleDegree + 1);
			(accidental = 0).if {
				baseKey
			} {
				baseKey + (accidental * (stepsPerOctave / 12.0))
			}
		}
	}

}
