DelaunayTriangulation : [Object] {

	| vertexCoordinates triangulation | <List>

	LineDrawing { :self |
		let v = self.vertexCoordinates;
		LineDrawing[
			PointSet(v),
			self.edgeList.collect { :each |
				Line(v.atAll(each))
			}
		]
	}

	convexHull { :self |
		self.vertexCoordinates.atAll(
			self.convexHullIndices
		)
	}

	convexHullIndices { :self |
		Integer(self.uncheckedConvexHullIndices) + 1L
	}

	edgeCount { :self |
		let halfEdges = self.halfEdges;
		let boundaryEdgeCount = halfEdges.occurrencesOf(0L);
		let interiorEdgeCount = (halfEdges.size - boundaryEdgeCount) // 2L;
		boundaryEdgeCount + interiorEdgeCount
	}

	edgeList { :self |
		Integer(self.uncheckedEdgeList) + 1L
	}

	faceCount { :self |
		<primitive:
		const d = _self.triangulation;
		return _Integer(BigInt(d.triangles.length / 3.0));
		>
	}

	faceIndices { :self |
		let indicesVector = self.uncheckedFaceIndices.L;
		let answer = [];
		let index = 0L;
		(indicesVector.size // 3L).timesRepeat {
			answer.add!(indicesVector.atAll(index + [1L, 2L, 3L]) + 1L);
			index := index + 3L
		};
		answer
	}

	graph { :self |
		let answer = Graph(self.vertexList, self.edgeList);
		answer.vertexCoordinates := self.vertexCoordinates;
		answer
	}

	halfEdges { :self |
		Integer(self.uncheckedHalfEdges) + 1L
	}

	polygonMesh { :self |
		PolygonMesh(
			self.vertexCoordinates,
			self.faceIndices
		)
	}

	uncheckedConvexHullIndices { :self |
		<primitive:
		const d = _self.triangulation;
		return sl.slFloatList(Array.from(d.hull));
		>
	}

	uncheckedCoordinates { :self |
		<primitive:
		const d = _self.triangulation;
		return sl.slFloatList(d.coords);
		>
	}

	uncheckedEdgeList { :self |
		<primitive:
		const d = _self.triangulation;
		const r = [];
		for (let e = 0.0; e < d.triangles.length; e++) {
			if (e > d.halfedges[e]) {
				const p = d.triangles[e];
				const q = d.triangles[(e % 3.0 === 2.0) ? e - 2.0 : e + 1.0];
				r.push(_List([_Float(p), _Float(q)]));
			};
		};
		return _List(r);
		>
	}

	uncheckedFaceIndices { :self |
		<primitive:
		const d = _self.triangulation;
		return sl.slFloatList(Array.from(d.triangles));
		>
	}

	uncheckedHalfEdges { :self |
		<primitive:
		const d = _self.triangulation;
		return sl.slFloatList(Array.from(d.halfedges));
		>
	}

	uncheckedVoronoiEdgeList { :self |
		<primitive:
		const d = _self.triangulation;
		const r = [];
		for (let e = 0; e < d.triangles.length; e++) {
			if (e < d.halfedges[e]) {
				const p = Math.floor(e / 3);;
				const q = Math.floor(d.halfedges[e] / 3);
				r.push(_List([_Float(p), _Float(q)]));
			}
		};
		return _List(r);
		>
	}

	vertexCount { :self |
		self.vertexCoordinates.size
	}

	vertexList { :self |
		[1L .. self.vertexCount]
	}

	voronoiEdgeList { :self |
		Integer(self.uncheckedVoronoiEdgeList) + 1L
	}

	voronoiExteriorCellRays { :self |
		let answer = [self.vertexCount, 2].zeroes;
		let hull = self.convexHullIndices;
		let coord = self.uncheckedCoordinates;
		let h = hull.last;
		let p1 = h;
		let x1 = coord[2 * h + 1];
		let y1 = coord[2 * h + 2];
		1.toDo(hull.size) { :i |
			h := hull[i];
			let p0 = p1;
			let x0 = x1;
			let y0 = y1;
			p1 := h;
			x1 := coord[2 * h + 1];
			y1 := coord[2 * h + 2];
			let x = x1 - x0;
			let y = y0 - y1;
			answer[p0 + 1] := answer[p1] := [y, x]
		};
		answer
	}

	voronoiVertexCoordinates { :self |
		let vertices = self.vertexCoordinates;
		self.faceIndices.collect { :each |
			vertices.atAll(each).Triangle.circumcenter
		}
	}

}

+List {

	DelaunayTriangulation { :self FloatMatrix |
		let [m, n] = self.shape;
		(n = 2).if {
			let coordinateVector = Float64Array(self.size * 2, 0);
			let index = 1;
			self.do { :each |
				let [x, y] = each;
				coordinateVector[index] := x;
				coordinateVector[index + 1] := y;
				index := index + 2
			};
			uncheckedDelaunayTriangulation(
				self,
				primitiveDelaunayTriangulation(coordinateVector)
			)
		} {
			self.error('DelaunayTriangulation: not two column matrix')
		}
	}

	convexHull { :self |
		self.atAll(
			self.convexHullIndices
		)
	}

	convexHullIndices { :self |
		DelaunayTriangulation(self)
		.convexHullIndices
	}

	delaunayMesh { :self |
		DelaunayTriangulation(self)
		.polygonMesh
	}

}

+Float64Array {

	primitiveDelaunayTriangulation { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return sl.slOpaqueObject(new sl.Delaunator(p1));
		>
	}

}
