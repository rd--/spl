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
		const f = function(x) {
			return b(_Error(x));
		};
		return _Promise(a.catch(f));
		>
	}

	then { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		const f = function(x) {
			/* const y = sl.slInferType(x, 'Promise>>then'); */
			return b(x);
		};
		return _Promise(a.then(f));
		>
	}

	thenElse { :self :onResolve/1 :onReject/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_onResolve_1);
		const c = sl.primitiveValue(_onReject_1);
		const f = function(x) {
			/* const y = sl.slInferType(x, 'Promise>>thenElse'); */
			return b(x);
		};
		const g = function(x) {
			return c(_Error(x));
		};
		return _Promise(a.then(f, g));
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
		const f = function(x) {
			/* const y = sl.slInferType(x, 'Promise>>allFulfilled'); */
			return x;
		};
		return _Promise(Promise.all(a).then(f));
		>
	}

	allSettled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const f = function(x) {
			/* const y = sl.slInferType(x, 'Promise>>allSettled'); */
			return x;
		};
		return _Promise(Promise.allSettled(a).then(f));
		>
	}

	anyFulfilled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const f = function(x) {
			/* const y = sl.slInferType(x, 'Promise>>anyFulfilled'); */
			return x;
		};
		return _Promise(Promise.any(a).then(f));
		>
	}

	anySettled { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const f = function(x) {
			/* const y = sl.slInferType(x, 'Promise>>anySettled'); */
			return x;
		};
		return _Promise(Promise.race(a).then(f));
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
