Boolean! : [Object, Copy, Store, Equal, Compare, Json] {

	==> { :self :aFunction/0 |
		self.if {
			aFunction()
		} {
			true
		}
	}

	Boolean { :self |
		self
	}

	always { :self :aFunction/0 |
		aFunction()
	}

	[and, &] { :self :aFunction/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_0);
		return _Boolean(a && b());
		>
	}

	assertIsBoolean { :self |
		self
	}

	boole { :self |
		self.if { 1L } { 0L }
	}

	compare { :self :operand |
		compareOn(self, operand, boole/1)
	}

	[encodeJson, booleanToJson] { :self |
		self.uncheckedEncodeJson
	}

	[evaluatingAnd, &&] { :self :anObject |
		self & {
			anObject.assertIsBoolean
		}
	}

	[evaluatingOr, ||] { :self :anObject |
		self | {
			anObject.assertIsBoolean
		}
	}

	if { :self :whenTrue/0 :whenFalse/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_whenTrue_0);
		const c = sl.primitiveValue(_whenFalse_0);
		return a ? b() : c();
		>
	}

	ifFalse { :self :whenFalse/0 |
		self.if {
			nil
		} {
			whenFalse()
		}
	}

	ifFalseIfTrue { :self :whenFalse/0 :whenTrue/0 |
		self.if(whenTrue/0, whenFalse/0)
	}

	ifTrue { :self :whenTrue/0 |
		self.if {
			whenTrue()
		} {
			nil
		}
	}

	implies { :p :q/0 |
		p.not | { q() }
	}

	[isEqual, =] { :self :anObject |
		self.isIdentical(anObject)
	}

	[isIdentical, ==] { :self :anObject |
		anObject.isBoolean & {
			self.isIdenticalPrimitive(anObject)
		}
	}

	[isImmediate, isPrimitive] { :unused |
		true
	}

	isLiteral { :self |
		true
	}

	not { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a ? _false : _true;
		>
	}

	[notAnd, nand] { :self :aFunction/0 |
		/* (self & { aFunction() } ).not */
		self.not | {
			aFunction().not
		}
	}

	[notOr, nor] { :self :aFunction/0 |
		self.not & {
			aFunction().not
		}
	}

	[or, |] { :self :aFunction/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_0);
		return _Boolean(a || b());
		>
	}

	shallowCopy { :self |
		self
	}

	storeString { :self |
		self.if {
			'true'
		} {
			'false'
		}
	}

	xor { :self :aBoolean |
		aBoolean.if { self = false } { self = true }
	}

}

+@Object {

	assertIsBoolean { :self |
		self.error('assertIsBoolean')
	}

}

+[Integer, @SmallInteger] {

	Boolean { :self |
		(self = 0L).if {
			false
		} {
			(self = 1L).if {
				true
			} {
				self.error('Boolean: not 0 or 1')
			}
		}
	}

	assertIsBoole { :self |
		(self = 0 | { self = 1 }).if {
			self
		} {
			self.error('assertIsBoole: not 0 or 1')
		}
	}

	[evaluatingAnd, &&] { :self :aBoole |
		self.assertIsBoole.bitAnd(aBoole.assertIsBoole)
	}

	[evaluatingOr, ||] { :self :aBoole |
		self.assertIsBoole.bitOr(aBoole.assertIsBoole)
	}

}

+String {

	isBooleanString { :self |
		self = 'true' | {
			self = 'false'
		}
	}

	parseBoolean { :self :elseClause/0 |
		(self = 'true').if {
			true
		} {
			(self = 'false').if {
				false
			} {
				elseClause()
			}
		}
	}

	parseBoolean { :self |
		self.parseBoolean {
			self.error('parseBoolean')
		}
	}

}

+List {

	isBooleanVector { :self |
		self.allSatisfy(isBoolean/1)
	}

}
