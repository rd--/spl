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
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		if(a.has(b)) {
			return a.get(b);
		};
		>
		ifAbsent()
	}

	includesKey { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return sl.slBoolean(a.has(b));
		>
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		if(a.has(b)) {
			const removed = a.get(b);
			a.delete(b);
			return removed;
		};
		>
		aFunction()
	}

	uncheckedAt { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return a.get(b);
		>
	}

}
