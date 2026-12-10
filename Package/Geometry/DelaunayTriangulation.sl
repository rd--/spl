DelaunayTriangulation : [Object] {

	| vertexCoordinates triangulation | <List>

	LineDrawing { :self |
		let v = self.vertexCoordinates;
		[
			v.PointCloud,
			self.edgeList.collect { :each |
				v.atAll(each).Line
			}
		].LineDrawing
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
		return sl.jsFloatToInteger(
			_self.triangulation.triangles.length / 3.0
		);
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
		return Array.from(_self.triangulation.hull);
		>
	}

	uncheckedCoordinates { :self |
		<primitive:
		return _self.triangulation.coords;
		>
	}

	uncheckedEdgeList { :self |
		<primitive:
		const delauny = _self.triangulation;
		const answer = [];
		for (let e = 0; e < delauny.triangles.length; e++) {
			if (e > delauny.halfedges[e]) {
				const p = delauny.triangles[e];
				const q = delauny.triangles[(e % 3 === 2) ? e - 2 : e + 1];
				answer.push([p, q]);
			};
		};
		return answer;
		>
	}

	uncheckedFaceIndices { :self |
		<primitive:
		return Array.from(_self.triangulation.triangles);
		>
	}

	uncheckedHalfEdges { :self |
		<primitive:
		return Array.from(_self.triangulation.halfedges);
		>
	}

	uncheckedVoronoiEdgeList { :self |
		<primitive:
		const delaunay = _self.triangulation;
		const answer = [];
		for (let e = 0; e < delaunay.triangles.length; e++) {
			if (e < delaunay.halfedges[e]) {
				const p = Math.floor(e / 3);;
				const q = Math.floor(delaunay.halfedges[e] / 3);
				answer.push([p, q]);
			}
		};
		return answer;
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
		return new sl.Delaunator(_self);
		>
	}

}
