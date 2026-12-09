SomRandom : [Object] {

	| seed |

	next { :self |
		self.seed := ((self.seed * 1309.0) + 13849.0).bitAnd(65535.0);
		Integer(self.seed)
	}

}

+Void {

	SomRandom {
		newSomRandom().initializeSlots(74755.0)
	}

}

