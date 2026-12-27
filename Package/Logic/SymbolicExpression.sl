+@Number {

	isNumericConstant { :self :operand |
		self = operand
	}

}

+@Collection {

	isNumericConstant { :unused :unusedOperand |
		false
	}

}

@SymbolicObject {

	[isEqual, =] { :self :anObject |
		'equal'.symbolicPrimitive([self, anObject])
	}

	[isSimilar, ~] { :self :anObject |
		'similar'.symbolicPrimitive([self, anObject])
	}

}

@SymbolicBoolean {

	& { :self :aFunction/0 |
		'and'.symbolicPrimitive([self, aFunction()])
	}

	if { :self :whenTrue/0 :whenFalse/0 |
		'if'.symbolicPrimitive([self, whenTrue(), whenFalse()])
	}

	not { :self |
		'not'.symbolicPrimitive([self])
	}

	[or, |] { :self :aFunction/0 |
		'or'.symbolicPrimitive([self, aFunction()])
	}

}

@SymbolicCompare {

	[isGreater, >] { :self :operand |
		'greater'.symbolicPrimitive([self, operand])
	}

	[isGreaterOrEqual, >=] { :self :operand |
		'greaterEqual'.symbolicPrimitive([self, operand])
	}

	[isLess, <] { :self :operand |
		'less'.symbolicPrimitive([self, operand])
	}

	[isLessOrEqual, <=] { :self :operand |
		'lessEqual'.symbolicPrimitive([self, operand])
	}

	[maximum, max] { :self :operand |
		'max'.symbolicPrimitive([self, operand])
	}

	[minimum, min] { :self :operand |
		'min'.symbolicPrimitive([self, operand])
	}

}

@SymbolicNumber {

	[absoluteValue, abs] { :self |
		'abs'.symbolicPrimitive([self])
	}

	[adaptToIntegerAndApply, adaptToNumberAndApply] { :self :receiver :aFunction/2 |
		SymbolicExpression(
			aFunction/2.unqualifiedName,
			[receiver, self]
		).simplifyConstantMath
	}

	atan2 { :self :operand |
		'atan2'.symbolicPrimitive([self, operand])
	}

	conjugate { :self |
		'conjugate'.symbolicPrimitive([self])
	}

	cos { :self |
		'cos'.symbolicPrimitive([self])
	}

	[cot, cotangent] { :self |
		'cot'.symbolicPrimitive([self])
	}

	[csc, cosecant] { :self |
		'csc'.symbolicPrimitive([self])
	}

	[divide, /] { :self :operand |
		operand.isNumericConstant(1).if {
			self
		} {
			'divide'.symbolicPrimitive([self, operand])
		}
	}

	exp { :self |
		'exp'.symbolicPrimitive([self])
	}

	fractionalPart { :self |
		'fractionalPart'.symbolicPrimitive([self])
	}

	integerPart { :self |
		'integerPart'.symbolicPrimitive([self])
	}

	gamma { :self |
		'gamma'.symbolicPrimitive([self])
	}

	isIntegerValuedNumber { :unused |
		false
	}

	isNumericConstant { :unused :unusedOperand |
		false
	}

	log { :self :base |
		'log'.symbolicPrimitive([self, base])
	}

	log { :self |
		'log'.symbolicPrimitive([self])
	}

	log10 { :self |
		'log'.symbolicPrimitive([self, 10])
	}

	log2 { :self |
		'log'.symbolicPrimitive([self, 2])
	}

	[modulo, mod, %] { :self :operand |
		'mod'.symbolicPrimitive([self, operand])
	}

	one { :unused |
		1
	}

	[plus, +] { :self :operand |
		operand.isNumericConstant(0).if {
			self
		} {
			'plus'.symbolicPrimitive([self, operand])
		}
	}

	[power, ^] { :self :operand |
		'power'.symbolicPrimitive([self, operand])
	}

	[quotient, //] { :self :operand |
		'quotient'.symbolicPrimitive([self, operand])
	}

	[remainder, \\] { :self :operand |
		'remainder'.symbolicPrimitive([self, operand])
	}

	[sec, secant] { :self |
		'sec'.symbolicPrimitive([self])
	}

	sech { :self |
		'sech'.symbolicPrimitive([self])
	}

	sin { :self |
		'sin'.symbolicPrimitive([self])
	}

	[sqrt, squareRoot] { :self |
		'sqrt'.symbolicPrimitive([self]) /* √ */
	}

	[subtract, -] { :self :operand |
		operand.isNumericConstant(0).if {
			self
		} {
			'subtract'.symbolicPrimitive([self, operand])
		}
	}

	tan { :self |
		'tan'.symbolicPrimitive([self])
	}

	[times, *] { :self :operand |
		operand.isNumericConstant(1).if {
			self
		} {
			'times'.symbolicPrimitive([self, operand])
		}
	}

	truncate { :self |
		'truncate'.symbolicPrimitive([self])
	}

}

Symbol : [Object, Store, Number, SymbolicObject, SymbolicBoolean, SymbolicCompare, SymbolicNumber] {

	| name | <String>

	isEqualSymbolicExpression { :self :anObject |
		self == anObject
	}

	operatorName { :self |
		let name = self.name;
		name.splOperatorSymbolToken.ifNil {
			name
		}
	}

	printString { :self |
		self.operatorName
	}

}

+System {

	symbolDictionary { :self |
		self.cached('symbolDictionary') {
			Record()
		}
	}

}

+String {

	Symbol { :self |
		system.symbolDictionary.atIfAbsentPut!(self) {
			uncheckedSymbol(self)
		}
	}

}

SymbolicExpression : [Object, Store, Number, SymbolicObject, SymbolicBoolean, SymbolicCompare, SymbolicNumber, Do] {

	| operator operands |

	Tree { :self |
		Tree(
			self.operator,
			self.operands.collect { :each |
				each.isSymbolicExpression.if {
					each.Tree
				} {
					Tree(each, [])
				}
			}
		)
	}

	commonSubexpressions { :self :aFunction/2 |
		let all = UnsortedSet();
		let common = UnsortedSet();
		all.comparator := aFunction/2;
		common.comparator := aFunction/2;
		self.do { :each |
			each.isSymbolicExpression.ifTrue {
				all.includes(each).if {
					common.uncheckedInclude!(each)
				} {
					all.uncheckedInclude!(each)
				}
			}
		};
		common.List
	}

	do { :self :aFunction/1 |
		aFunction(self);
		self.operator.isSymbolicExpression.if {
			self.operator.do(aFunction/1)
		} {
			aFunction(self.operator)
		};
		self.operands.do { :each |
			each.isSymbolicExpression.if {
				each.do(aFunction/1)
			} {
				aFunction(each)
			}
		}
	}

	isEqualSymbolicExpression { :self :anObject |
		anObject.isSymbolicExpression & {
			self.operator.isEqualSymbolicExpression(anObject.operator) & {
				let m = self.operands.size;
				let n = anObject.operands.size;
				m = n & {
					1.to(m).allSatisfy { :i |
						let p = self.operands[i];
						let q = anObject.operands[i];
						p.isEqualSymbolicExpression(q)
					}
				}
			}
		}
	}

	printString { :self |
		let operator = self.operator;
		let lhs = operator.isSymbol.if {
			operator.operatorName
		} {
			operator.printString
		};
		self.operands.isEmpty.if {
			'(%)'.format([lhs])
		} {
			'(% %)'.format(
				[
					lhs,
					self.operands.collect { :each |
						each.isFloat.if {
							each.recogniseSymbolicExpression
						} {
							each
						}.concisePrintString
					}.unwords
				]
			)
		}
	}

	simplifyConstantMath { :self |
		(self.operands.size = 2).if {
			let [p, q] = self.operands;
			let simplify = { :k |
				p.isNumericConstant(k).if {
					q
				} {
					q.isNumericConstant(k).if {
						p
					} {
						self
					}
				}
			};
			self.operator.name.caseOf(
				[
					'plus' -> { simplify(0) },
					'times' -> { simplify(1) }
				]
			) {
				self
			}
		} {
			self
		}
	}

}

+[SymbolicExpression, Symbol] {

	SymbolicExpression { :self :aList |
		newSymbolicExpression().initializeSlots(self, aList)
	}

}

+String {

	SymbolicExpression { :self :aList |
		SymbolicExpression(Symbol(self), aList)
	}

	symbolicBinaryPrimitive { :self |
		{ :i :j |
			self.symbolicPrimitive([i, j])
		}
	}

	symbolicPrimitive { :self :operands |
		operands.anySatisfy(isList/1).if {
			operands.multipleChannelExpand.collect { :each |
				SymbolicExpression(self, each)
			}
		} {
			SymbolicExpression(self, operands)
		}
	}

	symbolicUnaryPrimitive { :self |
		{ :i |
			self.symbolicPrimitive([i])
		}
	}

}

+Function {

	SymbolicExpression { :self :parameterNames |
		(self.argumentCount = parameterNames.size).if {
			self.applyList(parameterNames.collect(Symbol/1))
		} {
			self.error('SymbolicExpression: arity error', [parameterNames])
		}
	}

	SymbolicExpression { :self |
		self.SymbolicExpression(
			'greek'.namedAlphabet.take(self.argumentCount)
		)
	}

}

+[Float] {

	isEqualSymbolicExpression { :self :anObject |
		self == anObject
	}

}

+Float {

	recogniseSymbolicExpression { :self |
		self.caseOf(
			[
				1.pi -> { Symbol('π') },
				2.pi -> { 2 * Symbol('π') }
			]
		) {
			self
		}
	}

}
