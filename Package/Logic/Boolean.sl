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
		<primitive:	/* (Boolean, Function) -> Boolean */
		const p1 = _self;
		const p2 = _aFunction_0;
		return p1 && p2();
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
		<primitive:	/* (Boolean, Function->T, Function->T) -> T */
		const p1 = _self;
		const p2 = _whenTrue_0;
		const p3 = _whenFalse_0;
		return p1 ? p2() : p3();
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

	isImmediate { :unused |
		true
	}

	isLiteral { :self |
		true
	}

	not { :self |
		<primitive:	/* (Boolean) -> Boolean */
		const p1 = _self;
		return p1 ? false : true;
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
		<primitive:	/* (Boolean, Function) -> Boolean */
		const p1 = _self;
		const p2 = _aFunction_0;
		return p1 || p2();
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

+Integer {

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
