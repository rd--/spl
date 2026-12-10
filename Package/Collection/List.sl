List! : [Object, New, Copy, Store, Equal, Compare, Json, Do, At, Indices, Put, Collection, Add, Remove, Sequence, Ordered] {

	[List, identity] { :self |
		self
	}

	addFirst { :self :anObject |
		[anObject] ++ self
	}

	addFirst! { :self :anObject |
		<primitive:
		_self.unshift(_anObject);
		>
		anObject
	}

	addLast { :self :anObject |
		self ++ [anObject]
	}

	addLast! { :self :anObject |
		<primitive:
		_self.push(_anObject);
		>
		anObject
	}

	addListFirst! { :self :aList |
		<primitive:
		_self.unshift(..._aList);
		return _aList;
		>
	}

	addListLast! { :self :aList |
		<primitive:
		_self.push(..._aList);
		return _aList;
		>
	}

	atAllPut! { :self :anObject |
		<primitive:
		_self.fill(_anObject);
		return _anObject;
		>
	}

	atIfAbsent { :self :index :ifAbsent/0 |
		<primitive:
		const zeroIndex = sl.arrayCheckIndex(_self, _index);
		if(zeroIndex != -1.0) {
			return _self[zeroIndex];
		}
		>
		ifAbsent()
	}

	centerList { :self :anInteger :anObject |
		let n = self.size;
		let m = anInteger;
		let x = anObject;
		(n > m).if {
			self.error('centerList', [m, x])
		} {
			let suffixSize = (m - n / 2).ceiling.max(0);
			let prefixSize = (m - n - suffixSize).max(0);
			List(prefixSize, x) ++ self ++ List(suffixSize, x)
		}
	}

	collect { :self :aFunction/1 |
		<primitive:
		if(_aFunction_1 instanceof Function) {
			return _self.map(
				function(element, _unusedIndex, _unusedArray) {
					return _aFunction_1(element);
				}
			);
		}
		>
		self.error('collect: not a function', [aFunction/1])
	}

	concisePrintString { :self |
		self.storeStringUsing(concisePrintString/1)
	}

	copyList { :self |
		self.copy
	}

	cycle { :self :n |
		let count = self.size * n;
		1.toCollect(count) { :i |
			self.atWrap(i)
		}
	}

	cycle { :self |
		let i = 0;
		FunctionStream {
			i := i + 1;
			self.atWrap(i)
		} {
			i := 0
		}
	}

	deinterleave { :self :n |
		/*
		let k = self.size;
		let numberOfChannels = n;
		let numberOfFrames = k // numberOfChannels;
		let channelsArray = {
			List(numberOfFrames, nil)
		} ! numberOfChannels;
		0.toDo(numberOfFrames - 1) { :i |
			1.toDo(numberOfChannels) { :j |
				channelsArray[j][i + 1] := self[(i * numberOfChannels) + j]
			}
		};
		channelsArray
		*/
		self.partition(n, n).transpose
	}

	detectIfFoundIfNone { :self :aFunction/1 :whenFound/1 :whenNone/0 |
		<primitive:
		const item = _self.find(
			function(element) {
				return _aFunction_1(element);
			}
		);
		return (item !== undefined) ? _whenFound_1(item) : _whenNone_0();
		>
	}

	do { :self :aFunction/1 |
		<primitive:
		_self.forEach(
			function(item, _unusedIndex, _unusedArray) {
				return _aFunction_1(item)
			}
		);
		>
		nil
	}

	[encodeJson, listToJson] { :self |
		self.deepAllSatisfy(isJson/1).if {
			self.uncheckedEncodeJson
		} {
			self.error('encodeJson: invalid items')
		}
	}

	findFirst { :self :aFunction/1 |
		<primitive:
		const index = _self.findIndex(
			function(element) {
				return _aFunction_1(element);
			}
		);
		return sl.jsFloatToInteger(
			index
		) + 1n;
		>
	}

	findFirstElement { :self :aFunction/1 |
		<primitive:
		const item = _self.find(
			function(element) {
				return _aFunction_1(element);
			}
		);
		return (item === undefined) ? null : item;
		>
	}

	gather { :self :aFunction/2 |
		let answer = [];
		self.do { :x |
			let i = answer.detectIndex { :y |
				aFunction(x, y.anyOne)
			};
			i.ifNil {
				answer.add!([x])
			} {
				answer[i].add!(x)
			}
		};
		answer
	}

	gatherBy { :self :aFunction/1 |
		let a = [];
		self.do { :x |
			let k = aFunction(x);
			let i = a.detectIndex { :y |
				k = y.key
			};
			i.ifNil {
				a.add!(k -> [x])
			} {
				a[i].value.add!(x)
			}
		};
		a.collect(value/1)
	}

	insertAt! { :self :anObject :index |
		(
			index.isInteger & {
				index.isBetween(1L, self.size + 1L)
			}
		).if {
			uncheckedInsertAt!(self, anObject, index)
		} {
			self.error('insertAt!', [anObject, index])
		}
	}

	interleave { :self |
		self.transposeIrregular.flatten
	}

	isJson { :self |
		self.allSatisfy(isJson/1)
	}

	isListOf { :self :elementType |
		self.elementType = elementType
	}

	isLiteral { :self |
		self.allSatisfy(isLiteral/1)
	}

	join { :self :level |
		(level <= 1).if {
			self.catenate
		} {
			1.toAsCollect(self.first.size, self.first) { :index |
				self.collect { :row |
					row[index]
				}.join(level - 1)
			}
		}
	}

	keySort! { :self |
		self.sortOn!(key/1)
	}

	normalArray { :self |
		self.isArray.if {
			self
		} {
			self.error('normalArray: not array')
		}
	}

	printString { :self |
		self.storeStringUsing(printString/1)
	}

	put! { :self :index :anObject |
		<primitive:
		const zeroIndex = sl.arrayCheckIndex(_self, _index);
		if(zeroIndex != -1.0) {
			_self[zeroIndex] = _anObject;
			return _anObject;
		}
		>
		self.errorInvalidIndex('put!: invalid index', [index, anObject])
	}

	recordPositions { :self :aFunction/2 |
		self.recordValuesAndPositions(aFunction/2).second
	}

	recordPositions { :self |
		self.recordPositions(isGreater/2)
	}

	recordValues { :self :aFunction/2 |
		self.recordValuesAndPositions(aFunction/2).first
	}

	recordValues { :self |
		self.recordValues(isGreater/2)
	}

	recordValuesAndPositions { :self :aFunction/2 |
		let k = self.size;
		let m = self.first;
		let r = [m];
		let p = [1L];
		2L.toDo(k) { :i |
			let n = self[i];
			aFunction(n, m).ifTrue {
				m := n;
				r.add!(m);
				p.add!(i)
			}
		};
		[r, p]
	}

	reflectionMatrix { :self |
		self := self / self.norm;
		self.size.caseOf(
			[
				2 -> {
					let [a, b] = self;
					[
						[a.square - b.square, 2 * a * b],
						[2 * a * b, b.square - a.square]
					]
				},
				3 -> {
					let [a, b, c] = self;
					[
						[1 - (2 * a.square), -2 * a * b, -2 * a * c],
						[-2 * a * b, 1 - (2 * b.square), -2 * b * c],
						[-2 * a * c, -2 * b * c, 1 - (2 * c.square)]
					]
				}
			]
		) {
			'List>>reflectionMatrix: not two or three list'.error
		}
	}

	rejectIndices { :self :indices |
		let answer = [];
		1.toDo(self.size) { :i |
			indices.includes(i).ifFalse {
				answer.add!(self[i])
			}
		};
		answer
	}

	removeAll! { :self |
		<primitive:
		_self.splice(0);
		>
		nil
	}

	removeAt { :self :index |
		let answer = self.copy;
		answer.removeAt!(index);
		answer
	}

	removeAt! { :self :index |
		let removed = self[index];
		self.uncheckedRemoveAt(index);
		removed
	}

	removeAtAll! { :self :indices |
		let uniqueIndices = indices.unique(==);
		let indexCount = uniqueIndices.size;
		let removed = self.atAll(uniqueIndices);
		1.toDo(indexCount) { :i |
			let index = uniqueIndices[i] - (i - 1);
			self.uncheckedRemoveAt(index)
		};
		removed
	}

	removeFirst! { :self |
		<primitive:
		return _self.shift();
		>
	}

	removeFirst! { :self :count |
		<primitive:
		return _self.splice(
			0.0,
			sl.jsIntegerToFloat(
				_count
			)
		);
		>
	}

	removeLast! { :self |
		<primitive:
		return _self.pop();
		>
	}

	removeLast! { :self :count |
		<primitive:
		const k = sl.jsIntegerToFloat(
			_count
		);
		return _self.splice(
			_self.length - k,
			k
		);
		>
	}

	reverse! { :self |
		<primitive:
		return _self.reverse();
		>
	}

	scalingMatrix { :self |
		self.diagonalMatrix
	}

	select { :self :aFunction/1 |
		<primitive:
		if(_aFunction_1 instanceof Function) {
			return _self.filter(
				function(element, _unusedIndex, _unusedArray) {
					return _aFunction_1(element);
				}
			);
		}
		>
		self.error('select: not a function')
	}

	shallowCopy { :self |
		<primitive:
		return Array.from(_self);
		>
	}

	size { :self |
		<primitive:
		return sl.jsFloatToInteger(
			_self.length
		);
		>
	}

	[sort, sortBy] { :self :sortFunction/2 |
		self.uncheckedSortComparing(
			sortFunctionToTypeCheckedCompareFunction(sortFunction/2)
		)
	}

	[sort!, sortBy!] { :self :sortFunction/2 |
		self.uncheckedSortComparing!(
			sortFunctionToTypeCheckedCompareFunction(sortFunction/2)
		)
	}

	[sort!, sortByOn!] { :self :sortFunction/2 :keyFunction/1 |
		<primitive:
		return _self.sort(
			(p, q) => _sortFunction_2(
				_keyFunction_1(p),
				_keyFunction_1(q)
			) ? -1.0 : 1.0
		);
		>
	}

	sortComparing { :self :compareFunction/2 |
		self.uncheckedSortComparing(
			typeCheckedCompareFunction(compareFunction/2)
		)
	}

	sortComparing! { :self :compareFunction/2 |
		self.uncheckedSortComparing!(
			typeCheckedCompareFunction(compareFunction/2)
		)
	}

	species { :unused |
		nilList/1
	}

	storeString { :self |
		self.storeStringUsing(storeString/1)
	}

	storeStringUsing { :self :toString/1 |
		'[%]'.format(
			[
				self.collect(toString/1).commaSeparated
			]
		)
	}

	uncheckedAt { :self :index |
		<primitive:
		if (sl.isJsInteger(_index)) {
			return _self[
				sl.jsIntegerToFloat(
					_index
				) - 1.0
			];
		};
		>
		nil
	}

	uncheckedAtIfAbsent { :self :index :ifAbsent/0 |
		<primitive:
		if (sl.isJsInteger(_index)) {
			let answer = _self[
				sl.jsIntegerToFloat(
					index
				) - 1.0
			];
			if (answer !== undefined) {
				return answer;
			}
		}
		>
		ifAbsent()
	}

	uncheckedAtIfPresentIfAbsent { :self :index :ifPresent/1 :ifAbsent/0 |
		<primitive:
		if (sl.isJsInteger(_index)) {
			let answer = _self[
				sl.jsIntegerToFloat(
					_index
				) - 1.0
			];
			if (answer !== undefined) {
				return _ifPresent_1(answer);
			}
		}
		>
		ifAbsent()
	}

	uncheckedDo { :self :aFunction/1 |
		<primitive:
		_self.forEach(
			function(item, _unusedIndex, _unusedArray) {
				return _aFunction_1(item)
			}
		);
		>
		nil
	}

	uncheckedInsertAt! { :self :anObject :index |
		<primitive:
		_self.splice(
			sl.jsIntegerToFloat(
				_index
			) - 1.0
			, 0.0
			, _anObject
		);
		>
		anObject
	}

	uncheckedPut! { :self :index :value |
		<primitive:
		_self[
			sl.jsIntegerToFloat(
				_index
			) - 1.0
		] = _value;
		>
		value
	}

	uncheckedRemoveAt { :self :index |
		<primitive:
		return _self.splice(sl.jsIntegerToFloat(_index) - 1.0, 1.0)[0.0];
		>
	}

	uncheckedSortComparing { :self :compareFunction/2 |
		<primitive:
		return _self.toSorted(
			(p, q) => Number(_compareFunction_2(p, q))
		);
		>
	}

	uncheckedSortComparing! { :self :compareFunction/2 |
		<primitive:
		return _self.sort(
			(p, q) => Number(_compareFunction_2(p, q))
		);
		>
	}

	unenclose { :self |
		(self.size = 1).if {
			self.at(1)
		} {
			self.error('unenclose: not one element list')
		}
	}

	valueSort! { :self |
		self.sortOn!(value/1)
	}

	windowedReduce { :self :windowSize :aFunction/2 |
		self.partition(windowSize.abs, 1).collect { :each |
			windowSize.isNegative.ifTrue {
				each.reverse!
			};
			each.foldRight(aFunction/2)
		}
	}

}

+[Integer, @SmallInteger] {

	[List, constantList] { :size :anObject |
		<primitive:
		return Array(
			sl.jsIntegerToFloat(_size)
		).fill(
			_anObject
		);
		>
	}

	alternatingHarmonicSeries { :n |
		1.to(n).collect { :n |
			Fraction(-1 ^ (n + 1), n)
		}
	}

	arithmeticProgression { :self :start :step |
		1.toCollect(self) { :each |
			(step * (each - 1)) + start
		}
	}

	arithmeticoGeometricSequence { :n :a :d :b :r |
		let i = arithmeticProgression(n, a, d);
		let j = geometricProgression(n, b, r);
		i * j
	}

	geometricProgression { :self :start :grow |
		let answer = [];
		let next = start;
		self.timesRepeat {
			answer.add!(next);
			next := next * grow
		};
		answer
	}

	harmonicProgression { :self :start :step |
		1 / self.arithmeticProgression(start, step)
	}

	harmonicSeries { :self |
		Fraction(1, 1.to(self))
	}

	nilList { :size |
		List(size, nil)
	}

}

+@Number {

	linSpace { :x1 :x2 :n |
		let m = n - 1L;
		let step = (x2 - x1) / m;
		{ :x |
			x + step
		}.nestList(x1, m)
	}

	logSpace { :a :b :n |
		10.0 ^ a.linSpace(b, n)
	}

}

+Void {

	[List, emptyList] {
		<primitive:
		return sl.list([]);
		>
	}

}

+@Collection {

	[List, collectionToList] { :self |
		let answer = List(self.size, nil);
		let index = 1;
		self.do { :each |
			answer[index] := each;
			index := index + 1
		};
		answer
	}

}

+@Sequence {

	[List, sequenceToList] { :self |
		let answer = List(self.size, nil);
		self.indicesDo { :index |
			answer[index] := self[index]
		};
		answer
	}

}

+@Object {

	enclose { :self |
		[self]
	}

	nest { :self |
		self.isList.if {
			self
		} {
			[self]
		}
	}

}
