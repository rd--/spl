@Object {

	abbreviatedPrintString { :self |
		self.typeName.withIndefiniteArticle
	}

	assert { :self :aString :aFunction/0 |
		aFunction().if {
			self
		} {
			self.error('Assertion failed', [aString])
		}
	}

	assert { :self :aFunction/0 |
		self.assert('*unknown context*', aFunction/0)
	}

	caseOf { :self :aCollection :otherwise/0 |
		withReturn { :return/1 |
			aCollection.associationsDo { :each |
				(each.key = self).ifTrue {
					let f/0 = each.value;
					f().return
				}
			};
			otherwise()
		}
	}

	caseOf { :self :aCollection |
		self.caseOf(aCollection) {
			self.caseOfError
		}
	}

	caseOfError { :self |
		self.error('@Object>>caseOfError: case not found and no otherwise clause')
	}

	concisePrintString { :self |
		self.printString
	}

	constant { :self :argumentCount |
		argumentCount.caseOf(
			[
				0 -> {
					{
						self
					}
				},
				1 -> {
					{ :unusedObject |
						self
					}
				},
				2 -> {
					{ :unusedFirstArgument :unusedSecondArgument |
						self
					}
				}
			]
		)
	}

	constant { :self |
		self.constant(1)
	}

	debugString { :self |
		<primitive:	/* @Object -> String */
		const p1 = _self;
		return p1.toString();
		>
	}

	displayString { :self |
		self.concisePrintString
	}

	error { :self :message :parameters |
		self.errorValue(message, parameters).signal
	}

	error { :self :message |
		self.error(message, [])
	}

	errorMessage { :self :message :parameters |
		'%: %: %: (%)'.format(
			[
				self.typeName,
				message,
				parameters.printString,
				self.printStringLimitedTo(16)
			]
		)
	}

	errorValue { :self :message :parameters |
		let description = self.errorMessage(message, parameters);
		Error(description)
	}

	identity { :self |
		self
	}

	initialize! { :self |
		self
	}

	inspectAsList { :self :maxIndices |
		[
			['Type' -> self.typeDefinition],
			self.slotList,
			self.pseudoSlotList,
			self.isIndexable.if {
				self
				.indices
				.take(maxIndices)
				.collect { :each |
					each.displayString -> self[each]
				}
			} {
				[]
			}
		].catenate
	}

	[isIdentical, ==] { :self :operand |
		<primitive:	/* (@Object, @Object) -> Boolean */
		const p1 = _self;
		const p2 = _operand;
		return p1 === p2;
		>
	}

	isImmediate { :unused |
		false
	}

	isJson { :self |
		false
	}

	isLiteral { :self |
		false
	}

	[isNonidentical, !==] { :self :operand |
		(self == operand).not
	}

	leftIdentity { :self :anObject |
		self
	}

	notificationMessage { :self :message |
		'%: %: (%)'.format(
			[
				self.typeName,
				message,
				self.printStringLimitedTo(16)
			]
		)
	}

	notify { :self :message |
		system.printLine(self.notificationMessage(message));
		self
	}

	perform { :self :aString |
		let f/1 = system.methodLookupAtType(aString, 1, self.typeName).compiledFunction;
		f(self)
	}

	perform { :self :aString :aValue |
		let f/2 = system.methodLookupAtType(aString, 2, self.typeName).compiledFunction;
		f(self, aValue)
	}

	primitiveObjectDeepCopy { :self |
		<primitive:	/* (@Object) -> @Object */
		const p1 = _self;
		return structuredClone(p1);
		>
	}

	primitiveObjectShallowCopy { :self |
		<primitive:	/* (@Object) -> @Object */
		const p1 = _self;
		return Object.assign({}, p1);
		>
	}

	printString { :self |
		self.typeName.withIndefiniteArticle
	}

	printStringLimitedTo { :self :count |
		let answer = self.printString;
		(answer.size > count).if {
			answer.abbreviateTo(count)
		} {
			answer
		}
	}

	pseudoSlotList { :self |
		self.pseudoSlotNameList.collect { :each |
			each -> self.perform(each)
		}
	}

	pseudoSlotNameList { :self |
		[]
	}

	rightIdentity { :self :anObject |
		anObject
	}

	slotList { :self |
		self
		.typeDefinition
		.slotNameList
		.collect { :each |
			each -> self.perform(each)
		}
	}

	slotNameList { :self |
		self.typeDefinition.slotNameList
	}

	slotValueList { :self |
		self.typeDefinition.slotNameList.collect { :each |
			self.uncheckedSlotRead(each)
		}
	}

	then { :self :aFunction/1 |
		self.aFunction
	}

	typeDefinition { :self |
		system.typeLookup(self.typeName)
	}

	typeName { :self |
		<primitive:	/* (@Object) -> String */
		const p1 = _self;
		return sl.typeName(p1);
		>
	}

	uncheckedSlotRead { :self :key |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		return p1[p2];
		>
	}

	uncheckedSlotReadList { :self :keyList |
		<primitive:
		const p1 = _self;
		const p2 = _keyList;
		return p2.map((key) => p1[key]);
		>
	}

	uncheckedSlotWrite { :self :key :value |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		p1[p2] = p3;
		>
		nil
	}

	value { :self |
		self.shouldNotImplement('value')
	}

	warning { :self :message :parameters |
		self.errorValue(message, parameters).description.printLine;
		self
	}

	warning { :self :message |
		self.warning(message, [])
	}

	yourself { :self |
		self
	}

}
