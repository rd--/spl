Polygon : [Object, Store, Equal, Geometry] {

	| vertexCoordinates | <List>

	arcLength { :self |
		self.vertexCoordinates.polygonArcLength
	}

	area { :self |
		self.vertexCoordinates.shoelaceFormula.abs
	}

	at { :self :index |
		let n = self.vertexCount;
		(index = (n + 1)).if {
			self.vertexCoordinates[1]
		} {
			self.vertexCoordinates[index]
		}
	}

	boundingBox { :self |
		self.vertexCoordinates.coordinateBoundingBox
	}

	centroid { :self |
		self.vertexCoordinates.polygonCentroid
	}

	containsPoint { :self :aPoint |
		self.vertexCoordinates.crossingNumber(aPoint).isOdd
	}

	derivedPolygon { :self :r |
		self.vertexCoordinates.derivedPolygon(r).Polygon
	}

	dimension { :self |
		2
	}

	downsample { :self :anInteger |
		let c = self.vertexCoordinates;
		((c.size // anInteger) < 3).if {
			Point(c.polygonCentroid)
		} {
			Polygon(
				c.downsample(anInteger)
			)
		}
	}

	edgeCount { :self |
		self.vertexCount
	}

	edgeList { :self |
		let k = self.vertexCount;
		let answer = [];
		1.toDo(k - 1) { :i |
			answer.add!([i, i + 1])
		};
		answer.add!([1, k]);
		answer
	}

	embeddingDimension { :self |
		self.vertexCoordinates.anyOne.size
	}

	exteriorAngles { :self |
		self.vertexCoordinates.polygonExteriorAngles
	}

	faceCount { :self |
		1
	}

	faceIndices { :self |
		[self.vertexList]
	}

	innerPolygons { :self |
		[]
	}

	interiorAngles { :self |
		self.vertexCoordinates.polygonInteriorAngles
	}

	isConcave { :self |
		self.isConvex.not
	}

	isConvex { :self |
		self.interiorAngles.allSatisfy { :each |
			each < 1.pi
		}
	}

	isSimple { :self |
		self.exteriorAngles.isVeryClose(2.pi)
	}

	midpointPolygon { :self |
		self.vertexCoordinates.midpointPolygon.Polygon
	}

	midpointTriangles { :self |
		self.vertexCoordinates.midpointTriangles.collect(Triangle/1)
	}

	outerPolygon { :self |
		self
	}

	project { :self :projection |
		Polygon(
			self.vertexCoordinates.collect(projection.unaryFunction)
		)
	}

	rotate { :self :theta :center |
		let matrix = theta.rotationMatrix;
		self.vertexCoordinates.collect { :each |
			matrix.dot(each - center) + center
		}.Polygon
	}

	rotate { :self :theta |
		self.rotate(theta, self.centroid)
	}

	scale { :self :m |
		let c = self.centroid;
		self.vertexCoordinates.collect { :each |
			((each - c) * m) + c
		}.Polygon
	}

	sideLengths { :self |
		let v = self.vertexCoordinates;
		2L.to(v.size + 1L).collect { :i |
			v.atWrap(i).euclideanDistance(v.atWrap(i + 1L))
		}
	}

	signedArea { :self |
		self.vertexCoordinates.shoelaceFormula
	}

	sutherlandHodgmanAlgorithm { :self :operand |
		self.vertexCoordinates.sutherlandHodgmanAlgorithm(
			operand.vertexCoordinates
		).Polygon
	}

	svgFragment { :self :options |
		'<polygon points="%" />'.format(
			[
				self.vertexCoordinates.asSvgPointList(options)
			]
		)
	}

	translate { :self :operand |
		self.vertexCoordinates.collect { :each |
			each + operand
		}.Polygon
	}

	triangulation { :self |
		(self.embeddingDimension = 2L).if {
			Float(self.vertexCoordinates)
			.uncheckedPolygonTriangulation
			.L
		} {
			self.error('triangulation')
		}
	}

	vertexAngle { :self :i |
		self.vertexCoordinates.polygonVertexAngle(i)
	}

	vertexCount { :self |
		self.vertexCoordinates.size
	}

	vertexList { :self |
		[1 .. self.vertexCoordinates.size]
	}

}

+List {

	Polygon { :self |
		(self.depth > 3).if {
			self.collect(Polygon/1)
		} {
			uncheckedPolygon(self)
		}
	}

	crossingNumber { :self :aPoint |
		self.includes(aPoint).if {
			0
		} {
			let [x, y] = aPoint;
			let answer = 0;
			1.toDo(self.size) { :i |
				let [x1, y1] = self.at(i);
				let [x2, y2] = self.atWrap(i + 1);
				(
					(((y2 <= y) & { y < y1 }) | { (y1 <= y) & { y < y2 } })
					&
					{ x < ((x1 - x2) * (y - y2) / (y1 - y2) + x2) }
				).ifTrue {
					answer := answer + 1
				}
			};
			answer
		}
	}

	derivedPolygon { :self :r |
		1.to(self.size).collect { :i |
			let a = self.at(i);
			let b = self.atWrap(i + 1);
			(a * r) + (b * (1 - r))
		}
	}

	midpointPolygon { :self |
		1.to(self.size).collect { :i |
			[self.at(i), self.atWrap(i + 1)].midpoint
		}
	}

	midpointStretchingPolygon { :self :o :r :thetaZero |
		let c = cyclicPolygon(self, o, r, thetaZero);
		let m = c.midpointPolygon;
		Polygon(
			m.vertexCoordinates.collect { :p |
				let theta = [1 0].vectorAngle(p, 'CounterClockwise');
				o + [r, theta].fromPolarCoordinates
			}
		)
	}

	midpointTriangles { :v |
		let k = v.size;
		let m = v.midpointPolygon;
		1:k.collect { :i |
			[
				m.atWrap(i - 1),
				v[i],
				m.atWrap(i)
			]
		}
	}

	parallelogram { :p :v |
		let [v1, v2] = v;
		Polygon([p, p + v1, p + v1 + v2, p + v2])
	}

	pentagram { :center :radius :theta |
		starPolygon(5, 2, center, radius, theta)
	}

	polygonArcLength { :self |
		self.polylineArcLength + self.last.euclideanDistance(self.first)
	}

	polygonCentroid { :self |
		let n = self.size;
		let m = 1 / (self.shoelaceFormula * 6);
		let p = self;
		let x = 0;
		let y = 0;
		1.toDo(n) { :i |
			let j = (i = n).if { 1 } { i + 1};
			let d = (p[i][1] * p[j][2]) - (p[j][1] * p[i][2]);
			x := x + ((p[i][1] + p[j][1]) * d);
			y := y + ((p[i][2] + p[j][2]) * d)
		};
		[x y] * m
	}

	polygonExteriorAngles { :self |
		1.pi - self.polygonInteriorAngles
	}

	polygonInteriorAngles { :self |
		let n = self.size;
		let answer = [];
		1.to(self.size).collect { :i |
			self.polygonVertexAngle(i)
		}
	}

	polygonVertexAngle { :self :j |
		let n = self.size;
		let p = self.at(j);
		let q1 = self.atWrap(j + 1);
		let q2 = self.atWrap(j - 1);
		(p -> [q1, q2]).planarAngle
	}

	rotatePolygonVertices { :a :n :m |
		let k = a.size;
		let b = a ++ [a[1]];
		b.partition(2, 1).collect { :u |
			let [p, q] = u;
			let [r, theta] = (q - p).toPolarCoordinates;
			p + [r * m, theta + n].fromPolarCoordinates
		}
	}

	windingNumber { :self :aPoint |
		let answer = 0;
		let isLeft = { :x1 :y1 :x2 :y2 :x :y |
			((x2 - x1) * (y - y1)) - ((x - x1) * (y2 - y1))
		};
		let [x, y] = aPoint;
		1.toDo(self.size) { :i |
			let [x1, y1] = self.at(i);
			let [x2, y2] = self.atWrap(i + 1);
			(y1 <= y).if {
				(y2 > y & { isLeft(x1, y1, x2, y2, x, y) > 0 }).ifTrue {
					answer := answer + 1
				}
			} {
				(y2 <= y & { isLeft(x1, y1, x2, y2, x, y) < 0 }).ifTrue {
					answer := answer - 1
				}
			}
		};
		answer
	}

}

+[Integer, @SmallInteger] {

	regularPolygon { :self :center :radius :theta |
		Polygon(
			self.circlePoints(center, radius, theta)
		)
	}

	regularPolygon { :self |
		self.regularPolygon([0 0], 1, 0)
	}

	starFigure { :p :q |
		isCoprime(p, q).if {
			[p, q].error('starFigure: coprime')
		} {
			let n = p // q;
			let m = p // n;
			let v = p.circlePoints([0 0], 1, 0);
			let i = [0, q .. n * q - 1];
			GeometryCollection(
				1.to(m).collect { :j |
					Polygon(
						v.atAll((i + j).mod(p, 1)++ [j])
					)
				}
			)
		}
	}

	starPolygon { :p :q :c :r :theta |
		isCoprime(p, q).if {
			let v = p.circlePoints(c, r, theta);
			let i = [1, 1 + q .. p * q].mod(p, 1);
			Polygon(
				v.atAll(i) ++ [v.first]
			)
		} {
			[p, q].error('starPolygon: not coprime')
		}
	}

	starPolygon { :p :q |
		starPolygon(p, q, [0 0], 1, 0)
	}

	trapezoid { :a :alpha :b :beta |
		let p = (-a + b) * alpha.cos * (alpha + beta).csc * beta.sin;
		let q = (-a + b) * (alpha + beta).csc * alpha.sin * beta.sin;
		[
			[0, 0],
			[p, q],
			[a + p, q],
			[b, 0]
		].Polygon
	}

}

+@RandomNumberGenerator {

	randomConvexHullPolygon { :r :d :n :shape |
		{
			r.randomConvexHullPolygon(d, n)
		} ! shape
	}

	randomConvexHullPolygon { :r :d :n |
		d.randomVariate(r, [n]).convexHull.Polygon
	}

	randomSimplePolygon { :r :n :shape |
		{
			r.randomSimplePolygon(n)
		} ! shape
	}

	randomSimplePolygon { :r :n |
		let p = r.randomReal([0 1], [n 2]);
		let [_, i] = p.findShortestTour;
		(p.atAll(i)).Polygon
	}

	randomStarConvexPolygon { :self :k :minRadius :maxRadius |
		let d = 2;
		let r = self.randomReal([minRadius, maxRadius], [k]);
		(d = 2).if {
			let theta = self.randomReal([0, 2.pi], [k]).sort;
			r.withCollect(theta) { :i :j |
				[i j].fromPolarCoordinates
			}.Polygon
		} {
			(d = 3).if {
				self.unimplementedCase('randomStarConvexPolygon')
			} {
				self.error('randomStarConvexPolygon: d={2,3}')
			}
		}
	}

}

+List {

	cyclicPolygon { :self :o :r :thetaZero |
		let k = self.size;
		(k >= 3).if {
			Polygon(
				self.collect { :theta |
					o + [r, thetaZero + theta].fromPolarCoordinates
				}
			)
		} {
			self.error('cyclicPolygon: k<3')
		}
	}

	cyclicQuadrilateral { :self :o :r :thetaZero |
		(self.size = 4).if {
			cyclicPolygon(self, o, r, thetaZero)
		} {
			self.error('cyclicQuadrilateral: k!=4')
		}
	}

	sutherlandHodgmanAlgorithm { :subjectPolygon :clipPolygon |
		let outputList = subjectPolygon;
		let cp1 = clipPolygon.last;
		let cp2 = nil;
		let s = nil;
		let e = nil;
		let inside = { :p |
			((cp2[1] - cp1[1]) * (p[2] - cp1[2])) > ((cp2[2] - cp1[2]) * (p[1] - cp1[1]))
		};
		let computeIntersection = {
			let dc = [cp1[1] - cp2[1], cp1[2] - cp2[2]];
			let dp = [s[1] - e[1], s[2] - e[2]];
			let n1 = (cp1[1] * cp2[2]) - (cp1[2] * cp2[1]);
			let n2 = (s[1] * e[2]) - (s[2] * e[1]);
			let n3 = 1 / ((dc[1] * dp[2]) - (dc[2] * dp[1]));
			[((n1 * dp[1]) - (n2 * dc[1])) * n3, ((n1 * dp[2]) - (n2 * dc[2])) * n3]
		};
		clipPolygon.do { :clipVertex |
			let inputList = outputList;
			cp2 := clipVertex;
			outputList := [];
			s := inputList.last;
			inputList.do { :subjectVertex |
				e := subjectVertex;
				e.inside.if {
					s.inside.ifFalse {
						outputList.add!(computeIntersection())
					};
					outputList.add!(e)
				} {
					inside(s).ifTrue {
						outputList.add!(computeIntersection())
					}
				};
				s := e
			};
			cp1 := cp2
		};
		outputList
	}

	uncheckedPolygonTriangulation { :self |
		<primitive:
		/* https://github.com/mapbox/earcut/ */
		const a = sl.earcut(_catenate_1(_self));
		const n = a.length / 3;
		const b = new Array(n);
		for (let i = 0; i < n; i++) {
			let c = new Array(3);
			b[i] = c;
			for (let j = 0; j < 3; j++) {
				c[j] = a[(i * 3) + j] + 1;
			}
		}
		return b;
		>
	}

}

+List {

	spirolateral { :a :n :theta :k |
		let i = 1;
		let p = [0 0];
		let h = 0;
		let m = 1;
		let v = [p];
		{
			let q = p + [m, h].fromPolarCoordinates;
			let o = (m + 1).mod(n, 1);
			let z = a.includes(o).if { -1 } { 1 };
			v.add!(q);
			p := q;
			m := o;
			h := (h + (1.pi + (z * theta))) % 2.pi;
			i := i + 1
		}.doWhileTrue {
			(i < k) & {
				p.isClose([0, 0]).not
			}
		};
		(i < k).ifTrue {
			v.removeLast!
		};
		Polygon(v)
	}

	spirolateral { :a :n :theta |
		spirolateral(a, n, theta, 1E4)
	}

}
