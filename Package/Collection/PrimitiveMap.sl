/* Requires: Map WeakMap */

+[Map, WeakMap] {

	Record { :self |
		self.keys.allSatisfy(isString/1).if {
			self.uncheckedMapToRecord
		} {
			self.error('@Record: not all keys are strings')
		}
	}

	atIfAbsent { :self :key :ifAbsent/0 |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		if(p1.has(p2)) {
			return p1.get(p2);
		};
		>
		ifAbsent()
	}

	includesKey { :self :key |
		<primitive:	/* (Map, @Object) -> Boolean */
		const p1 = _self;
		const p2 = _key;
		return p1.has(p2);
		>
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		if(p1.has(p2)) {
			const r = p1.get(p2);
			p1.delete(p2);
			return r;
		};
		>
		aFunction()
	}

	uncheckedAt { :self :key |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		return p1.get(p2);
		>
	}

}
