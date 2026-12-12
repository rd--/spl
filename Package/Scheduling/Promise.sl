Promise! : [Object] {

	finally { :self :aFunction/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_0);
		return sl.slPromise(a.finally(b));
		>
	}

	onRejection { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		return sl.slPromise(a.catch(b));
		>
	}

	then { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		return sl.slPromise(a.then(b));
		>
	}

	thenElse { :self :onResolve/1 :onReject/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_onResolve_1);
		const c = sl.primitiveValue(_onReject_1);
		return sl.slPromise(a.then(b, c));
		>
	}

}

+Function {

	Promise { :self/2 |
		<primitive:
		const a = sl.primitiveValue(_self_2);
		return sl.slPromise(new Promise(a));
		>
	}

}

+List {

	allFulfilled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(Promise.all(a));
		>
	}

	allSettled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(Promise.allSettled(a));
		>
	}

	anyFulfilled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(Promise.any(a));
		>
	}

	anySettled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(Promise.race(a));
		>
	}

}

+Error {

	rejectedPromise { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(Promise.reject(a));
		>
	}

}

+@Object {

	resolvedPromise { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(Promise.resolve(a));
		>
	}

}

+Promise {

	drawing { :self |
		self.then { :result |
			result.drawing
		}
	}

	show { :self |
		self.thenElse { :result |
			result.show
		} { :err |
			self.error('show', [err])
		}
	}

	writePng { :self :fileName |
		self.thenElse { :result |
			result.writePng(fileName)
		} { :err |
			self.error('writePng', [err])
		}
	}

	writeSvg { :self :fileName |
		self.thenElse { :result |
			result.writeSvg(fileName)
		} { :err |
			self.error('writeSvg', [err])
		}
	}

}
