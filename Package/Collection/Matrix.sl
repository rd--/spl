/* Requires: List Map NumericArray Float */

+[List, NumericArray] {

	columnCount { :self |
		let [_, j] = self.shape;
		j
	}

	isColumnVector { :self |
		self.isMatrix & {
			self.numberOfColumns = 1
		}
	}

	isInvolutoryMatrix { :m |
		m.isSquareMatrix & {
			let i = m.inverse;
			m.isVeryClose(i)
		}
	}

	isRowVector { :self |
		self.isMatrix & {
			self.numberOfRows = 1
		}
	}

	isSquareMatrix { :self |
		self.isMatrix & {
			let [m, n] = self.shape;
			m = n
		}
	}

	numberOfColumns { :self |
		let [_, n] = self.dimensions(2L);
		n
	}

	numberOfRows { :self |
		let [m, _] = self.dimensions(2L);
		m
	}

	rowCount { :self |
		let [i, _] = self.shape;
		i
	}

}

+List {

	antidiagonal { :self :k |
		diagonalOrAntidiagonal(self, k, true)
	}

	antidiagonal { :self |
		self.antidiagonal(0)
	}

	antidiagonals { :self |
		let [r, c] = self.shape;
		Range(c - 1, 1 - r, -1).collect { :n |
			self.antidiagonal(n)
		}
	}

	arnoldsCatMap { :a :k |
		let b = a.shape.zeroes;
		k.timesRepeat {
			arnoldsCatMapInto!(a, b);
			[b, a] := [a, b]
		};
		a
	}

	arnoldsCatMap { :a |
		a.arnoldsCatMap(1)
	}

	arnoldsCatMapInto! { :a :b |
		let [h, w] = a.shape;
		{ :x :y |
			let p = (2 * x + y).mod(w, 1);
			let q = (x + y).mod(h, 1);
			b[q][p] := a[y][x]
		}.table(1:w, 1:h)
	}

	assertIsMatrix { :self :context |
		self.assert(context) {
			self.isMatrix
		}
	}

	assertIsSquareMatrix { :self :context |
		self.assert(context) {
			self.isSquareMatrix
		}
	}

	cayleyMengerDeterminant { :self |
		let n = self.size - 1;
		let z = (-1 ^ (n + 1)) / (n.factorial.square * (2 ^ n));
		(z * self.cayleyMengerMatrix.determinant).abs.sqrt
	}

	cayleyMengerMatrix { :self |
		let m = self.distanceMatrix(
			self,
			squaredEuclideanDistance/2
		).arrayPad([1 0; 1 0], 1);
		m[1][1] := 0;
		m
	}

	centerMatrix { :self :operand :x |
		let [r, c] = operand;
		self.collect { :each |
			each.centerList(c, x)
		}.centerList(r, List(c, x))
		.collect(copy/1)
	}

	column { :self :anInteger |
		self.atMatrixOrElementwise { :each |
			let [m, n] = each.shape;
			anInteger.isBetween(1, n).if {
				1.to(m).collect { :i |
					each[i][anInteger]
				}
			} {
				self.error('column: illegal index', [anInteger])
			}
		}
	}

	columnVector { :self |
		self.isVector.if {
			self.collect(enclose/1)
		} {
			self.error('columnVector')
		}
	}

	columns { :self :aList |
		self.atMatrixOrElementwise { :each |
			let [m, n] = each.shape;
			aList.allSatisfy { :each |
				each.isBetween(1, n)
			}.if {
				1.to(m).collect { :i |
					aList.collect { :j |
						each[i][j]
					}
				}
			} {
				self.error('columns: illegal index', [aList])
			}
		}
	}

	columnsCollect { :self :aFunction/1 |
		let [m, n] = self.shape;
		1.to(n).collect { :i |
			aFunction(self.column(i))
		}
	}

	cyclicDiagonals { :m |
		let [r, c] = m.shape;
		1:c.collect { :i |
			1:r.collect { :j |
				m[j.mod(r, 1)][(i + j - 1).mod(c, 1)]
			}
		}
	}

	designMatrix { :self :aFunction/1 |
		let [m, n] = self.shape;
		self.submatrix(
			[1 .. m],
			[1 .. n - 1]
		).collect { :each |
			[1] ++ aFunction(each)
		}
	}

	diagonal { :self :k |
		diagonalOrAntidiagonal(self, k, false)
	}

	diagonal { :self |
		self.diagonal(0)
	}

	diagonalIrregular { :self |
		1.toCollect(self.size) { :i |
			self[i][i]
		}
	}

	diagonalOrAntidiagonal { :self :k :antidiagonal |
		let [r, c] = self.shape;
		let u = min(r, c);
		let v = min(k, 0);
		let w = max(k, 0);
		let l = (k < 0).if { r + k } { c - k }.min(u);
		1.to(l).collect { :i |
			let j = i + w;
			let k = antidiagonal.if { c - j + 1 } { j };
			self.atPath([i - v, k])
		}
	}

	diagonals { :self |
		let [r, c] = self.shape;
		(1 - r).toCollect(c - 1) { :n |
			self.diagonal(n)
		}
	}

	isAntihermitianMatrix { :self |
		self.isVeryClose(self.conjugateTranspose.negate)
	}

	isAntisymmetricMatrix { :self |
		self.isSquareMatrix & {
			self = self.transpose.negate
		}
	}

	isBandMatrix { :m :k1 :k2 |
		let [r, c] = m.shape;
		1:r.allSatisfy { :i |
			1:c.allSatisfy { :j |
				(
					j < (i - k1) | {
						j > (i + k2)
					}
				).if {
					m[i][j] = 0
				} {
					true
				}
			}
		}
	}

	isBisymmetricMatrix { :self |
		self.isSymmetricMatrix & {
			self.isCentrosymmetricMatrix
		}
	}

	isCentrosymmetricMatrix { :self |
		self.isSquareMatrix & {
			let e = self.size.exchangeMatrix;
			self.dot(e) = e.dot(self)
		}
	}

	isDiagonalMatrix { :self :k |
		(self.rank = 2) & {
			self.deepIndices.allSatisfy { :index |
				let [i, j] = index;
				(i + k = j) | {
					self[i][j].isVeryClose(0)
				}
			}
		}
	}

	isDiagonalMatrix { :self |
		self.isDiagonalMatrix(0)
	}

	isGilbertSquare { :m |
		m.isLatinSquare & {
			let p = (m ++ m.transpose).collect { :x |
				x.partition(2, 1)
			}.catenate.sort;
			let q = m.size.gilbertSquareDigrams.replicate(
				2
			);
			p = q
		}
	}

	isHermitianMatrix { :self |
		self.isVeryClose(self.conjugateTranspose)
	}

	isIntegerMatrix { :self |
		self.isMatrix & {
			self.deepAllSatisfy(isIntegerValuedNumber/1)
		}
	}

	isLatinSquare { :self |
		self.isSquareMatrix & {
			let x = self.first;
			(self ++ self.transpose).allSatisfy { :each |
				each.isPermutationOf(x)
			}
		}
	}

	isMagicSquare { :self :requireSumBeMagicConstant |
		self.isSquareMatrix & {
			let r = self.magicSquareSummary;
			let k = requireSumBeMagicConstant.if {
				r['sum']
			} {
				r['diagonalSum']
			};
			r['rowSums'].allEqualTo(k) & {
				r['columnSums'].allEqualTo(k) & {
					r['diagonalSum'] = k & {
						r['anitdiagonalSum'] = k
					}
				}
			}
		}
	}

	isMagicSquare { :self |
		self.isMagicSquare(true)
	}

	isMatrixOf { :self :elementType |
		(self.arrayDepth >= 2) & {
			self.allSatisfy { :each |
				each.elementType = elementType
			}
		}
	}

	isMutuallyOrthogonalLatinSquareSet { :self |
		let shape = self.anyOne.shape;
		self.allSatisfy { :m |
			m.shape = shape & {
				m.isLatinSquare
			}
		} & {
			let c = Set([], =);
			shape.shapeIndices.noneSatisfy { :i |
				let x = self.collect { :m |
					m.atPath(i)
				};
				let r = c.includes(x);
				r.ifFalse {
					c.add!(x)
				};
				r
			}
		}
	}

	isPermutationMatrix { :m |
		m.isSquareMatrix & {
			let [_, c] = m.shape;
			let e = [0L -> (c - 1L), 1L -> 1L];
			m.allSatisfy { :r |
				r.sortedElements(=) = e
			}
		}
	}

	isSignatureMatrix { :self |
		self.isDiagonalMatrix & {
			self.diagonal.allSatisfy { :n |
				n.abs = 1L
			}
		}
	}

	isSymmetricMatrix { :self |
		self.isSquareMatrix & {
			self = self.transpose
		}
	}

	isTridiagonalMatrix { :m |
		m.isBandMatrix(1, 1)
	}

	magicSquareSummary { :self |
		let n = self.size;
		let mu = n * (n * n + 1) / 2;
		let v = List(n, 1);
		(
			sum: mu,
			rowSums: self.dot(v),
			columnSums: v.dot(self),
			diagonalSum: self.diagonal.sum,
			anitdiagonalSum: self.antidiagonal.sum,
			rank: self.matrixRank
		)
	}

	matrixNeighbours { :shape :n :c |
		n.collectThenSelect { :x |
			c + x
		} { :x |
			x[1].isBetween(1, shape[1]) & {
				x[2].isBetween(1, shape[2])
			}
		}
	}

	matrixNeighboursDo { :shape :n :c :f/2 |
		matrixNeighbours(shape, n, c).do { :i |
			f(i[1], i[2])
		}
	}

	matrixPrintString { :self |
		self.matrixPrintString(4)
	}

	matrixPrintString { :self :decimalPlaces |
		let [m, n] = self.shape;
		let print/1 = self.isIntegerMatrix.if {
			integerString/1
		} {
			{ :n |
				n.decimalStringToScale(decimalPlaces)
			}
		};
		let header = [m, '×', n].stringJoin;
		let table = self.deepCollect(print/1);
		let columnWidth = table.flatten.collect(size/1).max;
		let text = table.collect { :row |
			'   ' ++ row.collect { :each |
				each.padLeft([columnWidth], ' ')
			}.stringJoin('   ')
		};
		([header/*, '   '*/] ++ text).unlines
	}

	matrixRotate { :self :k |
		k.caseOf(
			[
				0L -> { self.copy },
				1L -> { self.transpose.reverse },
				2L -> { self.reverse.collect(reverse/1) },
				3L -> { self.transpose.collect(reverse/1) }
			]
		) {
			self.error('List>>matrixRotate: k not 0,1,2,3')
		}
	}

	matrixRotate { :self |
		self.matrixRotate(1L)
	}

	repeatMatrix { :self :d |
		let k = d.size;
		let m = self;
		1L.toDo(k) { :i |
			m := List(d[i], m).join(i)
		};
		m
	}

	row { :self :anInteger |
		self.atMatrixOrElementwise { :each |
			let [m, n] = each.shape;
			anInteger.isBetween(1L, m).if {
				each[anInteger]
			} {
				self.error('row: illegal index', [anInteger])
			}
		}
	}

	rowVector { :self |
		self.isVector.if {
			[self]
		} {
			self.error('rowVector')
		}
	}

	rows { :self :aList |
		self.atMatrixOrElementwise { :each |
			let [m, n] = each.shape;
			aList.allSatisfy { :each |
				each.isBetween(1, m)
			}.if {
				each.atAll(aList)
			} {
				self.error('rows: illegal index', [aList])
			}
		}
	}

	submatrix { :self :r :c |
		{ :i :j |
			self[i][j]
		}.table(r, c)
	}

}

+List {

	antidiagonalMatrix { :self |
		let k = self.size;
		let answer = [k, k].zeroMatrix;
		1.toDo(k) { :each |
			answer[k - each + 1][each] := self[k - each + 1]
		};
		answer
	}

	binaryMatrix { :onesMatrix :shape |
		let [m, n] = shape;
		let answer = shape.zeroMatrix;
		1.toDo(m) { :i |
			onesMatrix[i].do { :j |
				answer[i][j] := 1
			}
		};
		answer
	}

	binaryMatrix { :onesMatrix |
		let m = onesMatrix.size;
		let n = onesMatrix.catenate.max;
		onesMatrix.binaryMatrix([m, n])
	}

	blockDiagonalMatrix { :d |
		let n = d.size;
		let s = d.collect(shape/1);
		let answer = [];
		1.toDo(n) { :i |
			1.toDo(d[i].size) { :j |
				answer.add!(
					1.to(n).collectCatenate { :k |
						(i = k).if {
							d[i][j]
						} {
							List(s[k][2], 0)
						}
					}
				)
			}
		};
		answer
	}

	circulantMatrix { :self |
		1.to(self.size).collect { :i |
			self.rotateRight(i)
		}
	}

	condensedDistanceMatrix { :self :aFunction/2 |
		let k = self.size;
		let answer = [];
		1.toDo(k - 1) { :i |
			let row = [];
			(i + 1).toDo(k) { :j |
				row.add!(aFunction(self[i], self[j]))
			};
			answer.add!(row)
		};
		answer
	}

	diagonalMatrix { :self :k :shape |
		let [m, n] = shape;
		let r = k.min(0).abs;
		let c = k.max(0);
		let answer = [m, n].zeroMatrix;
		1.toDo(self.size) { :each |
			answer[each + r][each + c] := self[each]
		};
		answer
	}

	diagonalMatrix { :self :k |
		let n = self.size + k.abs;
		self.diagonalMatrix(k, [n n])
	}

	diagonalMatrix { :self |
		self.diagonalMatrix(0)
	}

	distanceMatrix { :u :v :aFunction/2 |
		aFunction/2.table(u, v)
	}

	distanceMatrix { :u :v |
		distanceMatrix(u, v, euclideanDistance/2)
	}

	distanceMatrix { :u |
		distanceMatrix(u, u)
	}

	gaussianMatrix { :r :sigma |
		let [r1, r2] = r;
		let [sigma1, sigma2] = sigma;
		let p = (-0.5 * [r1.- ..  r1].square / sigma1.square).exp;
		let q = (-0.5 * [r2.- ..  r2].square / sigma2.square).exp;
		let k = p.outerProduct(q);
		k / k.deepSum
	}

	helicalScanIndicesDo { :shape :step :aFunction/3 |
		let [r, c] = shape;
		let [p, q] = step;
		let i = 1;
		let j = 1;
		let k = 1;
		(r * c).timesRepeat {
			aFunction(i, j, k);
			i := (i + p).mod(r, 1);
			j := (j + q).mod(c, 1);
			k := k + 1
		}
	}

	helicalScanMatrix { :self :shape :step |
		let m = shape.constantArray(nil);
		shape.helicalScanIndicesDo(step) { :i :j :k |
			m[i][j] := self[k]
		};
		m
	}

	helicalScanMatrix { :self :shape |
		self.helicalScanMatrix(shape, [1 1])
	}

	helicalScanMatrixData { :self :step |
		let shape = self.shape;
		let a = List(shape.product, nil);
		shape.helicalScanIndicesDo(step) { :i :j :k |
			a[k] := self[i][j]
		};
		a
	}

	helicalScanMatrixData { :self |
		self.helicalScanMatrixData([1 1])
	}

	identityMatrix { :shape |
		let [m, n] = shape;
		let answer = [m, n].zeroMatrix;
		1.toDo(n.min(m)) { :each |
			answer[each][each] := 1L
		};
		answer
	}

	krenekRotationalArray { :a :m |
		0.toCollect(a.size - 1) { :i |
			let b = a.rotateLeft(i);
			b - b[1] + a[1] % m
		}
	}

	singleEntryMatrix { :shape :index :x |
		let m = shape.zeroMatrix;
		m.atPathPut!(index, x);
		m
	}

	zeroMatrix { :shape |
		shape.constantArray(0L)
	}

	zigzagIndices { :shape |
		let [r, c] = shape;
		let h = 0;
		let v = 0;
		let o = [];
		let step = { :a :b |
			o.add!([v + 1, h + 1]);
			v := v + a;
			h := h + b
		};
		{ v < r & { h < c } }.whileTrue {
			(((h + v) % 2) = 0).if {
				(v = 0).if {
					(h = (c - 1)).if {
						step(1, 0)
					} {
						step(0, 1)
					}
				} {
					(h = (c - 1) & { v < r }).if {
						step(1, 0)
					} {
						step(-1, 1)
					}
				}
			} {
				(v = (r - 1) & { h <= (c - 1) }).if {
					step(0, 1)
				} {
					(h = 0).if {
						(v = (r - 1)).if {
							step(0, 1)
						} {
							step(1, 0)
						}
					} {
						step(1, -1)
					}
				};
				(v = (r - 1) & { h = (c - 1) }).ifTrue {
					step(1, 1)
				}
			}
		};
		o
	}

	zigzagMatrix { :shape |
		let i = 1;
		let answer = shape.zeroMatrix;
		shape.zigzagIndices.do { :each |
			answer.atPathPut!(each, i);
			i := i + 1
		};
		answer
	}

	zigzagScan { :m |
		let answer = [];
		m.shape.zigzagIndices.do { :i |
			answer.add!(m.atPath(i))
		};
		answer
	}

}

+[Integer, @SmallInteger] {

	antidiagonalRank { :y :x |
		(x + y - 2L) * (x + y - 1L) // 2L + y
	}

	antidiagonalUnrank { :k |
		(k - 1L).antidiagonalUnrankZeroIndexed + 1L
	}

	antidiagonalUnrankZeroIndexed { :k |
		let s = (((8L * k + 1L).sqrt - 1L) // 2L);
		let t = (s * (s + 1L)) // 2L;
		let r = k - t;
		let c = s - r;
		[r, c]
	}

	identityMatrix { :self |
		[self, self].identityMatrix
	}

	vedicSquare { :self |
		let l = 1L.to(self);
		{ :i :j |
			(i * j).positiveResidue(self)
		}.table(l, l)
	}

	zeroMatrix { :self |
		[self self].zeroMatrix
	}

}

+List {

	antidiagonalRank { :self |
		self.atVectorOrElementwise { :x |
			let [r, c] = x;
			antidiagonalRank(r, c)
		}
	}

}

+[Integer, @SmallInteger] {

	antidiagonalIndices { :k |
		let answer = [];
		k.antidiagonalIndicesDo { :i :j |
			answer.add!([i, j])
		};
		answer
	}

	antidiagonalIndicesDo { :k :aFunction/2 |
		let m = 1L;
		let n = 1L;
		{
			k > 0L
		}.whileTrue {
			aFunction(m, n);
			k := k - 1L;
			(n = 1).if {
				n := m + 1L;
				m := 1L
			} {
				m := m + 1L;
				n := n - 1L
			}
		}
	}

	aztecDiamondMatrix { :n |
		let m = 2 * n;
		1:m.collect { :r |
			1:m.collect { :c |
				((r - n - 0.5).abs + (c - n - 0.5).abs <= n).boole
			}
		}
	}

	boxMatrix { :self |
		let r = self.ceiling;
		let n = r * 2 + 1;
		{ :i :j | 1 }.table(1.to(n), 1.to(n))
	}

	cartesianIndexToDiagonalIndex { :i :j |
		let a = i.triangularNumber;
		let b = Range(i, i + j - 2L, 1L);
		a + b.sum
	}

	crossMatrix { :self |
		let r = self.ceiling;
		let n = r * 2 + 1;
		let c = [r, r];
		{ :i :j |
			([i - 1, j - 1].editDistance(c) <= 1).boole
		}.table(1.to(n), 1.to(n))
	}

	diagonalIndexToCartesianIndex { :n |
		let a = 0.5 + (2.0 * n).sqrt;
		let b = 1.5 + (2.0 * n).sqrt;
		let i = n - binomial(a.floor.L, 2L);
		let j = binomial(b.floor.L, 2L) - n + 1L;
		[i, j]
	}

	diamondMatrix { :self |
		let r = self.ceiling;
		let n = r * 2 + 1;
		let c = [r, r];
		let l = (self + 0.5).abs;
		{ :i :j |
			([i - 1, j - 1].manhattanDistance(c) <= l).boole
		}.table(1.to(n), 1.to(n))
	}

	diskMatrix { :self |
		let r = self.ceiling;
		let n = r * 2 + 1;
		let c = [r, r];
		let l = (self + 0.5).abs;
		{ :i :j |
			([i - 1, j - 1].euclideanDistance(c) <= l).boole
		}.table(1.to(n), 1.to(n))
	}

	evoluteSpiralMatrix { :n |
		[1L .. n ^ 2L].permute(
			[
				[n ^ 2L + 1L] // 2,
				{ :j :i |
					let k = (-1L ^ j) * i;
					List(j, k)
				}.table(1L.to(n), [-1L, n])
			].flatten.take(n ^ 2L).accumulate
		).partition(n)
	}

	gaussianMatrix { :r :sigma |
		[r r].gaussianMatrix([sigma sigma])
	}

	gaussianMatrix { :r |
		r.gaussianMatrix(r / 2)
	}

	gaussianVector { :r :sigma |
		let k = (-0.5 * [r.- ..  r].square / sigma.square).exp;
		k / k.sum
	}

	gilbertSquareDigrams { :k |
		[1 .. k].tuples(2).select(isDuplicateFree/1)
	}

	magicHexagon { :n |
		n.caseOf(
			[
				1 -> { [1] },
				3 -> {
					[
						0  0  3 17 18;
						0 19  7  1 11;
						16  2  5  6  9;
						12  4  8 14  0;
						10 13 15  0  0
					]
				}
			]
		) {
			n.error('magicHexagon')
		}
	}

	magicSquare { :self |
		(self < 3).if {
			self.error ('magicSquare: n < 3')
		} {
			let n = self;
			let symmetricSwap = { :m :l |
				let i = l.tuples(2);
				let k = i.size // 2;
				let j = [
					i.take(k),
					i.reverse.take(k)
				];
				m.swapAllWith!(j.transpose)
			};
			let columnSwaps = { :m :i :j :c |
				i.withDo(j) { :p :q |
					m.swapPathWith!([p c], [q c])
				}
			};
			[
				{ n % 2 = 1 } -> {
					let z = [1 .. n * n];
					let shift = (z - 1 / n).floor;
					let c = (z - shift + ((n - 3) / 2)) % n;
					let r = (z.reverse + (2 * shift)) % n;
					let m = (c * n + r + 1).ordering;
					m.reshape([n n]).transpose
				},
				{ n % 4 = 0 } -> {
					let z = [1 .. n * n];
					let m = z.reshape([n n]);
					m.symmetricSwap([1, 5 .. n] ++ [4, 8  .. n]);
					m.symmetricSwap([2, 6 .. n] ++ [3, 7  .. n]);
					m
				},
				{ n % 4 = 2 } -> {
					let l = n // 2; /* m */
					let z = l.magicSquare;
					let m = [[z, z + (2 * l * l)], [z + (3 * l * l), z + (l * l)]].arrayFlatten;
					let k = (l - 1) // 2;
					let i = [1 .. k] ++ [k + 2 .. l];
					(k > 1).ifTrue {
						let p = [1 .. l];
						let q = [2 .. k] ++ [n - k + 2 .. n];
						m.replaceSubarray([p ++ (p + l), q], m.submatrix((p + l) ++ p, q))
					};
					m.columnSwaps(i, i + l, 1);
					m.columnSwaps([k + 1], [k + 1 + l], k + 1);
					m
				}
			].which
		}
	}

	spiralMatrix { :n |
		let [dx, dy] = [1, 0];
		let [x, y] = [1, 1];
		let answer = { List(n, nil) } ! n;
		1.toDo(n ^ 2) { :i |
			let [nx, ny] = [x + dx, y + dy];
			answer[x][y] := i;
			[
				{ 1 <= nx },
				{ nx <= n },
				{ 1 <= ny },
				{ ny <= n },
				{ answer[nx][ny] = nil }
			].&.if {
				[x, y] := [nx, ny]
			} {
				[dx, dy] := [dy.-, dx];
				[x, y] := [x + dx, y + dy]
			}
		};
		answer
	}

}

+Map {

	binaryMatrix { :onesMap :shape |
		let [m, n] = shape;
		let answer = shape.zeroMatrix;
		onesMap.keysDo { :i |
			onesMap[i].do { :j |
				answer[i][j] := 1
			}
		};
		answer
	}

}

+List {

	bakTangWiesenfeldModel { :p :i :monitor/2 |
		let shape = p.shape;
		let n = 2.vonNeumannNeighborhood(1);
		let f = { :x :y |
			monitor(x, y);
			(p[x][y] >= 4).ifTrue {
				p[x][y] := p[x][y] - 4;
				shape.matrixNeighboursDo(
					n,
					[x y]
				) { :i :j |
					p[i][j] := p[i][j] + 1;
					(p[i][j] >= 4).ifTrue {
						f(i, j)
					}
				};
				f(x, y)
			}
		};
		f(i[1], i[2])
	}

	bakTangWiesenfeldModel { :p :i |
		bakTangWiesenfeldModel(p, i) { :x :y | nil }
	}

}
