/* Requires: LibraryItem */

@PolygonMesh {

	boundingBox { :self |
		self.vertexCoordinates.coordinateBoundingBox
	}

	dimension { :self |
		self.embeddingDimension
	}

	edgeCoordinates { :self |
		let vertexCoordinates = self.vertexCoordinates;
		self.edgeList.collect { :each |
			vertexCoordinates.atAll(each)
		}
	}

	edgeCount { :self |
		self.faceIndices.collect(size/1).sum / 2
	}

	edgeLengths { :self |
		self.edgeCoordinates.collect { :each |
			each.Line.arcLength
		}
	}

	edgeList { :self |
		let answer = [];
		self.faceIndices.do { :each |
			1.toDo(each.size) { :i |
				answer.add!(
					[
						each.at(i),
						each.atWrap(i + 1)
					].sortBy!(isLess/2)
				)
			}
		};
		answer.nub
	}

	embeddingDimension { :self |
		self.vertexCoordinates.anyOne.size
	}

	faceCount { :self |
		self.faceIndices.size
	}

	faceDegreeCounts { :self |
		self.faceIndices.collect(size/1).counts
	}

	graph { :self |
		let answer = Graph(self.vertexList, self.edgeList);
		answer.vertexCoordinates := self.vertexCoordinates;
		answer
	}

	vertexCount { :self |
		self.vertexCoordinates.size
	}

	vertexList { :self |
		[1 .. self.vertexCount]
	}

}

PolygonMesh : [Object, Store, Equal, Geometry, PolygonMesh] {

	| vertexCoordinates faceIndices | <List>

	canonicalForm { :self |
		let v = self.vertexCoordinates;
		let w = v.nub.sortBy!(precedes/2);
		PolygonMesh(
			w,
			self.faceIndices.collect { :each |
				each.collect { :i |
					w.indexOf(v[i])
				}.lexicographicallyLeastRotation.deleteAdjacentDuplicates
			}.reject { :each |
				each.size <= 2
			}.nub.sortBy!(isLess/2)
		)
	}

	svgFragment { :self :options |
		let vertexCoordinates = self.vertexCoordinates;
		self.faceIndices.collect { :each |
			'<polygon points="%" />'.format(
				[
					self.vertexCoordinates.atAll(each).asSvgPointList(options)
				]
			)
		}
	}

}

+List {

	PolygonMesh { :vertexCoordinates :faceIndices |
		uncheckedPolygonMesh(vertexCoordinates, faceIndices)
	}

}

+List {

	arrayMesh { :self |
		let [m, n] = self.shape;
		let vertexList = [];
		let faceList = [];
		let zeroIndexedCellVertices = { :x :y |
			[[x, y], [x + 1, y], [x + 1, y + 1], [x, y + 1]]
		};
		let vertexIndex = { :v |
			vertexList.indexOf(v)
		};
		{ :i :j |
			self[i][j].isNonZero.ifTrue {
				let v = zeroIndexedCellVertices(j - 1, m - i);
				vertexList.addAllIfNotPresent!(v);
				faceList.add!(v.collect(vertexIndex/1))
			}
		}.table(1.to(m), 1.to(n));
		AnnotatedGeometry(
			PolygonMesh(vertexList, faceList),
			(
				strokeColour: 0.25.greyLevel(0.25),
				fillColour: 0.5.greyLevel(0.5)
			)
		)
	}

}

+System {

	planarConvexPolytopeGraphCatalogue { :self |
		self.requireLibraryItem(
			'PlanarConvexPolytopeGraphCatalogue'
		)
	}

	planarGraphCatalogue { :self |
		self.cached('planarGraphCatalogue') {
			[
				self.planarConvexPolytopeGraphCatalogue,
				self.planarNonHamiltonianGraphCatalogue,
				self.planarQuadrangulationsCatalogue,
				self.planarRegularGraphCatalogue
			].dictionaryJoin
		}
	}

	planarNonHamiltonianGraphCatalogue { :self |
		self.requireLibraryItem(
			'PlanarNonHamiltonianGraphCatalogue'
		)
	}

	planarQuadrangulationsCatalogue { :self |
		self.requireLibraryItem(
			'PlanarQuadrangulationsCatalogue'
		)
	}

	planarRegularGraphCatalogue { :self |
		self.requireLibraryItem(
			'PlanarRegularGraphCatalogue'
		)
	}

}

LibraryItem(
	name: 'PlanarRegularGraphCatalogue',
	category: 'Geometry/Graph',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/planar/PlanarRegularGraphCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			PolygonMesh(
				each['vertexCoordinates'],
				each['faceIndices'].L + 1L
			)
		}
	}
)

LibraryItem(
	name: 'PlanarNonHamiltonianGraphCatalogue',
	category: 'Geometry/Graph',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/planar/PlanarNonHamiltonianGraphCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			PolygonMesh(
				each['vertexCoordinates'],
				each['faceIndices'].L + 1L
			)
		}
	}
)

LibraryItem(
	name: 'PlanarConvexPolytopeGraphCatalogue',
	category: 'Geometry/Graph',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/planar/PlanarConvexPolytopeGraphCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			PolygonMesh(
				each['vertexCoordinates'],
				each['faceIndices'].L + 1L
			)
		}
	}
)

LibraryItem(
	name: 'PlanarQuadrangulationsCatalogue',
	category: 'Geometry/Graph',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/planar/PlanarQuadrangulationsCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			PolygonMesh(
				each['vertexCoordinates'],
				each['faceIndices'].L + 1L
			)
		}
	}
)
