/* Requires: BitSet String */

ResidueSet : [Object, New, Store, Equal, Do, Collection, Add, Remove] {

	| commonResidueSet modulus | <IdentitySet>

	[BitSet, residueSetToBitSet] { :self |
		BitSet(
			self.commonResidueSet,
			self.modulus
		)
	}

	[IdentitySet, residueSetToIdentitySet] { :self |
		self.commonResidueSet.copy
	}

	[List, residueSetToList] { :self |
		self.positionVector
	}

	bitString { :self |
		BitSet(self).bitString
	}

	bitVector { :self |
		let positions = self.commonResidueSet;
		0.to(self.modulus).collect { :each |
			positions.includes(each).boole
		}
	}

	boxNotation { :self |
		BitSet(self).boxNotation
	}

	complement { :self |
		BitSet(self).complement.ResidueSet
	}

	do { :self :aFunction/1 |
		self.commonResidueSet.do(aFunction/1)
	}

	include! { :self :anInteger |
		self.commonResidueSet.include!(
			anInteger % self.modulus
		)
	}

	[plus, +] { :self :anInteger |
		ResidueSet(
			self.commonResidueSet + anInteger,
			self.modulus
		)
	}

	positionVector { :self |
		List(self.commonResidueSet).sort
	}

	size { :self |
		self.commonResidueSet.size
	}

	species { :self |
		{ :unused |
			ResidueSet([], self.modulus)
		}
	}

	storeString { :self |
		'ResidueSet(%, %)'.format(
			[
				self.positionVector.storeString,
				self.modulus.printString
			]
		)
	}

	[subtract, -] { :self :anInteger |
		ResidueSet(
			self.commonResidueSet - anInteger,
			self.modulus
		)
	}

	[times, *] { :self :anInteger |
		ResidueSet(
			self.commonResidueSet * anInteger,
			self.modulus
		)
	}

}

+[Integer, @SmallInteger] {

	leastResidueSystem { :modulus |
		ResidueSet(
			0L.to(modulus - 1L),
			modulus
		)
	}

}

+IdentitySet {

	ResidueSet { :self :modulus |
		uncheckedResidueSet(
			self % modulus,
			modulus
		)
	}

}

+@Collection {

	ResidueSet { :self :modulus |
		ResidueSet(
			IdentitySet(self),
			modulus
		)
	}

}

+BitSet {

	ResidueSet { :self |
		ResidueSet(
			self.positionVector,
			self.capacity
		)
	}

}

+String {

	ResidueSet { :self |
		self.BitSet.ResidueSet
	}

}
