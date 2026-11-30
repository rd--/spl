AxonometricProjection : [Object, Equal] {

	| xRadius xTheta yRadius yTheta zRadius zTheta | <Float>

	polarCoordinates { :self |
		[
			self.xRadius self.xTheta;
			self.yRadius self.yTheta;
			self.zRadius self.zTheta
		]
	}

	transformationMatrix { :self |
		[
			[
				self.xRadius * self.xTheta.cos,
				self.yRadius * self.yTheta.cos,
				self.zRadius * self.zTheta.cos
			],
			[
				self.xRadius * self.xTheta.sin,
				self.yRadius * self.yTheta.sin,
				self.zRadius * self.zTheta.sin
			],
			[
				0,
				0,
				0
			]
		]
	}

	unaryFunction { :self |
		let matrix = self.transformationMatrix;
		{ :aVector |
			let [x, y, _] = matrix.dot(aVector);
			[x, y]
		}
	}

}

+Float {

	AxonometricProjection { :gamma :beta :alpha :z :y :x |
		uncheckedAxonometricProjection(
			x, 1.pi - alpha,
			y, 0.5.pi + beta,
			z, gamma
		)
	}

}

+List {

	AxonometricProjection { :self |
		let [x, y, z] = self;
		uncheckedAxonometricProjection(
			x[1], x[2],
			y[1], y[2],
			z[1], z[2]
		)
	}

}

+String {

	namedAxonometricProjection { :self :alpha |
		self.caseOf(
			[
				'CabinetOblique' -> { AxonometricProjection(alpha, 0.0, 0.0, 0.5, 1.0, 1.0) }
			]
		) {
			self.error('namedAxonometricProjection: alpha')
		}
	}

	namedAxonometricProjection { :self |
		self.caseOf(
			[
				'CavalierOblique' -> { AxonometricProjection(1/4.pi, 0.0, 0.0, 1.0, 1.0, 1.0) },
				'Isometric' -> { AxonometricProjection(1/6.pi, 0.0, 1/6.pi, 1.0, 1.0, 1.0) },
				'Planometric' -> { AxonometricProjection(1/5.pi, 0.0, 1/4.pi, 1.0, 1.0, 1.0) }
			]
		) {
			self.error('namedAxonometricProjection')
		}
	}

}
