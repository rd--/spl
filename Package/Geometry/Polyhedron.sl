/* Requires: PolygonMesh */

Polyhedron : [Object, Store, Equal, Geometry, PolygonMesh] {

	| vertexCoordinates faceIndices | <List>

	project { :self :projection |
		PolygonMesh(
			self.vertexCoordinates.collect(projection.unaryFunction),
			self.faceIndices
		)
	}

	translate { :self :v |
		Polyhedron(
			self.vertexCoordinates.collect { :each | each + v },
			self.faceIndices
		)
	}

}

+List {

	Cuboid { :p :q |
		let m = q - p;
		let c = [0.5 0.5 0.5].unitCube;
		Polyhedron(
			c.vertexCoordinates.collect { :each |
				(each * m) + p
			},
			c.faceIndices
		)
	}

	Cuboid { :self |
		self.atMatrixOrElementwise { :each |
			let [p, q] = each;
			Cuboid(p, q)
		}
	}

	Polyhedron { :vertexCoordinates :faceIndices |
		uncheckedPolyhedron(vertexCoordinates, faceIndices)
	}

	unitCube { :center |
		Polyhedron(
			[
				0 0 0;
				1 0 0;
				1 1 0;
				0 1 0;
				0 0 1;
				1 0 1;
				1 1 1;
				0 1 1
			] - 0.5 + center,
			[
				0 1 2 3;
				4 5 6 7;
				2 3 7 6;
				0 1 5 4;
				0 4 7 3;
				1 2 6 5
			] + 1
		)
	}

	unitDodecahedron { :center |
		Polyhedron(
			[
				-1.37638 0 0.262866;
				1.37638 0 -0.262866;
				-0.425325 -1.30902 0.262866;
				-0.425325 1.30902 0.262866;
				1.11352 -0.809017 0.262866;
				1.11352 0.809017 0.262866;
				-0.262866 -0.809017 1.11352;
				-0.262866 0.809017 1.11352;
				-0.688191 -0.5 -1.11352;
				-0.688191 0.5 -1.11352;
				0.688191 -0.5 1.11352;
				0.688191 0.5 1.11352;
				0.850651 0 -1.11352;
				-1.11352 -0.809017 -0.262866;
				-1.11352 0.809017 -0.262866;
				-0.850651 0 1.11352;
				0.262866 -0.809017 -1.11352;
				0.262866 0.809017 -1.11352;
				0.425325 -1.30902 -0.262866;
				0.425325 1.30902 -0.262866
			] + center,
			[
				15 10 9 14 1;
				2 6 12 11 5;
				5 11 7 3 19;
				11 12 8 16 7;
				12 6 20 4 8;
				6 2 13 18 20;
				2 5 19 17 13;
				4 20 18 10 15;
				18 13 17 9 10;
				17 19 3 14 9;
				3 7 16 1 14;
				16 8 4 15 1
			]
		)
	}

	unitIcosahedron { :center |
		Polyhedron(
			[
				0.0 0.0 -0.951057;
				0.0 0.0 0.951057;
				-0.850651 0.0 -0.425325;
				0.850651 0.0 0.425325;
				0.688191 -0.5 -0.425325;
				0.688191 0.5 -0.425325;
				-0.688191 -0.5 0.425325;
				-0.688191 0.5 0.425325;
				-0.262866 -0.809017 -0.425325;
				-0.262866 0.809017 -0.425325;
				0.262866 -0.809017 0.425325;
				0.262866 0.809017 0.425325
			],
			[
				2 12 8;
				2 8 7;
				2 7 11;
				2 11 4;
				2 4 12;
				5 9 1;
				6 5 1;
				10 6 1;
				3 10 1;
				9 3 1;
				12 10 8;
				8 3 7;
				7 9 11;
				11 5 4;
				4 6 12;
				5 11 9;
				6 4 5;
				10 12 6;
				3 8 10;
				9 7 3
			]
		)
	}

	unitOctahedron { :center |
		Polyhedron(
			[
				-1.0 0.0  0.0;
				0.0  1.0  0.0;
				0.0  0.0 -1.0;
				0.0  0.0  1.0;
				0.0 -1.0  0.0;
				1.0  0.0  0.0
			] * 2.0.sqrt * 0.5 + center,
			[
				4 5 6;
				4 6 2;
				4 2 1;
				4 1 5;
				5 1 3;
				5 3 6;
				3 1 2;
				6 3 2
			]
		)
	}

	unitTetrahedron { :center |
		let a = 1.0;
		let halfA = a / 2.0;
		let negativeHalfA = 0.0 - halfA;
		let x = 3.0.sqrt * a / 3.0;
		let r = 6.0.sqrt * a / 12.0;
		let negativeR = 0.0 - r;
		let capitalR = 6.0.sqrt * a / 4.0;
		let d = 3.0.sqrt * a / 6.0;
		let negativeD = 0.0 - d;
		Polyhedron(
			[
				0.0 0.0 capitalR;
				negativeD negativeHalfA negativeR;
				negativeD halfA negativeR;
				x 0.0 negativeR
			] + center,
			[
				2L 3L 4L;
				3L 2L 1L;
				4L 1L 2L;
				1L 4L 3L
			]
		)
	}

}

+[Integer, @SmallInteger] {

	oloid { :nPolygons SmallInteger |
		/* https://www.cs.cmu.edu/~kmcrane/Projects/ModelRepository/#oloid */
		let n = nPolygons / 4.0 + 1.0;
		let v = [];
		let f = [];
		let index = { :i |
			(i > 0.0).ifTrue {
				i := i - 1.0
			};
			(i = (n * 4.0 - 2.0)).ifTrue {
				i := i - 1.0
			};
			1.0 + i
		};
		0.0.toDo(n - 1.0) { :i |
			let s = i / (n - 1.0);
			let t = 2/3.pi * ((3.0 * s) - (2.0 * (s ^ 1.5)));
			let a = [
				t.sin,
				t.cos.-,
				0.0
			];
			let b = [
				0.0,
				1.0 / (1.0 + t.cos),
				(1.0 + (2.0 * t.cos)).sqrt / (1.0 + t.cos)
			];
			v.add!(a);
			(i > 0.0).ifTrue {
				v.add!(a * [-1.0, 1.0, 1.0])
			};
			v.add!(b);
			(i != (n - 1.0)).ifTrue {
				v.add!(b * [1.0, 1.0, -1.0])
			}
		};
		0.0.toDo(n - 2.0) { :i |
			let j = i + 1.0;
			f.add!(
				[
					index(j * 4.0 + 0.0),
					index(j * 4.0 + 2.0),
					index(i * 4.0 + 2.0),
					index(i * 4.0 + 0.0)
				]
			);
			f.add!(
				[
					index(i * 4.0 + 0.0),
					index(i * 4.0 + 3.0),
					index(j * 4.0 + 3.0),
					index(j * 4.0 + 0.0)
				]
			);
			f.add!(
				[
					index(i * 4.0 + 1.0),
					index(i * 4.0 + 2.0),
					index(j * 4.0 + 2.0),
					index(j * 4.0 + 1.0)
				]
			);
			f.add!(
				[
					index(j * 4.0 + 1.0),
					index(j * 4.0 + 3.0),
					index(i * 4.0 + 3.0),
					index(i * 4.0 + 1.0)
				]
			)
		};
		Polyhedron(v, f)
	}

}

+System {

	fradinPolyhedraCatalogue { :self |
		self.requireLibraryItem(
			'FradinPolyhedraCatalogue'
		)
	}

	holmesPolyhedraCatalogue { :self |
		self.requireLibraryItem(
			'HolmesPolyhedraCatalogue'
		)
	}

	levskayaPolyhedraCatalogue { :self |
		self.requireLibraryItem(
			'LevskayaPolyhedraCatalogue'
		)
	}

	mcClurePolyhedraCatalogue { :self |
		self.requireLibraryItem(
			'McClurePolyhedraCatalogue'
		)
	}

}

LibraryItem(
	name: 'FradinPolyhedraCatalogue',
	category: 'Geometry/Polyhedron',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/fradin/FradinPolyhedraCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			Polyhedron(
				each['vertex'],
				Integer(each['face'].catenate) + 1L
			)
		}
	}
)

LibraryItem(
	name: 'HolmesPolyhedraCatalogue',
	category: 'Geometry/Polyhedron',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/holmes/HolmesPolyhedraCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			Polyhedron(
				each['vertexCoordinates'],
				Integer(each['faceIndices']) + 1L
			)
		}
	}
)

LibraryItem(
	name: 'LevskayaPolyhedraCatalogue',
	category: 'Geometry/Polyhedron',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/levskaya/LevskayaPolyhedraCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			Polyhedron(
				each['vertexCoordinates'],
				Integer(each['faceIndices']) + 1L
			)
		}
	}
)

LibraryItem(
	name: 'McClurePolyhedraCatalogue',
	category: 'Geometry/Polyhedron',
	url: 'https://rohandrape.net/sw/hsc3-data/data/geometry/mclure/mcClurePolyhedraCatalogue.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			Polyhedron(
				each['vertexCoordinates'],
				Integer(each['faceIndices']) + 1L
			)
		}
	}
)

