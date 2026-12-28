Writing : [Object, Geometry] {

	| string referenceCoordinate alignmentRule | <String>

	boundingBox { :self |
		let c = self.lowerLeft;
		[
			c - [10.0, 10.0],
			c + [self.string.size * 10.0, 20.0]
		]
	}

	embeddingDimension { :self |
		self.referenceCoordinate.size
	}

	lowerLeft { :self |
		let c = self.referenceCoordinate;
		self.alignmentRule.caseOf(
			[
				'Center' -> {
					c - [self.string.size * 4.0, 5.0]
				},
				'LowerLeft' -> {
					c
				},
				'LowerRight' -> {
					c - [self.string.size * 8.0, 0.0]
				}
			]
		)
	}

	svgFragment { :self :options |
		let precision = options['precision'];
		let [x, y] = self.lowerLeft;
		[
			'<g x="%" y="%" transform="translate(%, %) scale(1, -1)">'.format(
				[
					x.decimalStringToScale(precision),
					y.decimalStringToScale(precision),
					x.decimalStringToScale(precision),
					y.decimalStringToScale(precision)
				]
			),
			'<text fill="black" stroke="none" font-family="monospace">%</text>'.format(
				[
					self.string
				]
			),
			'</g>'
		]
	}

}

+String {

	Writing { :self :referenceCoordinate List :alignmentRule String |
		uncheckedWriting(self, referenceCoordinate, alignmentRule)
	}

}
