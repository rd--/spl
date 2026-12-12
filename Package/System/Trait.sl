Trait! : [Object, Equal] {

	addMethodsTo { :self :aCollection |
		trait.methodDictionary.values.do { :method |
			aCollection.add!(method)
		}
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
