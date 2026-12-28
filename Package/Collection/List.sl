List! : [Object, New, Copy, Store, Equal, Compare, Json, Do, At, Indices, Put, Collection, Add, Remove, Sequence, Ordered] {

	[List, identity] { :self |
		self
	}

	addFirst { :self :anObject |
		[anObject] ++ self
	}

	addFirst! { :self :anObject |
		<primitive:
		const p1 = _self;
		const p2 = _anObject;
		p1.unshift(p2);
		>
		anObject
	}

	addLast { :self :anObject |
		self ++ [anObject]
	}

	addLast! { :self :anObject |
		<primitive:
		const p1 = _self;
		const p2 = _anObject;
		p1.push(p2);
		>
		anObject
	}

	addListFirst! { :self :aList |
		<primitive:
		const p1 = _self;
		const p2 = _aList;
		p1.unshift(...p2);
		>
		aList
	}

	addListLast! { :self :aList |
		<primitive:
		const p1 = _self;
		const p2 = _aList;
		p1.push(...p2);
		>
		aList
	}

	atAllPut! { :self :anObject |
		<primitive:
		const p1 = _self;
		const p2 = _anObject;
		p1.fill(p2);
		>
		anObject
	}

	atIfAbsent { :self :index :ifAbsent/0 |
		<primitive:
		const p1 = _self;
		const p2 = _index;
		const zeroIndex = sl.arrayCheckIndex(p1, p2);
		if(zeroIndex != -1.0) {
			return p1[zeroIndex];
		}
		>
		ifAbsent()
	}

	betaContraction { :self :base |
		let [d, p] = self;
		let e = (p - d.indicesOf(1L)).reverse;
		(base ^ e).sum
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
		<primitive:	/* (List, Function) -> List */
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = (item, _unusedIndex, _unusedArray) => p2(item);
		return p1.map(f);
		>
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
		const p1 = _self;
		const p2 = _aFunction_1;
		const p3 = _whenFound_1;
		const p4 = _whenNone_0;
		const r = p1.find(p2);
		return (r !== undefined) ? p3(r) : p4();
		>
	}

	do { :self :aFunction/1 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = (item, _unusedIndex, _unusedArray) => p2(item);
		p1.forEach(f);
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
		<primitive:	/* (List, Function) -> Integer */
		const p1 = _self;
		const p2 = _aFunction_1;
		const r = p1.findIndex(p2);
		return BigInt(r + 1.0);
		>
	}

	findFirstElement { :self :aFunction/1 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_1;
		const r = p1.find(p2);
		return (r === undefined) ? null : r;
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
		const p1 = _self;
		const p2 = _index;
		const p3 = _anObject;
		const zeroIndex = sl.arrayCheckIndex(p1, p2);
		if(zeroIndex != -1.0) {
			p1[zeroIndex] = p3;
			return p3;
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
		const p1 = _self;
		p1.splice(0.0);
		>
		nil
	}

	removeAt { :self :index |
		let answer = self.copy;
		answer.removeAt!(index);
		answer
	}

	removeAt! { :self :index |
		<primitive:
		const p1 = _self;
		const p2 = _index;
		const zeroIndex = sl.arrayCheckIndex(p1, p2);
		if(zeroIndex != -1.0) {
			const r = p1.splice(zeroIndex, 1.0);
			return r[0.0];
		}
		>
		self.error('removeAt!: invalid index', [index, self.size])
	}

	removeAtAll! { :self :indices |
		let uniqueIndices = indices.unique(==);
		let indexCount = uniqueIndices.size;
		let removed = self.atAll(uniqueIndices);
		1.toDo(indexCount) { :i |
			let index = uniqueIndices[i] - (i - 1);
			self.removeAt!(index)
		};
		removed
	}

	removeFirst! { :self |
		<primitive:
		const p1 = _self;
		return p1.shift();
		>
	}

	removeFirst! { :self :count |
		<primitive:	/* (List, Integer) -> List */
		const p1 = _self;
		const p2 = Number(_count);
		return p1.splice(0.0, p2);
		>
	}

	removeLast! { :self |
		<primitive:
		const p1 = _self;
		return p1.pop();
		>
	}

	removeLast! { :self :count |
		<primitive:	/* (List, Integer) -> List */
		const p1 = _self;
		const p2 = Number(_count);
		return p1.splice(p1.length - p2, p2);
		>
	}

	rescaleFunction { :a :b |
		let [min, max] = a;
		let [yMin, yMax] = b;
		{ :x |
			((x - min) / (max - min)) * (yMax - yMin) + yMin
		}
	}

	reverse! { :self |
		<primitive:
		const p1 = _self;
		p1.reverse();
		>
		self
	}

	scalingMatrix { :self |
		self.diagonalMatrix
	}

	select { :self :aFunction/1 |
		<primitive:	/* (List, Function) -> List */
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = function(item, _unusedIndex, _unusedArray) {
			return p2(item);
		};
		return p1.filter(f);
		>
	}

	shallowCopy { :self |
		<primitive:	/* (List) -> List */
		const p1 = _self;
		return Array.from(p1);
		>
	}

	size { :self |
		<primitive:	/* (List) -> Integer */
		const p1 = _self;
		return BigInt(p1.length);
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
		const p1 = _self;
		const p2 = _sortFunction_2;
		const p3 = _keyFunction_1;
		const f = (x, y) => p2(p3(x), p3(y)) ? -1.0 : 1.0;
		p1.sort(f);
		>
		self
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

	unenclose { :self |
		(self.size = 1L).if {
			self.at(1L)
		} {
			self.error('unenclose: not one element list')
		}
	}

	valueSort! { :self |
		self.sortOn!(value/1)
	}

	windowedReduce { :self :windowSize :aFunction/2 |
		self.partition(windowSize.abs, 1L).collect { :each |
			windowSize.isNegative.ifTrue {
				each.reverse!
			};
			each.foldRight(aFunction/2)
		}
	}

	xorShift32 { :self |
		let [a, b, c] = self;
		{ :n |
			n := n.bitXor(n.bitShiftLeft(a));
			n := n.bitXor(n.bitShiftRightUnsigned(b));
			n := n.bitXor(n.bitShiftLeft(c));
			n
		}
	}

}

+Integer {

	[List, constantList] { :self :anObject |
		<primitive:	/* (Integer, @Object) -> List */
		const p1 = Number(_self);
		const p2 = _anObject;
		return Array(p1).fill(p2);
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
		<primitive:	/* () -> List */
		return [];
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

	nest { :self :k |
		(self.depth < k).if {
			[self].nest(k)
		} {
			self
		}
	}

	nest { :self |
		self.isList.if {
			self
		} {
			[self]
		}
	}

}
