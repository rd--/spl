@Equal {

	hasEqualSlots { :self :operand :aFunction/2 |
		self.typeName = operand.typeName & {
			self.isEqualByAtNamedSlots(
				operand,
				self.slotNameList,
				aFunction/2
			)
		}
	}

	hasEqualSlots { :self :operand |
		self.hasEqualSlots(operand, isEqual/2)
	}

	[isEqual, =] { :y |
		{ :x |
			isEqual(x, y)
		}
	}

	[isEqual, =] { :self :operand |
		self.isIdentical(operand) | {
			self.isEqualBy(operand, isEqual/2)
		}
	}

	isEqualBy { :self :operand :aFunction/2 |
		/* self.typeResponsibility('@Equal>>isEqualBy') */
		self.hasEqualSlots(operand, aFunction/2)
	}

	isEqualByAtNamedSlots { :self :operand :slotNameList :aFunction/2 |
		<primitive:
		const p1 = _self;
		const p2 = _operand;
		const p3 = _slotNameList;
		const p4 = _aFunction_2;
		return p3.every((key) => p4(p1[key], p2[key]));
		>
	}

	isEqualOn { :self :operand :f/1 |
		isEqual(f(self), f(operand))
	}

	[isSimilar, ~] { :self :anObject |
		self.isEqualBy(anObject, ~)
	}

	[isUnequal, !=] { :self :anObject |
		isEqual(self, anObject).not
	}

}
