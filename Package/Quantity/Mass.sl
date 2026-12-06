@Mass {

	inGrams { :self |
		self.inKilograms * 1.0E3
	}

	inKilograms { :self |
		self.typeResponsibility('@Mass>>inKilograms')
	}

	inOunces { :self |
		self.inGrams * 28.349523125
	}

	inPounds { :self |
		self.inKilograms * 0.45359237
	}

}

+Float {

	Mass { :self |
		Quantity(self, 'kilogram')
	}

}

+@Number {

	grams { :self |
		(self * 1.0E-3).kilograms
	}

	milligrams { :self |
		(self * 1.0E-6).kilograms
	}

	ounces { :self |
		(self * 28.349523125).grams
	}

	pounds { :self |
		(self * 0.45359237).kilograms
	}

}
