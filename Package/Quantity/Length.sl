@Length {

	inAngstroms { :self |
		self.inMetres * 1E10
	}

	inAstronomicalUnits { :self |
		self.inMetres / 1.495978707E11
	}

	inCentimetres { :self |
		self.inMetres * 1E2
	}

	inFeet { :self |
		self.inMetres / 0.3048
	}

	inInches { :self |
		self.inMillimetres / 25.4
	}

	inKilometres { :self |
		self.inMetres / 1E3
	}

	inLightYears { :self |
		self.inMetres / 9.4607E15
	}

	inMetres { :self |
		self.typeResponsibility('@Length>>inMetres')
	}

	inMicrometres { :self |
		self.inMetres * 1E-6
	}

	inMiles { :self |
		self.inMetres / 1609.344
	}

	inMillimetres { :self |
		self.inMetres * 1E3
	}

	inNanometres { :self |
		self.inMetres * 1E9
	}

	inNauticalMiles { :self |
		self.inMetres / 1852
	}

	inParsecs { :self |
		self.inMetres / 3.0857E16
	}

	inPicas { :self |
		self.inMillimetres / 4.2333
	}

	inPicometres { :self |
		self.inMetres * 1E12
	}

	inPoint { :self |
		self.inMillimetres / 0.3528
	}

	inYards { :self |
		self.inMetres / 0.9144
	}

}

+@Number {

	Length { :self |
		Quantity(self, 'metre')
	}

	angstroms { :self |
		(self * 1E-10).metres
	}

	astronomicalUnits { :self |
		(self * 149597870700L).metres
	}

	centimetres { :self |
		(self * 1E-2).metres
	}

	feet { :self |
		(self * 0.3048).metres
	}

	inches { :self |
		(self * 25.4).millimetres
	}

	kilometres { :self |
		(self * 1000L).metres
	}

	lightYears { :self |
		(self * 9.4607E15).metres
	}

	miles { :self |
		(self * 1609.344).metres
	}

	millimetres { :self |
		(self * 1E-3).metres
	}

	nanometres { :self |
		(self * 1E-9).metres
	}

	nauticalMiles { :self |
		(self * 1852).metres
	}

	parsecs { :self |
		(self * 3.0857E16).metres
	}

	picas { :self |
		(self * 4.2333).millimetres
	}

	picometres { :self |
		(self * 1E-12).metres
	}

	point { :self |
		(self * 0.3528).millimetres
	}

	yards { :self |
		(self * 0.9144).metres
	}

}
