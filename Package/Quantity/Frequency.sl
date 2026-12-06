@Frequency {

	Duration { :self |
		Duration(1.0 / self.inHertz)
	}

	cyclesPerMinute { :self |
		self.inHertz * 60.0
	}

	cyclesPerSecond { :self |
		self.inHertz
	}

	inGigahertz { :self |
		self.inHertz / 1.0E9
	}

	inHertz { :self |
		self.typeResponsibility('@Frequency>>inHertz')
	}

	inKilohertz { :self |
		self.inHertz / 1.0E3
	}

	inMegaherz { :self |
		self.inHertz / 1.0E6
	}

	inMel { :self |
		self.inHertz.hertzToMel
	}

}

+Float {

	Frequency { :self |
		Quantity(self, 'hertz')
	}

}

+@Collection {

	Frequency { :self |
		self.collect(Frequency/1)
	}

	hertzToMel { :self |
		self.collect(hertzToMel/1)
	}

	melToHertz { :self |
		self.collect(melToHertz/1)
	}

}

+@Number {

	decahertz { :self |
		(self * 1.0E1).hertz
	}

	gigahertz { :self |
		(self * 1.0E9).hertz
	}

	hectohertz { :self |
		(self * 1.0E2).hertz
	}

	hertzToMel { :self |
		2595.0 * (1.0 + (self / 700.0)).log(10.0)
	}

	kilohertz { :self |
		(self * 1.0E3).hertz
	}

	megaherz { :self |
		(self * 1.0E6).hertz
	}

	mel { :self |
		self.melToHertz.hertz
	}

	melToHertz { :self |
		700.0 * ((10.0 ^ (self / 2595.0)) - 1.0)
	}

}
