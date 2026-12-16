Promise! : [Object] {

	finally { :self :aFunction/0 |
		<primitive:	/* (Promise, Function) -> Promise */
		const p1 = _self;
		const p2 = _aFunction_0;
		return p1.finally(p2);
		>
	}

	onRejection { :self :aFunction/1 |
		<primitive:	/* (Promise, Function) -> Promise */
		const p1 = _self;
		const p2 = _aFunction_1;
		return p1.catch(p2);
		>
	}

	then { :self :aFunction/1 |
		<primitive:	/* (Promise, Function) -> Promise */
		const p1 = _self;
		const p2 = _aFunction_1;
		return p1.then(p2);
		>
	}

	thenElse { :self :onResolve/1 :onReject/1 |
		<primitive:	/* (Promise, Function, Function) -> Promise */
		const p1 = _self;
		const p2 = _onResolve_1;
		const p3 = _onReject_1;
		return p1.then(p2, p3);
		>
	}

}

+Function {

	Promise { :self/2 |
		<primitive:	/* (Function) -> Promise */
		const p1 = _self_2;
		return new Promise(p1);
		>
	}

}

+List {

	allFulfilled { :self |
		<primitive:	/* (Promise[]) -> Promise */
		const p1 = _self;
		return Promise.all(p1);
		>
	}

	allSettled { :self |
		<primitive:	/* (Promise[]) -> Promise */
		const p1 = _self;
		return Promise.allSettled(p1);
		>
	}

	anyFulfilled { :self |
		<primitive:	/* (Promise[]) -> Promise */
		const p1 = _self;
		return Promise.any(p1);
		>
	}

	anySettled { :self |	/* (Promise[]) -> Promise */
		<primitive:
		const p1 = _self;
		return Promise.race(p1);
		>
	}

}

+Error {

	rejectedPromise { :self |
		<primitive:	/* (Error) -> Promise */
		const p1 = _self;
		return Promise.reject(p1);
		>
	}

}

+@Object {

	resolvedPromise { :self |
		<primitive:	/* (@Object) -> Promise */
		const p1 = _self;
		return Promise.resolve(p1);
		>
	}

}

+Promise {

	drawing { :self |
		self.thenElse { :result |
			result.drawing
		} { :err |
			self.error('Promise>>drawing', [err])
		}
	}

	show { :self |
		self.thenElse { :result |
			result.show
		} { :err |
			self.error('Promise>>show', [err])
		}
	}

	writePng { :self :fileName |
		self.thenElse { :result |
			result.writePng(fileName)
		} { :err |
			self.error('Promise>>writePng', [err])
		}
	}

	writeSvg { :self :fileName |
		self.thenElse { :result |
			result.writeSvg(fileName)
		} { :err |
			self.error('Promise>>writeSvg', [err])
		}
	}

}
