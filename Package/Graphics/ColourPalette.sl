ColourPalette : [Object, Store] {

	| colourList | <List>

	arrayPlot { :self |
		self.colourList.enclose.arrayPlot
	}

	at { :self :index |
		self.colourList.at(index)
	}

	continuousColourGradient { :self |
		self.colourList.continuousColourGradient
	}

	discreteColourGradient { :self |
		self.colourList.discreteColourGradient
	}

	drawing { :self |
		self.discreteColourGradient.drawing
	}

	size { :self |
		self.colourList.size
	}

}

+String {

	namedColourPalette { :collectionName :paletteName |
		system
		.colourPalettes
		.at(collectionName)
		.at(paletteName)
	}

	namedColourPalette { :self |
		self.includes('/').if {
			let [collectionName, paletteName] = self.splitOn('/');
			collectionName.namedColourPalette(paletteName)
		} {
			let answer = [];
			system.colourPalettes.do { :each |
				each.keysAndValuesDo { :key :value |
					(key = self).ifTrue {
						answer.add!(value)
					}
				}
			};
			answer.size.caseOf(
				[
					0L -> { self.error('namedColourPalette: unknown colour palette') },
					1L -> { answer[1L] }
				]
			) {
				self.error('namedColourPalette: multiple matches')
			}
		}
	}

}

+List {

	ColourPalette { :self |
		uncheckedColourPalette(self)
	}

}

+System {

	colourPalettes { :self |
		self.requireLibraryItem(
			'ColourPalettes'
		)
	}

}

LibraryItem(
	name: 'ColourPalettes',
	category: 'Graphics/Colour',
	url: 'https://rohandrape.net/sw/hsc3-data/data/colour/ColourPalettes.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :i |
			i.collect { :j |
				ColourPalette(
					j.collect { :k |
						List(k.parseBase16) / 255.0
					}
				)
			}
		}
	}
)
