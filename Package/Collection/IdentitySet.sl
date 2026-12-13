/* Requires: List */

IdentitySet! : [Object, New, Copy, Store, Equal, Do, Collection, Add, Remove, Unordered, Set] {

	[List, identitySetToList] { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _List(Array.from(a));
		>
	}

	do { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		const c = (item, _unusedKey, _unusedSet) => b(item);
		a.forEach(c);
		>
		nil
	}

	include! { :self :anObject |
		anObject.isImmediate.ifFalse {
			self.error('IdentitySet>>include: non-immediate entry', [anObject])
		};
		self.uncheckedInclude!(anObject)
	}

	includes { :self :anObject |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_anObject);
		return _Boolean(a.has(b));
		>
	}

	pseudoSlotNameList { :self |
		['size']
	}

	removeAll! { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		a.clear();
		>
		nil
	}

	removeIfAbsent! { :self :anObject :aFunction/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_anObject);
		if(a.has(b)) {
			a.delete(b);
			return _anObject;
		}
		>
		aFunction()
	}

	shallowCopy { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slIdentitySet(new Set(a));
		>
	}

	size { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Integer(BigInt(a.size));
		>
	}

	species { :unused |
		IdentitySet/0.emptySpecies
	}

	storeString { :self |
		'IdentitySet(%)'.format([self.List.storeString])
	}

	uncheckedInclude! { :self :anObject |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_anObject);
		a.add(b);
		>
		anObject
	}

	uncheckedIncludeAll! { :self :aCollection |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aCollection);
		for (const item of b) {
			a.add(item);
		};
		>
		aCollection
	}

	uncheckedRemove { :self :anObject |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_anObject);
		a.delete(b)
		>
		anObject
	}

}

+Void {

	IdentitySet {
		<primitive:
		return new Set();
		>
	}

}

+@Collection {

	IdentitySet { :self |
		let answer = IdentitySet();
		answer.includeAll!(self);
		answer
	}

}

+@Dictionary {

	IdentitySet { :self |
		self.values.IdentitySet
	}

}

+List {

	IdentitySet { :self |
		self.allSatisfy(isImmediate/1).ifFalse {
			'List>>IdentitySet: non-immediate entry'.error
		};
		self.uncheckedIdentitySet
	}

	uncheckedIdentitySet { :self |
		<primitive:
		return new Set(_self);
		>
	}

}
