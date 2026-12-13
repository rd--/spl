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
		/*const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);*/
		const c = sl.primitiveValue(_slotNameList);
		const d = sl.primitiveValue(_aFunction_2);
		return _Boolean(c.every((key) => d(_self[key], _operand[key])));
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
