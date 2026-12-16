/* Requires: List */

IdentitySet! : [Object, New, Copy, Store, Equal, Do, Collection, Add, Remove, Unordered, Set] {

	[List, identitySetToList] { :self |
		<primitive:	/* (IdentitySet) -> List */
		const p1 = _self;
		return Array.from(p1);
		>
	}

	do { :self :aFunction/1 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = (item, _unusedKey, _unusedSet) => p2(item);
		p1.forEach(f);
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
		<primitive:	/* (IdentitySet, @Object) -> Boolean */
		const p1 = _self;
		const p2 = _anObject;
		return p1.has(p2);
		>
	}

	pseudoSlotNameList { :self |
		['size']
	}

	removeAll! { :self |
		<primitive:
		const p1 = _self;
		p1.clear();
		>
		nil
	}

	removeIfAbsent! { :self :anObject :aFunction/0 |
		<primitive:
		const p1 = _self;
		const p2 = _anObject;
		if(p1.has(p2)) {
			p1.delete(p2);
			return p2;
		}
		>
		aFunction()
	}

	shallowCopy { :self |
		<primitive:	/* (IdentitySet) -> IdentitySet  */
		const p1 = _self;
		return new Set(p1);
		>
	}

	size { :self |
		<primitive:	/* (IdentitySet) -> Integer */
		const p1 = _self;
		return BigInt(p1.size);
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
		const p1 = _self;
		const p2 = _anObject;
		p1.add(p2);
		>
		anObject
	}

	uncheckedIncludeAll! { :self :aCollection |
		<primitive:
		const p1 = _self;
		const p2 = _aCollection;
		for (const item of p2) {
			p1.add(item);
		};
		>
		aCollection
	}

	uncheckedRemove { :self :anObject |
		<primitive:
		const p1 = _self;
		const p2 = _anObject;
		p1.delete(p2)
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
		const p1 = _self;
		return new Set(p1);
		>
	}

}
