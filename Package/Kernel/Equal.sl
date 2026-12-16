@Equal {

	hasEqualSlots { :self :anObject :aFunction/2 |
		self.typeName = anObject.typeName & {
			self.isEqualByAtNamedSlots(
				anObject,
				self.slotNameList,
				aFunction/2
			)
		}
	}

	hasEqualSlots { :self :anObject |
		self.hasEqualSlots(anObject, isEqual/2)
	}

	[isEqual, =] { :y |
		{ :x |
			isEqual(x, y)
		}
	}

	[isEqual, =] { :self :anObject |
		self.isEqualBy(anObject, isEqual/2)
	}

	isEqualBy { :self :anObject :aFunction/2 |
		/* self.typeResponsibility('@Equal>>isEqualBy') */
		self.hasEqualSlots(anObject, aFunction/2)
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
