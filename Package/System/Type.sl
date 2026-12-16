Type! : [Object, Equal] {

	category { :self |
		system.categoryDictionary.categoryOf('type', self.name)
	}

	constructorName { :self |
		['new', self.name, '/0'].stringCatenate
	}

	instanceOf { :self |
		let void = system.typeLookup('Void');
		let method = void.methodDictionary[self.constructorName];
		let constructor/0 = method.compiledFunction;
		let instance = constructor();
		instance.initialize!;
		instance
	}

	isMeta { :self |
		self.name.endsWith('^')
	}

	methodDictionary { :self |
		<primitive:	/* (Type) -> Map */
		const p1 = _self;
		return p1.methodDictionary;
		>
	}

	methodList { :self |
		self.methodDictionary.values
	}

	name { :self |
		<primitive:	/* (Type) -> String */
		const p1 = _self;
		return p1.name;
		>
	}

	packageName { :self |
		<primitive:	/* (Type) -> String */
		const p1 = _self;
		return p1.packageName;
		>
	}

	printString { :self |
		'<%>'.format([self.name])
	}

	pseudoSlotNameList { :self |
		['name', 'packageName', 'traitNameList', 'slotNameList', 'methodDictionary']
	}

	slotNameList { :self |
		<primitive:	/* (Type) -> String[] */
		const p1 = _self;
		return p1.slotNameArray;
		>
	}

	traitList { :self |
		self.traitNameList.collect { :each |
			system.traitLookup(each)
		}
	}

	traitNameList { :self |
		<primitive:	/* (Type) -> String[] */
		const p1 = _self;
		return p1.traitNameArray;
		>
	}

}
