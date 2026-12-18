Ugen! : [Object, Number] {

	adaptToFractionAndApply { :self :operand :aFunction/2 |
		adaptToNumberAndApply(self, Float(operand), aFunction/2)
	}

	adaptToIntegerAndApply { :self :operand :aFunction/2 |
		adaptToNumberAndApply(self, Float(operand), aFunction/2)
	}

	adaptToNumberAndApply { :self :operand :aFunction/2 |
		let methodName = aFunction/2.name;
		let methodNameWithoutArity = methodName.allButLast(2);
		let method = system.methodLookupAtType(
			methodNameWithoutArity,
			2L,
			'Ugen'
		);
		method.compiledFunction.binaryApply(operand, self)
	}

	isScalar { :self |
		false
	}

	port { :self |
		<primitive:
		let p1 = _self;
		return p1.port;
		>
	}

	printString { :self |
		[
			self.scUgen.printString,
			self.port.printString
		].stringIntercalate(':')
	}

	pseudoSlotNameList { :self |
		['scUgen', 'port']
	}

	scUgen { :self |
		<primitive:
		let p1 = _self;
		return p1.scUgen;
		>
	}

}

+String {

	encodeUgen { :self :ugen |
		self.encodeUgenAt(
			ugen.busOffset,
			ugen
		)
	}

	encodeUgenAt { :self :bus :ugen |
		<primitive:
		let p1 = _self;
		let p2 = _bus;
		let p3 = _ugen;
		return sc.encodeUgen(p1, sc.wrapOut(p2, p3));
		>
	}

	kr { :self :defaultValue |
		self.namedControl(defaultValue)
	}

	namedControl { :self :defaultValue |
		<primitive:
		let p1 = _self;
		let p2 = _defaultValue;
		return sc.localControlInput(p1, -1, p2);
		>
	}

}

+List {

	busOffset { :self |
		/* ['busOffset', self.size].printLine; */
		self.size.caseOf(
			[
				2L -> {
					system.preference(
						[
							'ScSynth'
							'Outputs'
							'Stereo'
							'BusOffset'
						],
						0L
					)
				},
				system.scSynth.mainOutputs -> {
					system.preference(
						[
							'ScSynth'
							'Outputs'
							'Main'
							'BusOffset'
						],
						0L
					)
				}
			]
		) {
			0
		}
	}

}

+Ugen {

	busOffset { :self |
		system.preference(
			[
				'ScSynth'
				'Outputs'
				'Mono'
				'BusOffset'
			],
			0L
		)
	}

}

+[Ugen, List] {

	printUgenGraph { :self |
		<primitive:
		let p1 = _self;
		sc.printSyndefOfAt(p1, p1.busOffset);
		>
		nil
	}

}
