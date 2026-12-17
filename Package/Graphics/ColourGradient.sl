/* Requires: LibraryItem */

ColourGradient : [Object, Store] {

	| colourList positionList | <List>

	drawing { :self |
		let w = 300L;
		let h = 50L;
		let pre = [
			'<svg',
			'	width="%" height="%"'.format([w, h]),
			'	viewBox="0 0 % %"'.format([w, h]),
			'	xmlns="http://www.w3.org/2000/svg"',
			'	xmlns:xlink="http://www.w3.org/1999/xlink"',
			'>',
			'<defs>',
			'	<linearGradient id="gradient">'
		];
		let stops = { :c :p |
			'		<stop offset="%" stop-color="%" />'.format(
				[
					p.decimalStringToScale(3L),
					Colour(c).rgbString
				]
			)
		}.zipWith(self.colourList, self.positionList);
		let post = [
			'	</linearGradient>',
			'</defs>',
			'<rect width="%" height="%" fill="url(#gradient)" />'.format([w, h]),
			'</svg>'
		];
		[pre, stops, post].joinSvg
	}

	isEquallySpaced { :self |
		let p = self.positionList;
		p.isArithmeticProgression(p[2L] - p[1L], ~)
	}

	isValid { :self |
		let [m, n] = self.colourList.shape;
		n = 3L & {
			self.positionList.size = m
		}
	}

	resample { :self :anInteger |
		let p = (0.0 -- 1.0).discretize(anInteger);
		ColourGradient(
			p.collect(self.unaryFunction),
			p
		)
	}

	size { :self |
		self.isValid.if {
			self.colourList.size
		} {
			self.error('size: invalid')
		}
	}

	unaryFunction { :self |
		self.positionList.linearInterpolator(
			self.colourList
		)
	}

}

+List {

	ColourGradient { :colourList :positionList |
		uncheckedColourGradient(
			colourList,
			positionList
		)
	}

	continuousColourGradient { :self |
		ColourGradient(
			self,
			(0.0 -- 1.0).discretize(
				self.size
			)
		)
	}

	discreteColourGradient { :self |
		let c = [];
		let p = [];
		let x = 0.0;
		let z = 1.0 / self.size;
		1L.toDo(self.size) { :i |
			c.add!(self[i]);
			p.add!(x);
			c.add!(self[i]);
			p.add!((x + z).min(1.0));
			x := x + z
		};
		ColourGradient(c, p)
	}

}

+String {

	namedColourFunction { :collectionName :paletteName |
		namedColourGradient(collectionName, paletteName).unaryFunction
	}

	namedColourFunction { :self |
		self.namedColourGradient.unaryFunction
	}

	namedColourGradient { :collectionName :paletteName |
		system
		.colourGradients
		.at(collectionName)
		.at(paletteName)
	}

	namedColourGradient { :self |
		self.includes('/').if {
			let [collectionName, gradientName] = self.splitOn('/');
			collectionName.namedColourGradient(gradientName)
		} {
			let answer = [];
			system.colourGradients.do { :each |
				each.keysAndValuesDo { :key :value |
					(key = self).ifTrue {
						answer.add!(value)
					}
				}
			};
			answer.size.caseOf(
				[
					0L -> { self.error('namedColourGradient: unknown colour gradient') },
					1L -> { answer[1L] }
				]
			) {
				self.error('namedColourGradient: multiple matches')
			}
		}
	}

}

+Integer {

	parula { :self |
		system
		.colourGradients['Mathworks']['Parula']
		.resample(self)
		.colourList
	}

}

+System {

	colourGradients { :self |
		self.requireLibraryItem(
			'ColourGradients'
		)
	}

}

LibraryItem(
	name: 'ColourGradients',
	category: 'Graphics/Colour',
	url: 'https://rohandrape.net/sw/hsc3-data/data/colour/ColourGradients.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :i |
			i.collect { :j |
				j.isList.if {
					let c = j.collect { :k |
						List(k.parseBase16) / 255.0
					};
					let p = (0.0 -- 1.0).discretize(c.size);
					ColourGradient(c, p)
				} {
					ColourGradient(
						j['c'].collect { :k |
							List(k.parseBase16) / 255.0
						},
						j['p']
					)
				}
			}
		}
	}
)
