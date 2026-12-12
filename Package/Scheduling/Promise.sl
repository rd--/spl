Promise! : [Object] {

	finally { :self :aFunction/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_0);
		return _Promise(a.finally(b));
		>
	}

	onRejection { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		return _Promise(a.catch(b));
		>
	}

	then { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		return _Promise(a.then(b));
		>
	}

	thenElse { :self :onResolve/1 :onReject/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_onResolve_1);
		const c = sl.primitiveValue(_onReject_1);
		return _Promise(a.then(b, c));
		>
	}

}

+Function {

	Promise { :self/2 |
		<primitive:
		const a = sl.primitiveValue(_self_2);
		return _Promise(new Promise(a));
		>
	}

}

+List {

	allFulfilled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Promise(Promise.all(a));
		>
	}

	allSettled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Promise(Promise.allSettled(a));
		>
	}

	anyFulfilled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Promise(Promise.any(a));
		>
	}

	anySettled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Promise(Promise.race(a));
		>
	}

}

+Error {

	rejectedPromise { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Promise(Promise.reject(a));
		>
	}

}

+@Object {

	resolvedPromise { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Promise(Promise.resolve(a));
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
