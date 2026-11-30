@ImplicitInteger {

	integerLength { :self :radix |
		integerLength(Integer(self), Integer(radix))
	}

	integerLength { :self |
		self.integerLength(10L)
	}

	integerString { :self :radix |
		integerString(Integer(self), Integer(radix))
	}

	integerString { :self |
		self.integerString(10L)
	}

}
