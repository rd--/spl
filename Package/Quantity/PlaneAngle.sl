@PlaneAngle {

	cos { :self |
		self.inRadians.cos
	}

	dmsList { :self |
		self.inDegrees.dmsList
	}

	inDegrees { :self |
		self.inRadians / 1.0.pi * 180.0
	}

	inGradians { :self |
		self.inRadians / 400.0
	}

	inRadians { :self |
		self.typeResponsibility('@PlaneAngle>>inRadians')
	}

	isAcute { :self |
		self.inRadians < 1/2.pi
	}

	isFull { :self |
		self.inRadians.isVeryClose(2.0.pi)
	}

	isObtuse { :self |
		self.inRadians > 1/2.pi & {
			self.inRadians < 1.0.pi
		}
	}

	isReflex { :self |
		self.inRadians > 1.pi & {
			self.inRadians < 2.pi
		}
	}

	isRight { :self |
		self.inRadians.isVeryClose(1/2.pi)
	}

	isStraight { :self |
		self.inRadians.isVeryClose(1.pi)
	}

	sin { :self |
		self.inRadians.sin
	}

	tan { :self |
		self.inRadians.tan
	}

	vector { :self |
		self.inRadians.angleVector
	}

}

+Float {

	PlaneAngle { :self |
		Quantity(self, 'radians')
	}

}

+@Number {

	degrees { :self |
		(self.pi / 180).radians
	}

	dmsList { :self |
		let b = [60.0, 60.0];
		(self.abs * 60.0 * 60.0).mixedRadixEncode(b) * self.sign
	}

	dmsString { :self |
		self.dmsList.dmsString
	}

	gradians { :self |
		(self * 400.0).radians
	}

}

+List {

	dmsList { :self |
		self.fromDms.dmsList
	}

	dmsString { :self |
		let [d, m, s] = self.dmsList;
		'%°%′%″'.format(
			[
				d.integerString,
				m.integerString,
				s.decimalStringToScale(3L)
			]
		)
	}

	fromDms { :self |
		self.numberCompose([1.0, 1.0 / 60.0, 1.0 / 3600.0])
	}

}

+@Collection {

	degrees { :self |
		self.collect(degrees/1)
	}

	radians { :self |
		self.collect(radians/1)
	}

}
