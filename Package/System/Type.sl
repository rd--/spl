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
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(a.methodDictionary);
		>
	}

	methodList { :self |
		self.methodDictionary.values
	}

	name { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.name);
		>
	}

	packageName { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.packageName);
		>
	}

	printString { :self |
		'<%>'.format([self.name])
	}

	pseudoSlotNameList { :self |
		['name', 'packageName', 'traitNameList', 'slotNameList', 'methodDictionary']
	}

	slotNameList { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slStringList(a.slotNameArray);
		>
	}

	traitList { :self |
		self.traitNameList.collect { :each |
			system.traitLookup(each)
		}
	}

	traitNameList { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slStringList(a.traitNameArray);
		>
	}

}
