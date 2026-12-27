/* Requires: Decimal Interval */

Plot : [Object] {

	| pageList format options |

	LineDrawing { :self |
		self.format.caseOf(
			[
				'array' -> {
					self.arrayColourGrid.LineDrawing
				},
				'matrix' -> {
					self.matrixColourGrid.LineDrawing
				}
			]
		) {
			self.columnCount.caseOf(
				[
					1L -> {
						self.lineDrawingY
					},
					2L -> {
						self.lineDrawingXy
					},
					3L -> {
						self.lineDrawingXyz
					}
				]
			) {
				self.unimplementedCase('LineDrawing')
			}
		}
	}

	arrayColourGrid { :self |
		let [contents] = self.pageList;
		self.assertScaleIsLinear;
		ColourGrid(contents)
	}

	assertScaleIsLinear { :self |
		(self.scale = 'linear').ifFalse {
			self.error('scale not linear')
		}
	}

	columnCount { :self |
		let counts = self.pageList.collect { :each |
			let [rowCount, columnCount] = each.shape;
			columnCount
		}.nub;
		(counts.size = 1L).if {
			counts.anyOne
		} {
			self.error('columnCount: pages have differing column counts')
		}
	}

	drawing { :self |
		/* The array and matrix cases are to retain the distinct direct form.  The Help/Image files are currently stored in the direct form. */
		self.format.caseOf(
			[
				'array' -> {
					self.arrayColourGrid.drawing
				},
				'graph' -> {
					let [graph] = self.pageList;
					graph.dotDrawing(self.options)
				},
				'matrix' -> {
					self.matrixColourGrid.drawing
				}
			]
		) {
			self.LineDrawing.drawing
		}
	}

	height { :self |
		self.options.atIfAbsent('height') {
			100.0
		}
	}

	heightMutate! { :self :aNumber Float |
		self.options.put!('height', aNumber)
	}

	lineDrawingXy { :self |
		let segments = self.pageList.collect { :each |
			each.segmentPlotData(
				self.scale.scaleFunction
			)
		}.catenate;
		let r = segments.catenate.coordinateBoundingBox.Rectangle;
		let w = r.width;
		let h = r.height;
		let dataRatio = w / h;
		let aspectRatio = ((dataRatio - 1.0).abs < 0.075).if {
			dataRatio
		} {
			1.0.goldenRatio
		};
		let xScalar = aspectRatio / dataRatio;
		let scaledSegments = segments.collect { :each |
			each * [[xScalar, 1.0]]
		};
		let items = [];
		let gen/1 = self.format.caseOf(
			(
				'discrete': {
					{ :p |
						p.collect { :each |
							let [x, y] = each;
							Line([x 0.0; x y])
						}
					}
				},
				'line': {
					{ :p |
						[p.Line]
					}
				},
				'pointLine': {
					{ :p |
						[p.Line, p.PointCloud]
					}
				},
				'scatter': {
					{ :p |
						[p.PointCloud]
					}
				}
			)
		);
		/*
		r.includesY(0.0).ifTrue {
			items.add!(Point([r.left * xScalar, 0.0]))
		};
		r.includesX(0.0).ifTrue {
			items.add!(Point([0.0, r.upper]))
		};
		*/
		scaledSegments.do { :each |
			items.addAll!(each.gen)
		};
		LineDrawing(items, (height: self.height))
	}

	lineDrawingXyz { :self |
		(self.format = 'line').if {
			let p/1 = AxonometricProjection(
				1/6.pi, 0.0, 0.0,
				0.5, 1.0, 1.0
			).unaryFunction;
			let t = { :list |
				list.collect { :each |
					let [x, y, z] = each;
					p([x.negate, z, y.negate])
				}
			};
			let l = self.pageList.collect { :each |
				each.t.Line
			};
			LineDrawing(l, (height: self.height))
		} {
			self.error('n×3 matrix: format must be line')
		}
	}

	lineDrawingY { :self |
		Plot(
			self.pageList.collect { :each |
				each.withIndexCollect { :item :x |
					let [y] = item;
					[x, y]
				}
			},
			self.format
		).LineDrawing
	}

	log { :self |
		self.options['scale'] := 'log';
		self
	}

	logScale { :self |
		self.options['scale'] := 'logScale';
		self
	}

	matrixColourGrid { :self |
		let [contents] = self.pageList;
		ColourGrid(
			contents.deepCollect(
				self.scale.scaleFunction
			).greyscaleMatrix
		)
	}

	pageCount { :self |
		self.pageList.size
	}

	scale { :self |
		self.options.atIfAbsent('scale') {
			'linear'
		}
	}

}

+String {

	scaleFunction { :self |
		self.caseOf(
			[
				'linear' -> { identity/1 },
				'log' -> { log/1 },
				'logScale' -> { logScale/1 }
			]
		)
	}

}

+List {

	arrayPlot { :self :colourFunction/1 |
		self
		.deepCollect(colourFunction/1)
		.arrayPlot
	}

	arrayPlot { :self |
		[self].Plot('array')
	}

	autocorrelationPlot { :y :k |
		y.correlationFunction([0L .. k]).discretePlot
	}

	autocorrelationPlot { :y |
		let k = (y.size.log(10L) * 10.0).floor.max(1L);
		y.autocorrelationPlot(k)
	}

	circularMatrixPlot { :self |
		let [m, n] = self.shape;
		let theta = 2.0.pi / m;
		let c = self.greyscaleMatrix;
		{ :i :j |
			AnnotatedGeometry(
				AnnulusSector(
					[0.0, 0.0],
					[j, j + 1.0],
					[theta * (i - 1.0), theta * i]
				),
				(fillColour: c[i][j])
			)
		}.table(1L.to(m), 1L.to(n)).LineDrawing
	}

	complexListPlot { :self |
		self.flatten.realImaginary.scatterPlot
	}

	complexPlot { :self :k :aFunction/1 |
		complexPlotBy(self, k, arg/1, aFunction/1)
	}

	complexPlot { :self :aFunction/1 |
		let k = 100L;
		complexPlot(self, k, aFunction/1)
	}

	complexPlotBy { :self :k :aspect/1 :aFunction/1 |
		let [min, max] = self;
		let colourFunction/1 = (
			system
			.colourGradients['Kovesi']['Cyclic-Mygbm-30-95-C78S25']
			.unaryFunction
		);
		let r = (min.real -- max.real).subdivide(k);
		let i = (min.imaginary -- max.imaginary).subdivide(k);
		{ :x :y |
			let z = Complex(y, x);
			colourFunction(aFunction(z).aspect / 2.0.pi + 0.5)
		}.table(i, r).reverse.Pixelmap
	}

	densityHistogramPlot { :d :b1 :b2 |
		d.binCounts(b1, b2).transpose.reverse.matrixPlot
	}

	densityHistogramPlot { :d |
		let [p, q] = d.minMax;
		let [x1, y1] = p;
		let [x2, y2] = q;
		let k = 11.0;
		let x3 = (x2 - x1) / k;
		let y3 = (y2 - y1) / k;
		let b1 = [x1, x2 + x3, x3];
		let b2 = [y1, y2 + y3, y3];
		densityHistogramPlot(d, b1, b2)
	}

	discretePlot { :self |
		self.typedPlot('discrete')
	}

	fftPlot { :x :n :m :s |
		let a = x.fft(n) / (x.size / 2.0);
		let b = (a / a.abs.max).abs;
		let c = m.caseOf(
			(
				'Half': { b.first(n // 2) },
				'Centered': { b.fftShift }
			)
		);
		let d = c.max(1.0E-6).abs;
		let e = s.caseOf(
			(
				'Linear': { d },
				'Logarithmic': { 20.0 * d.log(10) }
			)
		);
		e.linePlot
	}

	fftPlot { :x |
		x.fftPlot(x.size.nextPowerOfTwo)
	}

	graphPlot { :self |
		self.nest.Plot('graph', (method: 'neato'))
	}

	histogramListPlot { :self |
		let [b, y] = self;
		let x = b.adjacentPairsCollect { :i :j |
			i + ((j - i) / 2.0)
		};
		[x, y].transpose.discretePlot
	}

	histogramPlot { :self |
		self.histogramList.histogramListPlot
	}

	histogramPlot { :self :binSpecification |
		self.histogramList(binSpecification).histogramListPlot
	}

	intervalPlot { :self |
		let a = self.collect(min/1).min;
		let b = self.collect(max/1).max;
		let c = (b - a).abs;
		let k = self.size;
		(self / c).withIndexCollect { :y :i |
			let x = (i / k) * 1.618;
			[
				Point[x y.median],
				Line[x y.min; x y.max]
			]
		}.LineDrawing
	}

	lagPlot { :self :d |
		let k = self.size;
		let n = k - d;
		let y = self.copyFromTo(1L, n);
		let x = self.copyFromTo(1L + d, k);
		[x, y].transpose.scatterPlot
	}

	linePlot { :self |
		self.typedSwitchingPlot('line')
	}

	longitudinalWavePlot { :yCoordinates :displacement |
		let w = 10L;
		let h = 2L;
		let k = yCoordinates.size;
		let xIncrement = w / k;
		let xEquilibrium = k.arithmeticProgression(0.0, xIncrement);
		let xDisplacements = yCoordinates * displacement * (xIncrement / 2.0);
		let xCoordinates = xEquilibrium + xDisplacements;
		[
			xCoordinates.collect { :x |
				Line[x 0.0; x h]
			}
		].LineDrawing(
			(
				height: 35.0
			)
		)
	}

	longitudinalWavePlot { :yCoordinates |
		longitudinalWavePlot(yCoordinates, 1.0)
	}

	matrixPlot { :self |
		[Float(self)].Plot('matrix')
	}

	periodogramPlot { :self |
		self.periodogramArray
		.take(self.size // 2)
		.log
		.linePlot
	}

	pianoRollPlot { :self |
		let [m, n] = self.shape;
		(n >= 3L).if {
			let tMax = self.injectInto(0.0) { :z :each |
				z.max(each[1] + each[2])
			};
			let tScale = 100.0 / tMax.max(20.0);
			let r = self.collect { :each |
				let [t, d, p] = each;
				Rectangle(
					[t * tScale, p],
					[(t + d) * tScale, p + 1.0]
				)
			};
			[
				[
					[0.0, 32.0],
					[0.0, 60.0],
					[0.0, 84.0],
					[tMax * tScale, 60.0]
				].PointCloud,
				r
			].LineDrawing
		} {
			self.error('pianoRollPlot: not at least three-column matrix')
		}
	}

	poincarePlot { :x :n |
		let m = x.size - n;
		1L.toCollect(m) { :i |
			[x[i], x[i + n]]
		}.scatterPlot
	}

	poincarePlot { :x |
		x.poincarePlot(1L)
	}

	pointLinePlot { :self |
		self.typedSwitchingPlot('pointLine')
	}

	polarPlot { :self |
		let k = self.rank;
		(k = 2L).if {
			self.collect(fromPolarCoordinates/1).linePlot
		} {
			(k = 3L).if {
				self.collect { :each |
					each.collect(fromPolarCoordinates/1)
				}.linePlot
			} {
				self.error('polarPlot')
			}
		}
	}

	quantilePlot { :self :aProbabilityDistribution |
		self.quantilePlotData(aProbabilityDistribution).scatterPlot
	}

	quantilePlotData { :self :aProbabilityDistribution |
		let k = self.size;
		let y = self.sort;
		let q/1 = aProbabilityDistribution.quantileFunction;
		let x = (0.0 -- 1.0).discretize(k, q/1);
		let r = y.minMax;
		let i = (r[1] -- r[2]).discretize(50L).List;
		[
			[x, y].transpose,
			[i, i].transpose
		]
	}

	reliefPlot { :self :options |
		let [m, n] = self.shape;
		let [z0, z1] = self.deepMinMax;
		let colourFunction = { :z |
			[z, 0.75, 0.75].hslToRgb
		};
		let data = { :i :j |
			self[i][j]
			.rescale([z0, z1], [0.0, 1.0])
			.colourFunction
		}.table(1L.to(m), 1L.to(n));
		options['dataReversed'].ifFalse {
			data.reverse
		};
		data.Pixelmap
	}

	reliefPlot { :self |
		self.reliefPlot(
			(
				dataReversed: false
			)
		)
	}

	runSequencePlot { :self |
		self.isVector.if {
			self.scatterPlot
		} {
			self.error('runSequencePlot: invalid data')
		}
	}

	scatterPlot { :self |
		self.typedSwitchingPlot('scatter')
	}

	segmentPlotData { :self :aFunction/1 |
		let answer = [];
		let segment = [];
		self.do { :pre |
			let [i, x] = pre; /* Missing values are already coerced to NaN */
			let post = [i, aFunction(x)];
			post.allTrue(isFinite/1).not.if {
				segment.isEmpty.ifFalse {
					answer.add!(segment);
					segment := []
				}
			} {
				segment.add!(post)
			}
		};
		segment.isEmpty.ifFalse {
			answer.add!(segment)
		};
		answer
	}

	signalPlot { :y :i |
		(
			data: y,
			domain: i,
			plotType: 'Line'
		).signalPlot
	}

	signalPlot { :y |
		y.signalPlot(-1.0 -- 1.0)
	}

	spectralPlot { :self |
		let k = self.size;
		let r = (0.025 * k).round;
		let n = k.nextPowerOfTwo;
		let d = self.padRight([n], 0.0);
		let p = (d.fft / n.F).take(n // 2).absSquare;
		p[1L] := 0.0;
		(p * 10.0).gaussianFilter(r).linePlot
	}

	stackedListPlot { :self |
		let level = self[1L];
		let data = [level.copy];
		2L.toDo(self.size) { :i |
			level := level + self[i];
			data.add!(level.copy)
		};
		data.linePlot
	}

	stepPlot { :self |
		self.stepPlotLineData.linePlot
	}

	stepPlotLineData { :self |
		self.isVector.if {
			let answer = [];
			self.withIndexDo { :each :index |
				answer.add!([index, each]);
				answer.add!([index + 1L, each])
			};
			answer
		} {
			self.isMatrix.if {
				let [m, n] = self.shape;
				(n = 2L).if {
					let x1 = self[1L][1L];
					let answer = [];
					self.do { :each |
						let [x2, y] = each;
						answer.add!([x1, y]);
						answer.add!([x2, y]);
						x1 := x2
					};
					answer
				} {
					self.collect(stepPlotLineData/1)
				}
			} {
				self.collect(stepPlotLineData/1)
			}
		}
	}

	surfacePlot { :self :k :aFunction/2 |
		let [u, v] = self;
		let [m, n] = k;
		let i = (u.min -- u.max).subdivide(m);
		let j = (v.min -- v.max).subdivide(n);
		table(aFunction/2, i, j).surfacePlot
	}

	surfacePlot { :self :aFunction/2 |
		self.surfacePlot([15L 15L], aFunction/2)
	}

	surfacePlot { :self |
		self.isMatrix.if {
			let [m, n] = self.shape;
			{ :i :j |
				[i, j, self[i][j]]
			}.table(1L.to(m), 1L.to(n)).surfacePlot
		} {
			let [m, n, _] = self.shape;
			let p = 1L.toCollect(m) { :i |
				1L.toCollect(n) { :j |
					self[i][j]
				}
			};
			let q = 1L.toCollect(n) { :j |
				1L.toCollect(m) { :i |
					self[i][j]
				}
			};
			(p ++ q).linePlot
		}
	}

	timelinePlot { :self |
		self.isVector.if {
			[self].timelinePlot
		} {
			let x0 = self.deepMin;
			let x1 = self.deepMax;
			let k = self.size;
			let y0 = ((x1 - x0) / 4.0).max(k);
			let p = [[x0, k + 2.0]];
			1L.toDo(k) { :i |
				self[i].do { :x |
					p.add!([x, i])
				}
			};
			p.scatterPlot
		}
	}

	typedPlot { :self FloatIrregularArray :format |
		self.isVector.if {
			[self].typedVectorPlot(format)
		} {
			self.isColumnVector.if {
				[self.catenate].typedVectorPlot(format)
			} {
				self.isFloatMatrix.if {
					let [m, n] = self.shape;
					(n <= 3L).if {
						[self].Plot(format)
					} {
						self.typedVectorPlot(format)
					}
				} {
					self.Plot(format)
				}
			}
		}
	}

	typedSwitchingPlot { :self :format |
		self.isArray.if {
			self.typedPlot(format)
		} {
			self.allSatisfy(isVector/1).if {
				self.typedVectorPlot(format)
			} {
				self.typedPlot(format)
			}
		}
	}

	typedVectorPlot { :self :format |
		self.allSatisfy(isVector/1).if {
			self.collect { :each |
				each.withIndexCollect { :y :x |
					[x, y]
				}
			}.Plot(format)
		} {
			self.error('typedVectorPlot: invalid data')
		}
	}

}

+[List, Graph] {

	Plot { :self :format :options |
		newPlot().initializeSlots(self, format, options)
	}

	Plot { :self :format |
		Plot(self, format, Record())
	}

}

+@Collection {

	discreteFunctionPlot { :domain :functionOrFunctionList |
		domain.functionPlot(
			functionOrFunctionList,
			discretePlot/1
		)
	}

	functionPlot { :domain :functionOrFunctionList :plotter/1 |
		functionOrFunctionList.nest.collect { :aFunction/1 |
			domain.collect { :x |
				let y = aFunction(x);
				[
					{ y.isList } -> {
						y
					},
					{ y.isComplex } -> {
						y.realImaginary
					},
					{ y.isMissing } -> {
						y
					},
					{ true } -> {
						[x, y]
					}
				].which
			}
		}.plotter
	}

	functionPlot { :domain :functionOrFunctionList |
		domain.functionPlot(
			functionOrFunctionList,
			linePlot/1
		)
	}

	parametricPlot { :domain :xFunction/1 :yFunction/1 |
		domain.collect { :u |
			let x = xFunction(u);
			let y = yFunction(u);
			[x, y]
		}.linePlot
	}

	polarPlot { :domain :functionOrFunctionList |
		let functionList = functionOrFunctionList.nest.collect { :aFunction/1 |
			{ :t |
				let r = aFunction(t);
				[r, t].fromPolarCoordinates
			}
		};
		domain.functionPlot(functionList)
	}

}

+Interval {

	functionPlot { :domain :divisions :functionOrFunctionList |
		domain
		.subdivide(divisions)
		.functionPlot(functionOrFunctionList)
	}

	functionPlot { :self :functionOrFunctionList |
		self.functionPlot(
			100L,
			functionOrFunctionList
		)
	}

	logLinearPlot { :self :functionOrFunctionList |
		let k = 100L;
		let [a, b] = self.minMax.log;
		let h = (b - a) / (k - 1.0);
		let x = 0L.toCollect(k - 1L) { :i |
			(a + (i * h)).exp
		};
		functionOrFunctionList.nest.collect { :aFunction/1 |
			x.collect { :each |
				aFunction(each)
			}
		}.linePlot
	}

	logPlot { :self :divisions :functionOrFunctionList |
		self.functionPlot(
			divisions,
			functionOrFunctionList
		).log
	}

	logPlot { :self :functionOrFunctionList |
		self.logPlot(
			100L,
			functionOrFunctionList
		)
	}

	parametricPlot { :self :divisions :xFunction/1 :yFunction/1 |
		self.subdivide(divisions).parametricPlot(xFunction/1, yFunction/1)
	}

	parametricPlot { :self :xFunction/1 :yFunction/1 |
		self.parametricPlot(100L, xFunction/1, yFunction/1)
	}

	polarPlot { :domain :divisions :functionOrFunctionList |
		domain
		.subdivide(divisions)
		.polarPlot(functionOrFunctionList)
	}

	polarPlot { :self :functionOrFunctionList |
		self.polarPlot(
			100L,
			functionOrFunctionList
		)
	}

	surfacePlot { :self :k :aFunction/2 |
		let i = self.min;
		let j = self.max;
		[i j; i j].surfacePlot([k k], aFunction/2)
	}

	surfacePlot { :self :aFunction/2 |
		self.surfacePlot(15L, aFunction/2)
	}

}

+Float {

	matlabPeaksFunction { :x :y |
		(3.0 * (1.0 - x).square * (0.0 - x.square - (y + 1.0).square).exp)
		-
		(10.0 * ((x / 5.0) - x.cube- (y ^ 5.0)) * (0.0 - x.square - y.square).exp)
		-
		((1.0 / 3.0) * (0.0 - (x + 1.0).square - y.square).exp)
	}

}

+Function {

	carpetPlot { :f/2 :v :n |
		let [a, b] = v;
		let [i, j] = n;
		let aR = a.resample(i);
		let bR = b.resample(j);
		[
			a.collect { :p |
				bR.collect { :q |
					f(p, q)
				}
			},
			b.collect { :q |
				aR.collect { :p |
					f(p, q)
				}
			}
		].catenate.linePlot
	}

	cobwebPlot { :f/1 :a0 :n |
		let a1 = f(a0);
		let r = [];
		n.timesRepeat {
			let a2 = f(a1);
			r.addAll!([a0 a1; a1 a1; a1 a2]);
			a0 := a1;
			a1 := a2
		};
		r.linePlot
	}

	conformalPlot { :f/1 :v :m :n |
		let [p, q] = v;
		let [i, j] = m;
		{ :a :b |
			let x = Complex(a, b);
			f(x).realImaginary
		}.carpetPlot(
			[
				(p.real -- q.real).discretize(i).List,
				(p.imaginary -- q.imaginary).discretize(j).List
			],
			n
		)
	}

	contourPlot { :self/2 :xList :yList :zList |
		let d = self/2.table(xList, yList);
		let l = List(zList.size, []);
		/* let f = { :p :q | p.euclideanDistance(q).abs < 0.01 }; */
		bourkeContourAlgorithm(
			d,
			xList, yList,
			zList
		) { :x1 :y1 :x2 :y2 :z :k |
			l[k].add!([[x1, y1], [x2, y2]])
		};
		l.collect { :each |
			each.connectLineSegments(~).collect(Line/1)
		}.LineDrawing
	}

	densityPlot { :self/2 :xInterval :yInterval |
		let k = 100L;
		self/2.table(
			xInterval.discretize(k),
			yInterval.discretize(k)
		).reliefPlot(
			(
				dataReversed: true
			)
		)
	}

	unitFunctionPlot { :self/1 :n Integer |
		unitFunctionPlot([self/1], n)
	}

	unitFunctionPlot { :self/1 |
		unitFunctionPlot(self/1, 100L)
	}

	vectorPlot { :self :xInterval :yInterval |
		let [x1, x2] = xInterval.minMax;
		let [y1, y2] = yInterval.minMax;
		let n = 16L;
		let xStep = (x2 - x1) / n;
		let yStep = (y2 - y1) / n;
		let minStep = xStep.min(yStep);
		let coordinateList = { :i :j |
			let x = (x1 + (i * xStep)) + ((j % 2.0) * (xStep / 2.0));
			let y = y1 + (j * yStep);
			[x, y]
		}.table([0L .. n - 1L], [0L .. n - 1L]).flatten(1);
		coordinateList.vectorPlot(self, minStep * 0.35)
	}

	vectorPlot { :self :coordinateList |
		coordinateList.vectorPlot(
			self,
			coordinateList.minMax.range.max * (1.0 / 16.0 * 0.35)
		)
	}

}

+List {

	unitFunctionPlot { :self :n Integer |
		let x = (0.0 -- 1.0).discretize(n);
		LineDrawing[
			AnnotatedGeometry(
				Rectangle([0.0, 0.0], [1.0, 1.0]),
				(
					strokeColour: 0.5.greyLevel
				)
			),
			self.collect { :f/1 |
				let y = x.collect(f/1);
				Line([x, y].transpose)
			}
		]
	}

	unitFunctionPlot { :self |
		unitFunctionPlot(self, 100L)
	}

	vectorPlot { :self :aFunction/2 :scalar |
		self.collect { :xy |
			let [x, y] = xy;
			let uv = aFunction(x, y).normalize * scalar;
			[
				Point(xy + uv),
				Line([xy - uv, xy + uv])
			]
		}.LineDrawing
	}

}

+Association {

	discretePlot { :self |
		[
			self.key,
			self.value
		].transpose.discretePlot
	}

	linePlot { :self |
		[
			self.key,
			self.value
		].transpose.linePlot
	}

}

+List {

	pathPlot { :self :timesList |
		let [n, m] = self.shape;
		(m = 2L).if {
			let height = 100.0;
			let boundingCoordinates = self.coordinateBoundingBox;
			let distanceList = self.differencesBy(euclideanDistance/2).prefixSum;
			let keyPoints = [0] ++ (distanceList / distanceList.last);
			let duration = timesList.last;
			let keyTimes = timesList / duration;
			let keyPrecision = 4L;
			{ timesList.size = n }.assert;
			{ :options |
				[
					'<path id="P1" fill="none" stroke="black" stroke-opacity="0.175" d="M% L%" />'.format(
						[
							[self.first].svgPointList(options),
							self.allButFirst.svgPointList(options)
						]
					),
					'<circle r="%" fill="none" stroke="black">'.format(
						[
							(1.0 / options['scaleFactor'])
							.decimalStringToScale(options['precision'])
						]
					),
					'  <animateMotion dur="%s" repeatCount="indefinite" calcMode="linear" keyTimes="%" keyPoints="%">'.format(
						[
							duration.decimalStringToScale(keyPrecision),
							keyTimes.collect { :x | x.decimalStringToScale(keyPrecision) }.stringJoin(';'),
							keyPoints.collect { :x | x.decimalStringToScale(keyPrecision) }.stringJoin(';')
						]
					),
					'    <mpath href="#P1" />',
					'  </animateMotion>',
					'</circle>'
				]
			}.scaledSvgFragments(height, boundingCoordinates)
		} {
			self.error('pathPlot')
		}
	}

	pathPlot { :self |
		let n = self.size;
		let keyTimes = [0L .. n - 1L];
		self.pathPlot(keyTimes)
	}

}

+List {

	sphericalPlot { :self :divisions :aFunction/2 |
		self.surfacePlot(divisions) { :phi :theta |
			let r = aFunction(theta, phi);
			[r theta phi].fromSphericalCoordinates
		}
	}

	sphericalPlot { :self :aFunction/2 |
		self.sphericalPlot([15L 15L], aFunction/2)
	}

}

+List {

	revolutionPlot { :self :divisions :aFunction |
		self.surfacePlot(
			divisions,
			aFunction.argumentCount.caseOf(
				[
					1L -> {
						let f/1 = aFunction;
						{ :t :theta |
							let [x, z] = f(t);
							[x * theta.sin, x * theta.cos, z]
						}
					},
					2L -> {
						let f/2 = aFunction;
						{ :rho :theta |
							let z = f(rho, theta);
							[rho, theta, z].fromCylindricalCoordinates
						}
					}
				]
			)
		)
	}

	revolutionPlot { :self :aFunction |
		self.revolutionPlot([15L, 15L], aFunction)
	}

}

+Interval {

	revolutionPlot { :self :divisions :aFunction |
		[self, 0.0 -- 2.0.pi].revolutionPlot(divisions, aFunction)
	}

	revolutionPlot { :self :aFunction |
		self.revolutionPlot([15L, 15L], aFunction)
	}

}

+List {

	colourCalculatorPlot { :self :colourList |
		self.deepCollect { :each |
			colourList[each + 1L]
		}.ColourGrid

	}

}

+Decimal {

	colourCalculatorPlot { :self :shape :colourList |
		self
		.integerDigits
		.reshape(shape)
		.colourCalculatorPlot(colourList)
	}

}

+Integer {

	residueDesignPlot { :m :n |
		let p = m.circlePoints([0.0 0.0], 1.0, 0.5.pi);
		let i = [0L .. m - 1L];
		let j = (i * n) % m;
		let l = [];
		1L.toDo(m) { :k |
			let a = i[k];
			let b = j[k];
			(a = b).ifFalse {
				l.add!(Line([p[a + 1L], p[b + 1L]]))
			}
		};
		[
			Circle([0.0 0.0], 1.0),
			PointCloud(p),
			l
		].LineDrawing
	}

}

+List {

	residueSetPlot { :self :modulus |
		let i = ((modulus - self) % modulus).nub.sort;
		let p = modulus.circlePoints([0.0 0.0], 1.0, 0.5.pi);
		[
			Circle([0.0 0.0], 1.0),
			PointCloud(p),
			Polygon(p.atAll(i + 1L))
		].LineDrawing
	}

}

+List {

	necklacePlot { :self |
		let circleR = 16.0;
		let dotR = 1.0;
		let n = self.size;
		let c = (1.0 - self.normalizeRange([0.0, 1.0])).collect(greyLevelOrTransparent/1);
		let p = n.circlePoints([0.0, 0.0], circleR, 0.5.pi).reverse.rotateRight;
		let e = 1L.toCollect(n) { :each |
			AnnotatedGeometry(
				Circle(p[each], dotR),
				(fillColour: c[each])
			)
		};
		[
			Circle([0.0, 0.0], circleR),
			e
		].LineDrawing
	}

	necklacePlot { :self :modulus |
		0L.toCollect(modulus - 1L) { :each |
			self.includes(each).boole
		}.necklacePlot
	}

}

+ResidueSet {

	necklacePlot { :self |
		necklacePlot(
			self.positionVector,
			self.modulus
		)
	}

	residueSetPlot { :self |
		residueSetPlot(
			self.positionVector,
			self.modulus
		)
	}

}

+BitSet {

	necklacePlot { :self |
		necklacePlot(
			self.positionVector,
			self.capacity
		)
	}

}

+Record {

	signalPlot { :o |
		let y = o['data'];
		let [a, b] = o['domain'].minMax;
		let plot/1 = o['plotType'].caseOf(
			(
				'Line': { linePlot/1 },
				'Step': { stepPlot/1 }
			)
		);
		let c = b - a;
		y.isVector.if {
			y.plot
		} {
			let n = y.size;
			let z = 1.15;
			y.withIndexCollect { :each :i |
				each + ((n - i) * c * z)
			}.plot
		}
	}

}

+List {

	triangularArrayPlot { :a |
		let n = a.size;
		let k = a[1L].size;
		let kStep = 1L;
		let x0 = (n - 1L) / 2.0;
		let xStep = -1.0;
		let t = [];
		let y = n;
		(k != 1L).ifTrue {
			x0 := 0.0;
			xStep := 1.0;
			kStep := -1.0
		};
		1L.toDo(n) { :i |
			let x = x0 + ((i - 1.0) * 0.5);
			1L.toDo(k) { :j |
				let e = a[i][j];
				t.add!(
					(e = 0.0).if {
						AnnotatedGeometry(
							Circle([x, y], 0.4),
							(
								strokeColour:
								RgbColour([0.5, 0.5, 0.5], 0.75)
							)
						)
					} {
						AnnotatedGeometry(
							Circle([x, y], 0.4),
							(
								fillColour: (1.0 - e).greyLevel
							)
						)
					}
				);
				x := x + xStep
			};
			k := k + kStep;
			y := y - 1.0
		};
		GeometryCollection(t)
	}

}

+List {

	partitionPlot { :self |
		let n = self.sum(size/1);
		let p = circlePoints(n, [0.0, 0.0], 100.0, 0.0);
		let c = Circle([0.0, 0.0], 100.0);
		let l = self.collect { :a |
			let b = p.atAll(a);
			let k = a.size;
			(k = 1L).if {
				Disk(b[1], 2.0)
			} {
				(k = 2L).if {
					Line(b)
				} {
					Polygon(b)
				}
			}
		};
		GeometryCollection([l, p.PointSet, c])
	}

}

+List {

	murasakiDiagram { :p |
		let c = p.murasakiDiagramConfiguration;
		let g = [];
		c.do { :each |
			let [y, xList] = each;
			y := y * 3.5;
			xList.do { :x |
				g.add!(Line([x 0.0; x y]))
			};
			g.add!(Line([xList.first y; xList.last y]))
		};
		GeometryCollection(g)
	}

	murasakiDiagramConfiguration { :p |
		/* https://github.com/olooney/genjiko */
		let intervalsOverlap = { :a :b |
			(a.max < b.min | { b.max < a.min }).not
		};
		let validateDiagram = { :d |
			let n = d.size;
			n < 2L | {
				Range(1L, n - 1L).allSatisfy { :i |
					Range(i + 1L, n).noneSatisfy { :j |
						let a = d[i];
						let b = d[j];
						a[1L] = b[1L] & {
							intervalsOverlap(a[2], b[2])
						}
					}
				}
			}
		};
		let isNestedWithin = { :a :b |
			a.min > b.min & { a.max < b.max }
		};
		let bestCost = Infinity;
		let bestDiagram = nil;
		let heights = ([0L .. p.size - 1L].reverse * 0.2) + 1.0;
		heights.tuples(p.size).do { :h |
			let candidate = [h, p].transpose;
			candidate.validateDiagram.ifTrue {
				let cost = 0.0 - candidate.sum(first/1);
				candidate.do { :a |
					candidate.do { :b |
						(
							isNestedWithin(a[2], b[2]) & {
								a[1L] > b[1L]
							}
						).ifTrue {
							cost := cost + 1.0
						}
					}
				};
				(cost < bestCost).ifTrue {
					bestCost := cost;
					bestDiagram := candidate
				}
			}
		};
		bestDiagram
	}

}

+[List, Range] {

	divisorPlot { :xRange :yRange |
		let xMin = xRange.min;
		yRange.collect { :y |
			xRange.select { :x |
				x.divisible(y)
			}.collect { :x |
				[x - xMin, y]
			}
		}.catenate.scatterPlot
	}
}

+Integer {

	fareyDiagram { :n :kind |
		kind.caseOf(
			[
				'Square' -> { n.fareyDiagramSquare }
			]
		)
	}

	fareyDiagramSquare { :n |
		let l = [];
		2L.toDo(n) { :i |
			let f = i.fareySequence;
			let k = f.size;
			1L.toDo(k) { :j |
				(f[j].denominator = i).ifTrue {
					let q = f[j];
					let p = f[j - 1L];
					let r = f[j + 1L];
					let s = q.denominator.reciprocal;
					l.add!(
						Line[
							q 0/1;
							q s
						]
					);
					l.add!(
						Line[
							p 0/1;
							q s;
							r 0/1
						]
					);
					l.add!(
						Line[
							p p.denominator.reciprocal;
							q 0/1;
							r r.denominator.reciprocal
						]
					);
					(p = 0/1).ifTrue {
						l.add!(
							Line([0/1 1/1; q s])
						)
					};
					(r = 1/1).ifTrue {
						l.add!(
							Line([q s; 1/1 1/1])
						)
					}
				}
			}
		};
		GeometryCollection(
			[
				Rectangle([0/1 0/1], [1/1 1/1]),
				l
			]
		)
	}

}

+List {

	integerSequencePlot { :self :kind |
		self
		.integerSequenceMatrix(kind)
		.matrixPlot
	}

	integerSequencePlot { :self |
		self.integerSequencePlot('RowReverse')
	}

}

+Integer {

	spokePlot { :n :x |
		let p = n.circlePoints([0.0, 0.0], 1.0, (2.0 / 3.0).pi);
		[
			Circle([0.0, 0.0], 1.0),
			PointCloud(p),
			x.collect { :i |
				Line([p.atWrap(n - i), [0.0, 0.0]])
			}
		].LineDrawing
	}

}

+List {

	spokePlot { :self |
		[
			Circle([0.0, 0.0], 1.0),
			Circle([0.0, 0.0], 2.0),
			self.transpose.collect { :each |
				let [p, q] = each;
				let a = [1.0, p].fromPolarCoordinates;
				let b = [2.0, q].fromPolarCoordinates;
				[
					Line([a, b]),
					PointCloud([a, b])
				]
			}
		].LineDrawing
	}

}

+ResidueSet {

	spokePlot { :self |
		spokePlot(self.modulus, self.positionVector)
	}

}

+List {

	denseScatterPlot { :self :shape |
		let [w, h] = shape;
		let [x, y] = [
			{ self.isVector } -> {
				[
					[1L .. self.size],
					self
				]
			},
			{ self.isMatrix } -> {
				self.transpose
			},
			{ true } -> {
				self.error('denseScatterPlot: not vector or matrix')
			}
		].which;
		let k = x.size;
		let m = [h, w].zeroMatrix;
		let [xMin, xMax] = x.minMax;
		let xRange = xMax - xMin;
		let xScalar = (w - 1L) / xRange;
		let [yMin, yMax] = y.minMax;
		let yRange = yMax - yMin;
		let yScalar = (h - 1L) / yRange;
		/*[xMin,xMax,xRange,xScalar,yMin,yMax,yRange,yScalar].printLine;*/
		1L.toDo(k) { :i |
			let r = ((y[i] - yMin) * yScalar).round;
			let c = ((x[i] - xMin) * xScalar).round;
			/*[i, y[i], r, x[i], c].printLine;*/
			m[h - r][c + 1L] := 1L
		};
		m.Bitmap
	}

	denseScatterPlot { :self |
		self.denseScatterPlot([250L, 155L])
	}

}

+List {

	mosaicPlot { :rowData |
		let rowCount = rowData.rowCount;
		let columnCount = rowData.columnCount;
		let scaledRowData = rowData.collect { :row |
			row * (100.0 / row.sum)
		};
		let rowSums = rowData.collect(sum/1);
		let rowSumMax = rowSums.max;
		let rowHeight = 10.0;
		let gapSize = 1.5;
		let rowHeights = rowSums.reverse * (rowHeight / rowSumMax);
		let yCoordinates = rowHeights.collect { :each |
			each + gapSize
		}.scanLeft(+, 0.0);
		let xCoordinates = scaledRowData.collect { :row |
			row.collect { :each |
				each + gapSize
			}.scanLeft(+, 0.0)
		};
		{ :i :j |
			let k = rowCount - i + 1L;
			let x1 = xCoordinates[k][j];
			let x2 = x1 + scaledRowData[k][j];
			let y1 = yCoordinates[i];
			let y2 = y1 + rowHeights[i];
			Rectangle([x1, y1], [x2, y2])
		}.table(
			[1L .. rowCount],
			[1L .. columnCount]
		).GeometryCollection
	}

	parallelAxisPlot { :rowData |
		let columnData = rowData.transpose;
		let columnMinMax = columnData.collect(minMax/1);
		let scaledColumnData = columnData.withCollect(columnMinMax) { :column :minMax |
			column.rescale(minMax)
		};
		let xCoordinates = (0.0 -- 1.0.goldenRatio).discretize(columnData.size);
		let grey = RgbColour([0.65, 0.65, 0.65], 1.0);
		let verticalLines = AnnotatedGeometry(
			GeometryCollection(
				xCoordinates.collect { :x |
					Line([x 0.0; x 1.0])
				}
			),
			(
				strokeColour: grey
			)
		);
		let horizontalLines = scaledColumnData.transpose.collect { :yCoordinates |
			[xCoordinates, yCoordinates].transpose.Line
		};
		[
			verticalLines,
			horizontalLines
		].GeometryCollection
	}

	radialAxisPlot { :self |
		self.isVector.if {
			[self].radialAxisPlot
		} {
			let rowData = self;
			let columnCount = rowData.anyOne.size;
			let dataMax = rowData.deepMax;
			let radius = 100.0;
			let scaledRowData = rowData * (radius / dataMax);
			let thetaCoordinates = (0.0 -- 2.0.pi).discretize(columnCount + 1L).allButFirst.reverse + 0.5.pi;
			let grey = { :g |
				AnnotatedGeometry(
					GeometryCollection(g),
					(strokeColour: RgbColour([0.65, 0.65, 0.65], 1.0))
				)
			};
			let axisLines = thetaCoordinates.collect { :theta |
				Line(
					[
						[0.0, 0.0],
						[radius, theta].fromPolarCoordinates
					]
				)
			}.grey;
			let circleLines = (0.0 -- radius).discretize(6L).collect { :r |
				Circle([0.0, 0.0], r)
			}.grey;
			let dataLines = scaledRowData.collect { :radii |
				[radii, thetaCoordinates].transpose.fromPolarCoordinates.closedLine
			};
			[
				circleLines,
				axisLines,
				dataLines
			].GeometryCollection
		}
	}

}

+List {

	barChart { :self :options |
		self.rank.caseOf(
			[
				1L -> { [self].barChart(options) },
				2L -> {
					self.deepCollect { :each |
						[1.0, each]
					}.rectangleChart(options)
				}
			]
		)
	}

	barChart { :self |
		barChart(self, (colourChart: false))
	}

	bubbleChart { :self |
		self.bubbleChart(
			Record()
		)
	}

	bubbleChart { :self :options |
		self.rank.caseOf(
			[
				2L -> { [self].uncheckedBubbleChart(options) },
				3L -> { self.uncheckedBubbleChart(options) }
			]
		)
	}

	circleDiagram { :self :period :theta |
		let a = (self / period) * 2.0.pi;
		let b = a.collect { :x |
			[1.0, theta + x].fromPolarCoordinates
		};
		[a,b].postLine;
		[
			Circle([0.0, 0.0], 1.0),
			PointSet(b),
			b.collect { :x |
				Line([[0.0, 0.0], x])
			}
		].LineDrawing
	}

	pieChart { :self |
		self.collect { :each |
			[each, 1L]
		}.sectorChart
	}

	rectangleChart { :self :options |
		self.rank.caseOf(
			[
				2L -> { [self].uncheckedRectangleChart(options) },
				3L -> { self.uncheckedRectangleChart(options) }
			]
		)
	}

	rectangleChart { :self |
		rectangleChart(
			self,
			(colourChart: false)
		)
	}

	sectorChart { :dataSet |
		let chartRadius = 100.0;
		let k = dataSet.size;
		let [xData, yData] = dataSet.reverse.transpose;
		let theta = xData.foldList(0.0, +) * (2.0.pi / xData.sum) + 1.0.pi;
		let radius = yData * (chartRadius / yData.max);
		let colourGradient = 'Mathematica'.namedColourGradient('Rainbow');
		let colourList = colourGradient.resample(k).colourList; /* .inShuffle(2) */
		1L.toCollect(k) { :i |
			AnnotatedGeometry(
				AnnulusSector(
					[0.0, 0.0],
					[0.0, radius[i]],
					[theta[i], theta[i + 1L]]
				),
				(
					fillColour: RgbColour(
						colourList[i],
						1.0
					)
				)
			)
		}.GeometryCollection
	}

	squareChart { :self :shape |
		let total = shape.product;
		let [rowCount, _] = shape;
		let roundedData = total.roundedPercentageAllocation(self, 1);
		let rowData = roundedData.withIndexCollect { :k :i |
			List(k, i)
		}.catenate.reshape(shape);
		2L.toByDo(rowCount, 2L) { :i |
			rowData[i].reverse!
		};
		rowData.reverse.colourMatrixPlot
	}

	squareChart { :self |
		self.squareChart([10L, 10L])
	}

	uncheckedBubbleChart { :self :options |
		let k = self.size;
		let colourGradient = 'Mathematica'.namedColourGradient('Rainbow');
		let colourList = (k = 1L).if { nil } { colourGradient.resample(k).colourList };
		let zScalar = options.atIfAbsent('zScalar') {
			let xyz = self.catenate;
			let xyRange = xyz.collect(allButLast/1).catenate.range;
			let zMax = xyz.collect(last/1).max;
			(xyRange / zMax) / 12.0
		};
		self.withIndexCollect { :d :i |
			d.collect { :p |
				let [x, y, z] = p;
				let c = Circle([x, y], z * zScalar);
				colourList.ifNil {
					c
				} {
					AnnotatedGeometry(
						c,
						(
							fillColour: RgbColour(
								colourList.atWrap(i),
								1.0
							)
						)
					)
				}
			}
		}.GeometryCollection
	}

	uncheckedRectangleChart { :dataSetList :options |
		let h = 100.0;
		let w = 100.0.goldenRatio;
		let dataSet = dataSetList.catenate;
		let k = dataSet.size;
		let [xData, yData] = dataSet.transpose;
		let x = xData.foldList(0.0, +) * (w / xData.sum);
		let y = yData * (h / yData.max);
		let colourList = (dataSetList.size > 1L | { options.at('colourChart') }).if {
			let colourListSize = dataSetList.collect(size/1).max;
			let colourGradient = 'Mathematica'.namedColourGradient('Rainbow');
			colourGradient.resample(colourListSize).colourList
		} {
			nil
		};
		1L.toCollect(k) { :i |
			let [y1, y2] = [0.0, y[i]].sort;
			let r = Rectangle([x[i], y1], [x[i + 1L], y2]);
			colourList.ifNil {
				r
			} {
				AnnotatedGeometry(
					r,
					(
						fillColour: RgbColour(
							colourList.atWrap(i),
							1.0
						)
					)
				)
			}
		}.GeometryCollection
	}

}

+List {

	colourBarChart { :self |
		self.isVector.if {
			barChart(self, (colourChart: true))
		} {
			self.error('colourBarChart')
		}
	}

	colourMatrixPlot { :self |
		let colourGradient = 'Mathematica'.namedColourGradient('Rainbow');
		let colourFunction/1 = colourGradient.unaryFunction;
		self.rescale.deepCollect(colourFunction/1).ColourGrid
	}

	colourRectangleChart { :self |
		self.isMatrix.if {
			rectangleChart(
				self,
				(colourChart: true)
			)
		} {
			self.error('colourRectangleChart')
		}
	}

}

+Multiset {

	dotPlot { :self |
		let e = self.sortedElements;
		let k = e.size;
		e.collect { :p |
			let x = p.key;
			1L.toCollect(p.value) { :y |
				Disk([x, y], 0.15)
			}
		}.LineDrawing
	}

}

+List {

	dotPlot { :self |
		Multiset(self, ==).dotPlot
	}

}
