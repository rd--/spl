Trait! : [Object, Equal] {

	addMethodsTo { :self :aCollection |
		trait.methodDictionary.values.do { :method |
			aCollection.add!(method)
		}
	}

	methodDictionary { :self |
		<primitive:	/* (Trait) -> Map */
		const p1 = _self;
		return p1.methodDictionary;
		>
	}

	methodList { :self |
		self.methodDictionary.values
	}

	name { :self |
		<primitive:	/* (Trait) -> String */
		const p1 = _self;
		return p1.name;
		>
	}

	packageName { :self |
		<primitive:	/* (Trait) -> String */
		const p1 = _self;
		return p1.packageName;
		>
	}

	printString { :self |
		self.name
	}

	pseudoSlotNameList { :self |
		['methodDictionary', 'name', 'packageName']
	}

	unqualifiedName { :self |
		self.name.allButFirst
	}

}

+String {

	isTraitName { :self |
		self[1] = '@'
	}

}
