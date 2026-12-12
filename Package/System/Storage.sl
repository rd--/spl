Storage! : [Object, Collection, Dictionary] {

	at { :self :key |
		key.assertIsString;
		self.assertIsValidKey(key);
		self.uncheckedAt(key)
	}

	includesKey { :self :key |
		self.keys.includes(key)
	}

	[indices, keys] { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const r = [];
		for(let index = 0; index < a.length; index++) {
			r.push(a.key(index));
		};
		return sl.slStringList(r);
		>
	}

	[isEqual, =] { :self :anObject |
		isIdentical(self, anObject)
	}

	put! { :self :key :value |
		key.assertIsString;
		value.assertIsString;
		self.uncheckedPut!(key, value)
	}

	removeAll! { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		a.clear();
		>
		nil
	}

	removeKey! { :self :key |
		self.removeKeyIfAbsent!(key) {
			self.error('removeKey!: invalid key')
		}
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		self.includesKey(key).if {
			self.uncheckedRemoveKey!(key)
		} {
			aFunction()
		}
	}

	size { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(a.length));
		>
	}

	uncheckedAt { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return a.getItem(b);
		>
	}

	uncheckedPut! { :self :key :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		const c = sl.primitiveValue(_value);
		a.setItem(b, c);
		>
		value
	}

	uncheckedRemoveKey! { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		const r = a.getItem(b);
		a.removeItem(b);
		return sl.slString(r);
		>
	}

}
