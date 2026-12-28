/* Requires: Float Integer */

@Sequence {

	+++ { :self :aList |
		self ++.each aList
	}

	adaptToCollectionAndApply { :self :anObject :aFunction/2 |
		anObject.isSequence.if {
			anObject.withCollect(self, aFunction/2)
		} {
			self.error('@Sequence: only sequenceable collections may be processed elementwise')
		}
	}

	adjacentPairs { :self |
		self.adjacentPairsCollect { :i :j |
			self.newFrom([i, j])
		}
	}

	adjacentPairsAllSatisfy { :self :aFunction/2 |
		1L.to(self.size - 1L).allSatisfy { :i |
			aFunction(self[i], self[i + 1L])
		}
	}

	adjacentPairsCollect { :self :aFunction/2 |
		let answer = self.new(self.size - 1);
		let index = 1;
		self.adjacentPairsDo { :p :q |
			answer[index] := aFunction(p, q);
			index := index + 1
		};
		answer
	}

	adjacentPairsDo { :self :aFunction/2 |
		1.toDo(self.size - 1) { :i |
			aFunction(self[i], self[i + 1])
		}
	}

	adjacentTriplesDo { :self :aFunction/3 |
		1.toDo(self.size - 2) { :i |
			aFunction(self[i], self[i + 1], self[i + 2])
		}
	}

	after { :self :target |
		self.afterIfAbsent(target) {
			self.errorNotFound(target)
		}
	}

	afterIfAbsent { :self :target :exceptionFunction/0 |
		let index = self.indexOf(target);
		(
			index = 0 | {
				index = self.size
			}
		).if {
			exceptionFunction()
		} {
			self[index + 1]
		}
	}

	allButFirstAndLast { :self |
		self.allButFirstAndLast(1)
	}

	allButFirstAndLast { :self :n |
		self.copyFromTo(1 + n, self.size - n)
	}

	allButFirstDo { :self :aFunction/1 |
		(1 + 1).toDo(self.size) { :index |
			aFunction(self[index])
		}
	}

	allButLastDo { :self :aFunction/1 |
		1.toDo(self.size - 1) { :index |
			aFunction(self[index])
		}
	}

	allNearestSmallerValues { :self |
		let m = self.size;
		let n = m + 1;
		let a = List(n, -Infinity);
		let p = List(n, nil);
		let r = List(n, nil);
		2.toDo(n) { :i |
			let j = i - 1;
			a[i] := self[j];
			{
				a[j] >= a[i]
			}.whileTrue {
				j := p[j]
			};
			p[i] := j;
			r[i] := a[j]
		};
		p.removeFirst!;
		r.removeFirst!;
		[
			p.collect { :x | (x = 1).if { nil } { x - 1 } },
			r.collect { :x | (x = -Infinity).if { nil } { x } }
		]
	}

	alternatingSum { :self |
		let sign = -1;
		self.sum { :x |
			sign := sign * -1;
			x * sign
		}
	}

	asDigitsAtInDo { :self :anInteger :aCollection :aFunction/1 |
		self.do { :each |
			aCollection[anInteger] := each;
			(anInteger = aCollection.size).if {
				aFunction(aCollection)
			} {
				self.asDigitsAtInDo(anInteger + 1, aCollection, aFunction/1)
			}
		}
	}

	asDigitsToPowerDo { :self :anInteger :aFunction/1 |
		let aCollection = List(anInteger, nil);
		self.asDigitsAtInDo(1, aCollection, aFunction/1)
	}

	assertShape { :self :shape |
		self.assert {
			self.shape = shape
		}
	}

	[atAll, selectIndices] { :self :indexList |
		self.atAllUsing(indexList, at/2)
	}

	atAllFold { :self :indexList |
		self.atAllUsing(indexList, atFold/2)
	}

	atAllPath { :self :indicesMatrix |
		let k = indicesMatrix.size;
		(k = 0).if {
			self.error('atAllPath: no indices')
		} {
			let a = self.atAll(indicesMatrix[1]);
			(k = 1).if {
				a
			} {
				a.collect { :each |
					each.atAllPath(indicesMatrix.allButFirst)
				}
			}
		}
	}

	atAllPin { :self :indexList |
		self.atAllUsing(indexList, atPin/2)
	}

	atAllPut! { :self :anObject |
		let size = self.size;
		(size > 50).if {
			self.fromToPut!(1, self.size, anObject)
		} {
			self.indicesDo { :index |
				self[index] := anObject
			}
		};
		anObject
	}

	atAllSymmetrical { :self :indexList |
		self.atAllUsing(indexList, atSymmetrical/2)
	}

	atAllUsing { :self :indexList :aFunction/2 |
		indexList.atVectorOrElementwise { :indexList |
			indexList.collectInto!(
				{ :i |
					aFunction(self, i)
				},
				self.newOfSize(indexList.size)
			)
		}
	}

	atAllValid { :self :indexList |
		self.atOrMissingAll(indexList).deleteMissing
	}

	atAllWrap { :self :indexList |
		self.atAllUsing(indexList, atWrap/2)
	}

	atFold { :self :index |
		self[self.foldedIndex(index)]
	}

	atLastPut! { :self :indexFromEnd :anObject |
		self[self.size + 1 - indexFromEnd] := anObject
	}

	atMod { :self :index :n |
		self[index - 1 % n + 1]
	}

	atMod { :self :index |
		let n = self.size;
		self[index - 1 % n + 1]
	}

	atOrMissingAll { :self :indexList |
		self.atAllUsing(indexList, atOrMissing/2)
	}

	atOrNilAll { :self :indexList |
		self.atAllUsing(indexList, atOrNil/2)
	}

	atPin { :self :index |
		self[self.pinnedIndex(index)]
	}

	atSymmetrical { :self :index |
		index.isIntegerValuedNumber.ifFalse {
			self.error('atSymmetrical: invalid index')
		};
		(index > 0).if {
			self.at(index)
		} {
			self.at(self.size + index + 1)
		}
	}

	atUsing { :self :operand :aFunction/1 |
		operand.isCollection.if {
			let answer = self.newOfSize(operand.size);
			operand.indicesDo { :each |
				answer[each] := aFunction(operand.at(each))
			};
			answer
		} {
			aFunction(self, operand)
		}
	}

	atWrap { :self :index |
		let k = index.wrapExclusive(1L, self.size + 1L);
		self.at(k)
	}

	before { :self :target |
		self.beforeIfAbsent(target) {
			self.errorNotFound(target)
		}
	}

	beforeIfAbsent { :self :target :exceptionFunction/0 |
		let index = self.indexOf(target);
		(index < 2).if {
			exceptionFunction()
		} {
			self[index - 1]
		}
	}

	beginsWith { :self :aList |
		aList.isSequence.if {
			withReturn { :return/1 |
				(self.size < aList.size).ifTrue {
					false.return
				};
				aList.indicesDo { :index |
					(aList[index] = self[index]).ifFalse {
						false.return
					}
				};
				true
			}
		} {
			self.error('@Sequence>>beginsWith: not a sequence')
		}
	}

	beginsWithAny { :self :aCollection |
		aCollection.anySatisfy { :prefix |
			self.beginsWith(prefix)
		}
	}

	binaryContraction { :n |
		n.fromDigits(2L)
	}

	binaryDetectIndex { :self :aFunction/1 |
		self.size.binaryDetectIndex { :i |
			aFunction(self[i])
		}
	}

	binarySearch { :self :item |
		let n = self.size;
		let i = n.binaryDetectIndex { :each |
			self[each] >= item
		};
		((i <= n) & { self[i] = item }).if {
			i
		} {
			0
		}
	}

	binarySearchLeftmost { :self :item |
		let n = self.size;
		let l = 0;
		let r = n;
		{ l < r }.whileTrue {
			let m = floor((l + r) / 2);
			(self[m + 1] < item).if {
				l := m + 1
			} {
				r := m
			}
		};
		(l < n & { self[l + 1] = item }).if {
			l + 1
		} {
			l
		}
	}

	binarySearchRightmost { :self :item |
		let n = self.size;
		let l = 0;
		let r = n;
		{ l < r }.whileTrue {
			let m = floor((l + r) / 2);
			(self[m + 1] > item).if {
				r := m
			} {
				l := m + 1
			}
		};
		(r = 0).if {
			1
		} {
			(r = n).if {
				n + 1
			} {
				(self[r] = item).if {
					r
				} {
					r + 1
				}
			}
		}
	}

	bisect { :self :anObject |
		self.binarySearchRightmost(anObject)
	}

	cartesianIndex { :shape IntegerVector :i Integer |
		(i - 1L).mixedRadixEncode(shape) + 1L
	}

	[catenate, ++] { :self |
		self.isEmpty.if {
			self
		} {
			self.catenateValuesSeparatedBy([], self.anyOne.species)
		}
	}

	catenateStrict { :self |
		(self.elementType = self.typeName).ifFalse {
			self.error('@Sequence>>catenateStrict: invalid element type')
		};
		self.catenate
	}

	catenateValues { :self |
		self.catenateValuesSeparatedBy([], self.species)
	}

	catenateValuesSeparatedBy { :self :aList :new/1 |
		self.ifEmpty {
			self.copy
		} {
			let answerSize = self.injectInto(0) { :sum :each |
				sum + each.size
			} + (self.size - 1 * aList.size);
			let answer = new(answerSize);
			let index = 1;
			let putItems! = { :items |
				items.do { :item |
					answer[index] := item;
					index := index + 1
				}
			};
			self.allButLastDo { :each |
				putItems!(each);
				putItems!(aList)
			};
			putItems!(self.last);
			answer
		}
	}

	chineseRemainder { :r :m |
		let p = m.product;
		let q = m.withCollect(r) { :i :j |
			let a = p // i;
			j * a.modularInverse(i) * a
		}.sum;
		q % p
	}

	collect { :self :aFunction/1 |
		let answer = self.newOfSize(self.size);
		self.indicesDo { :index |
			answer[index] := aFunction(self[index])
		};
		answer
	}

	collect! { :self :aFunction/1 |
		self.indicesDo { :index |
			self[index] := aFunction(self[index])
		};
		self
	}

	compare { :self :operand |
		self.lexicographicCompare(operand)
	}

	[concatenation, ++] { :self :aList |
		self.copyReplaceFromToWith(
			self.size + 1,
			self.size,
			aList
		)
	}

	constantArray { :self :anObject |
		self.isVector.if {
			List(self.product, anObject).reshapeList(self)
		} {
			anObject.adaptToCollectionAndApply(self, constantArray/2)
		}
	}

	convergents { :self |
		self.prefixes.collect(fromContinuedFraction/1)
	}

	copyFromTo { :self :start :stop |
		1L.toAsCollect(stop - start + 1L, self) { :index |
			self[index + start - 1L]
		}
	}

	copyFromToInto { :self :start :stop :aList |
		1L.toDo(stop - start + 1L) { :index |
			aList[index] := self[index + start - 1L]
		}
	}

	copyFromToPin { :self :start :stop |
		1L.toAsCollect(stop - start + 1L, self) { :index |
			self.atPin(index + start - 1L)
		}
	}

	copyFromToWrap { :self :start :stop |
		1L.toAsCollect(stop - start + 1L, self) { :index |
			self.atWrap(index + start - 1L)
		}
	}

	copyReplaceAllWith { :self :old :new |
		let indexList = self.indicesOfSubstring(old);
		indexList.isEmpty.if {
			self.copy
		} {
			let n = new.size;
			(old.size = n).if {
				let answer = self.copy;
				indexList.do { :i |
					answer.replaceFromToWith!(i, i + n - 1L, new)
				};
				answer
			} {
				let answer = [];
				let i = 1L;
				let k = old.size;
				indexList.do { :j |
					answer.add!(self.copyFromTo(i, j - 1L));
					answer.add!(new);
					i := j + k
				};
				answer.add!(self.copyFromTo(i, self.size));
				answer.catenate
			}
		}
	}

	copyReplaceFromToWith { :self :start :stop :aCollection |
		let end = start - 1L + aCollection.size;
		let newSize = self.size + end - stop;
		let answer = self.newOfSize(newSize);
		(start > 1L).ifTrue {
			answer.replaceFromToWithStartingAt!(1L, start - 1L, self, 1L)
		};
		(start <= end).ifTrue {
			answer.replaceFromToWithStartingAt!(start, end, aCollection, 1L)
		};
		(end < newSize).ifTrue {
			answer.replaceFromToWithStartingAt!(end + 1L, newSize, self, stop + 1L)
		};
		answer
	}

	copyReplaceFromToWithObject { :self :start :stop :anObject |
		self.copyReplaceFromToWith(
			start,
			stop,
			List(
				(stop - start + 1L).max(1L),
				anObject
			)
		)
	}

	copyUpThrough { :self :anElement |
		let index = self.indexOf(anElement);
		(index = 0L).if {
			self.copy
		} {
			self.first(index)
		}
	}

	copyUpTo { :self :anElement |
		let index = self.indexOf(anElement);
		(index = 0L).if {
			self.copy
		} {
			self.first(index - 1L)
		}
	}

	copyUpToLast { :self :anElement |
		let index = self.lastIndexOf(anElement);
		(index = 0L).if {
			self.copy
		} {
			self.first(index - 1L)
		}
	}

	copyWithFirst { :self :newElement |
		let answer = self.copy;
		answer.addFirst!(newElement);
		answer
	}

	cumulativeMax { :self |
		self.scan(max/2)
	}

	cumulativeMin { :self |
		self.scan(min/2)
	}

	decimalContraction { :n |
		n.fromDigits(10L)
	}

	deepReplace! { :self :aFunction/1 |
		self.indicesDo { :index |
			let entry = self[index];
			entry.isSequence.if {
				entry.deepReplace!(aFunction/1)
			} {
				self[index] := aFunction(entry)
			}
		}
	}

	deleteAdjacentDuplicates { :self :aFunction/2 |
		self.isEmpty.if {
			[]
		} {
			let answer = [self.first];
			self.adjacentPairsDo { :i :j |
				aFunction(i, j).ifFalse {
					answer.add!(j)
				}
			};
			answer
		}
	}

	deleteAdjacentDuplicates { :self |
		self.deleteAdjacentDuplicates(isEqual/2)
	}

	deriveRange { :self |
		self.isEmpty.if {
			Range(1, 0, 1)
		} {
			(self.size = 1).if {
				Range(self.first, self.first, 1)
			} {
				self.isArithmeticProgression.if {
					Range(self.first, self.last, self.second - self.first)
				} {
					self.error('@Sequence>>deriveRange: not an arithmetic series')
				}
			}
		}
	}

	deriveRangeList { :self |
		self.isEmpty.if {
			[]
		} {
			(self.size = 1).if {
				[Range(self.first, self.first, 1)]
			} {
				let answer = [];
				let start = self.first;
				let step = self.second - self.first;
				(1 + 1).toDo(self.size) { :i |
					(self[i] - self[i - 1] = step).ifFalse {
						answer.add!(Range(start, self[i - 1], step));
						start := self[i];
						(i = self.size).if {
							answer.add!(Range(self.last, self.last, 1));
							start := nil
						} {
							step := self[i + 1] - self[i]
						}
					}
				};
				start.ifNotNil {
					answer.add!(Range(start, self.last, step))
				};
				answer
			}
		}
	}

	detectEquispacedTriple { :self :aFunction/3 |
		withReturn { :return/1 |
			self.size.equispacedTriplesDo { :i :j :k |
				let [p, q, r] = self.atAll([i, j, k]);
				aFunction(p, q, r).ifTrue {
					[p, q, r].return
				}
			};
			nil
		}
	}

	detectIndex { :self :predicate/1 |
		self.detectIndexStartingAtIfFoundIfNone(predicate/1, 1, 1, identity/1, { nil })
	}

	detectIndexIfFound { :self :predicate/1 :ifFound/1 |
		self.detectIndexStartingAtIfFoundIfNone(predicate/1, 1, 1, ifFound/1, { nil })
	}

	detectIndexIfFoundIfNone { :self :predicate/1 :ifFound/1 :ifNone/0 |
		self.detectIndexStartingAtIfFoundIfNone(predicate/1, 1, 1, ifFound/1, ifNone/0)
	}

	detectIndexStartingAt { :self :predicate/1 :startIndex |
		self.detectIndexStartingAtIfFoundIfNone(predicate/1, startIndex, 1, identity/1, { nil })
	}

	detectIndexStartingAtIfFoundIfNone { :self :predicate/1 :startIndex :step :ifFound/1 :ifNone/0 |
		withReturn { :return/1 |
			let endIndex = step.isNegative.if { 1 } { self.size };
			startIndex.toByDo(endIndex, step) { :index |
				predicate(self[index]).ifTrue {
					ifFound(index).return
				}
			};
			ifNone()
		}
	}

	detectIndices { :self :predicate/1 |
		let answer = [];
		1.toDo(self.size) { :i |
			predicate(self.at(i)).ifTrue {
				answer.add!(i)
			}
		};
		answer
	}

	detectLast { :self :aFunction/1 |
		self.detectLastIfFoundIfNone(aFunction/1, identity/1) {
			self.error('detectLast')
		}
	}

	detectLastIfFoundIfNone { :self :aFunction/1 :foundFunction/1 :exceptionFunction/0 |
		self.detectIfFoundIfNoneUsing(aFunction/1, foundFunction/1, exceptionFunction/0, reverseDo/2)
	}

	detectLastIndex { :self :predicate/1 |
		self.detectIndexStartingAtIfFoundIfNone(predicate/1, self.size, -1, identity/1, { nil })
	}

	detectStartingAt { :self :predicate/1 :startIndex |
		self.detectStartingAtIfFoundIfNone(predicate/1, startIndex) { :item |
			item
		} {
			self.error('@Sequence>>detectStartingAt: no such item')
		}
	}

	detectStartingAtIfFoundIfNone { :self :predicate/1 :startIndex :ifFound/1 :ifNone/0 |
		withReturn { :return/1 |
			startIndex.toDo(self.size) { :index |
				let item = self[index];
				predicate(item).ifTrue {
					ifFound(item).return
				}
			};
			ifNone()
		}
	}

	differenceTable { :self |
		1.toCollect(self.size - 1) { :n |
			self.differences(n)
		}
	}

	differences { :self |
		self.partitionCollect(2, 1) { :each |
			each[2] - each[1]
		}
	}

	differences { :self :anInteger |
		let nextDifferences = self.differences;
		(anInteger > 1).if {
			nextDifferences.differences(anInteger - 1)
		} {
			nextDifferences
		}
	}

	differencesBy { :self :aFunction/2 |
		self.adjacentPairsCollect { :i :j |
			aFunction(j, i)
		}
	}

	discreteLaplacian { :y :h |
		let a = y.differences(2);
		let n = a.size;
		let lhs = a[1] + (a[1] - a[2]);
		let rhs = a[n] + (a[n] - a[n - 1]);
		a.addFirst!(lhs);
		a.addLast!(rhs);
		a / (4 * h.square)
	}

	do { :self :aFunction/1 |
		self.indicesDo { :index |
			aFunction(self[index])
		}
	}

	doSeparatedBy { :self :elementFunction/1 :separatorFunction/0 |
		self.indicesDo { :index |
			(index = 1).ifFalse {
				separatorFunction()
			};
			elementFunction(self[index])
		}
	}

	doWithout { :self :aFunction/1 :anItem |
		self.indicesDo { :index |
			(anItem = self[index]).ifFalse {
				aFunction(self[index])
			}
		}
	}

	dotProduct { :self :aList |
		(self *.e aList).sum
	}

	drop { :self :count |
		(count.abs >= self.size).if {
			self.empty
		} {
			(count < 0).if {
				self.dropLast(count.negate)
			} {
				self.dropFirst(count)
			}
		}
	}

	drop { :self |
		self.drop(1L)
	}

	[dropFirst, allButFirst] { :self :count |
		self.copyFromTo(
			count + 1L,
			self.size
		)
	}

	[dropFirst, allButFirst] { :self |
		self.dropFirst(1L)
	}

	[dropLast, allButLast] { :self |
		self.allButLast(1)
	}

	[dropLast, allButLast] { :self :n |
		self.copyFromTo(1, self.size - n)
	}

	[dropLast, allButLast] { :self :count |
		self.copyFromTo(
			1L,
			self.size - count
		)
	}

	[dropLast, allButLast] { :self |
		self.dropLast(1L)
	}

	dropWhile { :self :aFunction/1 |
		self.detectIndexIfFoundIfNone { :each |
			each.aFunction.not
		} { :i |
			self.copyFromTo(i, self.size)
		} {
			self.new
		}
	}

	duplicateEach { :self :repeats |
		repeats.isList.ifFalse {
			self.error('duplicateEach: repeats not list')
		};
		self.replicate(
			recycle(repeats, [self.size])
		)
	}

	duplicateFreePrefix { :self :comparator/2 |
		let seen = Set([], comparator/2);
		self.takeWhile { :x |
			seen.includes(x).if {
				false
			} {
				seen.include!(x);
				true
			}
		}
	}

	empty { :self |
		self.new
	}

	endsWith { :self :aList |
		aList.isSequence.if {
			let sequenceSize = aList.size;
			let offset = self.size - sequenceSize;
			withReturn { :return/1 |
				(offset < 0).ifTrue {
					false.return
				};
				1.toDo(sequenceSize) { :index |
					(aList[index] = self[index + offset]).ifFalse {
						false.return
					}
				};
				true
			}
		} {
			self.error('@Sequence>>endsWith: not a sequence')
		}
	}

	endsWithAny { :self :aCollection |
		aCollection.anySatisfy { :suffix |
			self.endsWith(suffix)
		}
	}

	enumerate { :self |
		self.withIndexCollect { :x :i |
			[i, x]
		}
	}

	equispacedTriples { :self |
		let answer = [];
		self.size.equispacedTriplesDo { :i :j :k |
			answer.add!(self.atAll([i, j, k]))
		};
		answer
	}

	eulerMatrix { :self |
		let [ca, cb, cc] = self.cos;
		let [sa, sb, sc] = self.sin;
		[
			[(ca * cb * cc) - (sa * sc), 0 - (cc * sa)  - (ca * cb * sc), ca * sb],
			[(cb * cc * sa) + (ca * sc), (ca * cc) - (cb * sa * sc), sa * sb],
			[0 - (cc * sb), sb * sc, cb]
		]
	}

	[evaluatingAnd, &&] { :self :other |
		self.withCollect(other, &&)
	}

	[evaluatingOr, ||] { :self :other |
		self.withCollect(other, ||)
	}

	exponentialMovingAverage { :xList :lambda :y0 |
		let oneMinusLambda = 1.0 - lambda;
		let yList = [y0];
		xList.do { :x |
			y0 := (lambda * x) + (oneMinusLambda * y0);
			yList.add!(y0)
		};
		yList
	}

	exponentialMovingAverage { :xList :alpha |
		let n = xList.size;
		let y = xList[1L];
		let yList = List(n, nil);
		yList[1L] := y;
		2L.toDo(n) { :i |
			y := y + (alpha * (xList[i] - y));
			yList[i] := y
		};
		yList
	}

	extract { :self :positionList |
		positionList.collect { :each |
			self.part(each)
		}
	}

	fastWalshHadamardTransform { :self |
		let h = 1;
		let k = self.size;
		k.isPowerOfTwo.ifFalse {
			self.addAll!(List(k.nextPowerOfTwo - k, 0));
			k := self.size
		};
		{
			h < k
		}.whileTrue {
			1.toByDo(k, h * 2) { :i |
				i.toDo(i + h - 1) { :j |
					let x = self[j];
					let y = self[j + h];
					self[j] := x + y;
					self[j + h] := x - y
				}
			};
			h := h * 2
		};
		self
	}

	fillFromWith! { :self :aCollection :aFunction/1 |
		let index = 1L;
		aCollection.do { :each |
			self[index] := aFunction(each);
			index := index + 1L
		};
		self
	}

	findBinary { :self :aFunction/1 |
		self.findBinaryDoIfNone(aFunction/1) { :found |
			found
		} {
			self.error('@Sequence>>findBinary: not found')
		}
	}

	findBinaryDoIfNone { :self :aFunction/1 :actionFunction/1 :exceptionFunction |
		self.findBinaryIndexDoIfNone(aFunction/1) { :foundIndex |
			actionFunction(self[foundIndex])
		} { :previousIndex :nextIndex |
			exceptionFunction.cull(
				(previousIndex > 0L).ifTrue { self[previousIndex] },
				(nextIndex <= self.size).ifTrue { self[nextIndex] }
			)
		}
	}

	findBinaryIfNone { :self :aFunction/1 :exceptionFunction |
		self.findBinaryDoIfNone(aFunction/1, { :found | found }, exceptionFunction)
	}

	findBinaryIndex { :self :aFunction/1 |
		self.findBinaryIndexDoIfNone(aFunction/1) { :found |
			found
		} {
			self.error('@Sequence>>findBinaryIndex: not found')
		}
	}

	findBinaryIndexDoIfNone { :self :aFunction/1 :actionFunction/1 :exceptionFunction |
		let low = 1;
		let high = self.size;
		withReturn { :return/1 |
			{
				high < low
			}.whileFalse {
				let index = high + low // 2;
				let test = aFunction(self[index]);
				(test < 0).if {
					high := index - 1
				} {
					(0 < test).if {
						low := index + 1
					} {
						actionFunction(index).return
					}
				}
			};
			exceptionFunction.cull(high, low)
		}
	}

	findBinaryIndexIfNone { :self :aFunction/1 :exceptionFunction |
		self.findBinaryIndexDoIfNone(aFunction/1, { :found | found }, exceptionFunction)
	}

	findLast { :self :aFunction/1 |
		let index = self.size + 1;
		withReturn { :return/1 |
			{
				(index := index - 1) >= 1
			}.whileTrue {
				aFunction(self[index]).ifTrue {
					index.return
				}
			};
			0
		}
	}

	findRotation { :p :q |
		let n = p.size;
		let m = q.size;
		(n = m).if {
			(p = q).if {
				0
			} {
				Range(1, n - 1).detectIfNone { :i |
					p.rotateLeft(i) = q
				} {
					nil
				}
			}
		} {
			nil
		}
	}

	first { :self |
		self.at(1L)
	}

	first { :self :n |
		self.copyFromTo(1L, n)
	}

	first { :self :n :zero |
		let k = self.size;
		(k >= n).if {
			self.copyFromTo(1L, n)
		} {
			self ++ List(n - k, zero)
		}
	}

	firstHalf { :self |
		self.first(self.size // 2)
	}

	flatten { :self |
		self.flattenTo(Infinity)
	}

	flatten { :self :depth |
		self.flattenTo(depth)
	}

	flattenTo { :self :depth |
		(depth <= 0).if {
			self
		} {
			let answer = [];
			self.do { :each |
				each.isCollection.if {
					answer.addAll!(each.flattenTo(depth - 1))
				} {
					answer.add!(each)
				}
			};
			answer
		}
	}

	foldLeft { :self :aFunction/2 |
		self.foldLeftPrefix(self.size, aFunction/2)
	}

	foldLeftPrefix { :self :count :aFunction/2 |
		self.ifEmpty {
			self.errorEmptyCollection
		} {
			let answer = self[1];
			2.toDo(self.size) { :index |
				answer := aFunction(answer, self[index])
			};
			answer
		}
	}

	foldList { :self :anObject :aFunction/2 |
		let answer = [anObject];
		let accumulator = anObject;
		self.do { :each |
			accumulator := aFunction(accumulator, each);
			answer.add!(accumulator)
		};
		answer
	}

	foldRight { :self :aFunction/2 |
		self.foldRightPrefix(self.size, aFunction/2)
	}

	foldRightPrefix { :self :count :aFunction/2 |
		self.ifEmpty {
			self.errorEmptyCollection
		} {
			let answer = self[count];
			(count - 1).toByDo(1, -1) { :index |
				answer := aFunction(self[index], answer)
			};
			answer
		}
	}

	foldedIndex { :self :index |
		index.fold(1, self.size)
	}

	forceToPaddingWith { :self :length :anObject |
		let answer = self.new(length);
		answer.atAllPut!(anObject);
		answer.replaceFromToWithStartingAt!(1, self.size.min(length), self, 1);
		answer
	}

	fourth { :self |
		self[1 + 3]
	}

	fourth { :self :n |
		self.copyFromTo(n * 3 + 1, n * 4)
	}

	from { :self |
		{ :aCollection |
			aCollection.atAll(self)
		}
	}

	from { :self :aCollection |
		aCollection.atAll(self)
	}

	fromContinuedFraction { :self |
		(self ~ [0L]).if {
			0/1
		} {
			let answer = 0/1;
			self.reverseDo { :each |
				let nextDivisor = each + answer;
				nextDivisor.isZero.ifFalse {
					answer := 1L / nextDivisor
				}
			};
			1L / answer
		}
	}

	fromDigits { :self :radix |
		self.isVector.if {
			let answer = 0L;
			let m = 1L;
			Integer(self).reverseDo { :each |
				answer := answer + (each * m);
				m := m * radix
			};
			answer
		} {
			self.collect { :each |
				each.fromDigits(radix)
			}
		}
	}

	fromDigits { :self |
		self.fromDigits(10L)
	}

	fromToDo { :self :start :stop :aFunction/1 |
		start.toDo(stop) { :index |
			aFunction(self[index])
		}
	}

	fromToIndicesAndValuesDo { :self :start :stop :aFunction/2 |
		start.toDo(stop) { :index |
			aFunction(index, self[index])
		}
	}

	fromToPut! { :self :startIndex :endIndex :anObject |
		(startIndex > endIndex).if {
			self
		} {
			let written = 1;
			let toWrite = endIndex - startIndex + 1;
			let thisWrite = nil;
			self[startIndex] := anObject;
			{
				written < toWrite
			}.whileTrue {
				thisWrite := written.min(toWrite - written);
				self.replaceFromToWithStartingAt!(
					startIndex + written,
					startIndex + written + thisWrite - 1,
					self,
					startIndex
				);
				written := written + thisWrite
			}
		};
		anObject
	}

	gradient { :y :h |
		let n = y.size;
		1.to(n).collect { :i |
			(i = 1).if {
				y[2] - y[1]
			} {
				(i = n).if {
					y[i] - y[i - 1]
				} {
					(y[i + 1] - y[i - 1]) / 2
				}
			}
		} / h
	}

	groupsDo { :self :aFunction |
		let argumentCount = aFunction.argumentCount;
		argumentCount.caseOf(
			[
				0 -> { self.error('groupsDo: At least one function argument expected') },
				1 -> { self.do(aFunction) },
				2 -> { self.pairsDo(aFunction) }
			]
		) {
			let argumentList = List(argumentCount, nil);
			let index = 1;
			let endIndex = self.size - argumentCount + 1;
			{
				index <= endIndex
			}.whileTrue {
				argumentList.replaceFromToWithStartingAt!(
					1,
					argumentCount,
					self,
					index
				);
				aFunction.applyList(argumentList);
				index := index + argumentCount
			}
		}
	}

	growBy { :self :length |
		(length < 1).if {
			self.copyFromTo(1, self.size + length)
		} {
			let answer = self.newOfSize(self.size + length);
			answer.replaceFromToWithStartingAt!(1, self.size, self, 1)
		}
	}

	hasEqualElements { :self :otherCollection :aFunction/2 |
		(
			otherCollection.isSequence & {
				self.size = otherCollection.size
			}
		).if {
			withReturn { :return/1 |
				self.indicesDo { :index |
					aFunction(self[index], otherCollection[index]).ifFalse {
						false.return
					}
				};
				true
			}
		} {
			false
		}
	}

	hasEqualElements { :self :otherCollection |
		self.hasEqualElements(otherCollection, isEqual/2)
	}

	highWaterMark { :self |
		let x = -Infinity;
		let a = [];
		let b = [];
		self.withIndexDo { :each :index |
			let c = (each > x);
			c.ifTrue {
				x := each;
				a.add!(each);
				b.add!(index)
			}
		};
		[a, b]
	}

	includes { :self :anObject |
		self.indexOf(anObject) != 0
	}

	includesIndex { :self :index |
		index.isIntegerValuedNumber & {
			index > 0 & {
				index <= self.size
			}
		}
	}

	indexOf { :self :anElement |
		self.indexOfStartingAtBy(anElement, 1L, isEqual/2)
	}

	indexOfBy { :self :anElement :aFunction/2 |
		self.indexOfStartingAtBy(anElement, 1L, aFunction/2)
	}

	indexOfIfAbsent { :self :anElement :exceptionFunction/0 |
		let index = self.indexOfStartingAtBy(anElement, 1L, isEqual/2);
		(index = 0L).if {
			exceptionFunction()
		} {
			index
		}
	}

	indexOfStartingAtBy { :self :anElement :start :aFunction/2 |
		withReturn { :return/1 |
			start.toDo(self.size) { :index |
				aFunction(self[index], anElement).ifTrue {
					index.return
				}
			};
			0L
		}
	}

	indexValueAssociations { :self |
		let answer = List(self.size, nil);
		self.withIndexDo { :each :index |
			answer[index] := (index -> each)
		};
		answer
	}

	indices { :self |
		1L.to(self.size)
	}

	indicesAndValuesDo { :self :aFunction/2 |
		self.withIndexDo { :each :index |
			aFunction(index, each)
		}
	}

	indicesDo { :self :aFunction/1 |
		1L.toDo(self.size, aFunction/1);
		nil
	}

	injectInto { :self :anObject :aFunction/2 |
		let answer = anObject;
		self.indicesDo { :index |
			answer := aFunction(answer, self[index])
		};
		answer
	}

	intercalate { :self :aCollection |
		let answer = [];
		self.doSeparatedBy { :each |
			answer.add!(each)
		} {
			answer.addAll!(aCollection)
		};
		answer
	}

	intersperse { :self :anObject |
		let answer = [];
		self.doSeparatedBy { :each |
			answer.add!(each)
		} {
			answer.add!(anObject)
		};
		answer
	}

	isAlternating { :self :z |
		let k = self.size;
		(k < 2).if {
			false
		} {
			[-1 1].includes(z).ifFalse {
				self.error('isAlternating: invalid z')
			};
			2.to(k).allSatisfy { :i |
				let x = self[i - 1].compare(self[i]);
				let r = (0 - x) = z;
				z := x;
				r
			}
		}
	}

	isArithmeticProgression { :self :aNumber :aFunction/2 |
		(self.size <= 1).if {
			true
		} {
			withReturn { :return/1 |
				self.adjacentPairsDo { :a :b |
					aFunction(b - a, aNumber).ifFalse {
						false.return
					}
				};
				true
			}
		}
	}

	isArithmeticProgression { :self |
		(self.size <= 1).if {
			true
		} {
			self.isArithmeticProgression(self.second - self.first, isEqual/2)
		}
	}

	isBitVector { :self |
		self.allSatisfy { :each |
			each.isZero | {
				each.isOne
			}
		}
	}

	isClose { :self :anObject |
		self.isEqualBy(anObject, isClose/2)
	}

	isEqualBy { :self :anObject :aFunction/2 |
		(self == anObject) | {
			(self.typeName = anObject.typeName) & {
				self.hasEqualElements(anObject, aFunction/2)
			}
		}
	}

	isGeometricProgression { :self |
		(self.size <= 1).if {
			true
		} {
			self.isGeometricProgressionBy(self.second / self.first, isEqual/2)
		}
	}

	isGeometricProgressionBy { :self :aNumber :aFunction/2 |
		(self.size <= 1).if {
			true
		} {
			withReturn { :return/1 |
				self.adjacentPairsDo { :a :b |
					aFunction(b / a, aNumber).ifFalse {
						false.return
					}
				};
				true
			}
		}
	}

	isLexicographicallyLeastRotation { :self |
		let i = self.lexicographicallyLeastRotationStartIndex;
		i = 1 | {
			self = self.rotateLeft(i - 1)
		}
	}

	isLogarithmicallyConcave { :a |
		let n = a.size;
		(n < 3) | {
			2.to(n - 1).allSatisfy { :i |
				a[i].square >= (a[i - 1] * a[i + 1])
			}
		}
	}

	isNecklace { :self |
		self.isLexicographicallyLeastRotation
	}

	isOctetSequence { :self |
		self.allSatisfy { :each |
			each.isIntegerValuedNumber & {
				each.isBetween(0, 255)
			}
		}
	}

	isPalindrome { :self |
		let k = self.size;
		(k < 2).if {
			true
		} {
			1.to(k // 2).allSatisfy { :i |
				self[i] = self[k + 1 - i]
			}
		}
	}

	isPrefixOf { :self :operand |
		operand.beginsWith(self)
	}

	isRegularlySpaced { :self |
		let k = self.size;
		(k <= 2).if {
			true
		} {
			let z = self[2] - self[1];
			3.to(k).allSatisfy { :i |
				(self[i] - self[i - 1]) = z
			}
		}
	}

	isRotation { :p :q |
		p.findRotation(q).isNotNil
	}

	isSequence { :unused |
		true
	}

	isSquareFreeWord { :x |
		let n = x.size;
		1.to(n // 2).allSatisfy { :m |
			1.to(n - (2 * m) + 1).noneSatisfy { :i |
				0.to(m - 1).allSatisfy { :j |
					let p = i + j;
					let q = i + m + j;
					x[p] = x[q]
				}
			}
		}
	}

	isSquareFreeWordExtension { :x :l |
		let n = x.size + 1;
		x := x ++ [l];
		1.to(n // 2).noneSatisfy { :i |
			0.to(i - 1).allSatisfy { :j |
				let p = n - j;
				let q = n - j - i;
				x[p] = x[q]
			}
		}
	}

	isSquareWord { :x |
		let n = x.size;
		(n > 0) & {
			n.isEven & {
				let m = n // 2;
				1.to(m).allSatisfy { :i |
					x[i] = x[i + m]
				}
			}
		}
	}

	isUnimodal { :x :f/2 |
		(x.size < 3).if {
			false
		} {
			let n = x.size;
			let i = 2;
			{
				i < n & {
					f(x[i - 1], x[i])
				}
			}.whileTrue {
				i := i + 1
			};
			{
				i <= n & {
					f(x[i], x[i - 1])
				}
			}.whileTrue {
				i := i + 1
			};
			(i - 1 = n)
		}
	}

	isUnimodal { :x |
		x.isUnimodal(isLessOrEqual/2)
	}

	isVeryClose { :self :anObject |
		self.isEqualBy(anObject, isVeryClose/2)
	}

	kadanesAlgorithm { :self |
		let answer = -Infinity;
		let currentSum = 0L;
		self.do { :x |
			currentSum := max(x, currentSum + x);
			answer := max(answer, currentSum)
		};
		answer
	}

	last { :self |
		self[self.size]
	}

	last { :self :n |
		let k = self.size;
		self.copyFromTo(k - n + 1L, k)
	}

	last { :self :n :zero |
		let k = self.size;
		(k >= n).if {
			self.copyFromTo(k - n + 1L, k)
		} {
			List(n - k, zero) ++ self
		}
	}

	lastIndexOf { :self :anElement |
		self.lastIndexOfStartingAt(anElement, self.size)
	}

	lastIndexOfIfAbsent { :self :anElement :exceptionFunction/0 |
		let index = self.lastIndexOfStartingAt(anElement, self.size);
		(index = 0).if {
			exceptionFunction()
		} {
			index
		}
	}

	lastIndexOfStartingAt { :self :anElement :lastIndex |
		withReturn { :return/1 |
			lastIndex.toByDo(1, -1) { :index |
				(self[index] = anElement).ifTrue {
					index.return
				}
			};
			0
		}
	}

	lastIndexOfStartingAtIfAbsent { :self :anElement :lastIndex :exceptionFunction/0 |
		let index = self.lastIndexOfStartingAt(anElement, lastIndex);
		(index = 0).if {
			exceptionFunction()
		} {
			index
		}
	}

	leastSquares { :m :b |
		let x = m.transpose;
		let y = [b];
		let cx = m;
		let cy = y.transpose;
		x.dot(cx).inverse.dot(x).dot(cy).transpose.first
	}

	lengthWhile { :x :f/1 |
		let n = x.size;
		let i = 1;
		{
			i <= n & {
				f(x[i])
			}
		}.whileTrue {
			i := i + 1
		};
		i - 1
	}

	lexicographicallyLeastRotation { :self |
		let i = self.lexicographicallyLeastRotationStartIndex;
		self.rotateLeft(i - 1)
	}

	lexicographicallyLeastRotationStartIndex { :self |
		let n = self.size;
		let f = List(2 * n, -1);
		let k = 0;
		let b = { :i |
			self[i - 1 % n + 1]
		};
		1.toDo(2 * n - 1) { :j |
			let i = f[j - k];
			{
				(i != -1) & {
					b(j) != b(k + i + 1)
				}
			}.whileTrue {
				b(j).precedes(b(k + i + 1)).ifTrue {
					k := j - i - 1
				};
				i := f[i + 1]
			};
			(
				(i = -1) & {
					b(j) != b(k + i + 1)
				}
			).if {
				b(j).precedes(b(k + i + 1)).ifTrue {
					k := j
				};
				f[j - k + 1] := -1
			} {
				f[j - k + 1] := i + 1
			}
		};
		k - 1 % n + 1
	}

	lexicographicallyLeastSquareFreeWord { :word :n |
		(n - word.size).timesRepeat {
			let letter = 0;
			{ isSquareFreeWordExtension(word, letter) }.whileFalse {
				letter := letter + 1
			};
			word := word ++ [letter]
		};
		word
	}

	linearCombination { :v :c |
		(c * v).sum
	}

	linearIndex { :shape IntegerVector :i IntegerVector |
		(i - 1L).mixedRadixDecode(shape) + 1L
	}

	linearRecurrence { :kernel :init :n |
		let answer = init.copy;
		let m = kernel.size;
		let d = init.size;
		let j/2 = (
			kernel.isVector | {
				init.isVector
			}
		).if { * } { dot/2 };
		d.toDo(n - 1L) { :k |
			let z = 0L;
			1L.toDo(m) { :i |
				z := z + j(kernel[i], answer[k + 1L - i])
			};
			answer.add!(z)
		};
		answer
	}

	lyndonWordsDo { :alphabet :n :aFunction/1 |
		let nextWord = { :w |
			let k = (n // w.size) + 1;
			let x = ({ w } ! k).catenate.first(n);
			{
				x.size > 0 & {
					x.last = alphabet.last
				}
			}.whileTrue {
				x.removeLast!
			};
			x.isEmpty.ifFalse {
				let i = alphabet.indexOf(x.last) + 1;
				x[x.size] := alphabet[i]
			};
			x
		};
		let w = [alphabet.first];
		{
			w.size > 0 & {
				w.size <= n
			}
		}.whileTrue {
			aFunction(w);
			w := nextWord(w)
		}
	}

	maxFromTo { :self :fromIndex :toIndex |
		let answer = self[fromIndex];
		(fromIndex + 1).toDo(toIndex) { :i |
			answer := max(answer, self[i])
		};
		answer
	}

	maximumSegmentSum { :self |
		let answer = -Infinity;
		let currentSum = 0;
		let i = 1;
		let j = 1;
		let a = 1;
		self.withIndexDo { :x :b |
			(currentSum < 0).ifTrue {
				currentSum := 0;
				a := b
			};
			currentSum := currentSum + x;
			(currentSum > answer).ifTrue {
				answer := currentSum;
				i := a;
				j := b
			}
		};
		[answer, i, j]
	}

	meshGrid { :x :y |
		let m = y.size;
		let n = x.size;
		[
			List(m, x.List),
			List(n, y.List).transpose
		]
	}

	middle { :self :count |
		let i = self.size // 2 + 1;
		let j = count // 2;
		let k = i - j;
		self.copyFromTo(k, k + count - 1)
	}

	middle { :self |
		self[self.size // 2 + 1]
	}

	minimumDifference { :self |
		self.minimumDifferenceBy(identity/1)
	}

	minimumDifferenceBy { :self :aFunction/1 |
		let answer = Infinity;
		self.adjacentPairsDo { :p :q |
			answer := answer.min(aFunction(q) - aFunction(p))
		};
		answer
	}

	mirror { :self :m :n |
		self ++ self.copyFromTo(n + 1, self.size - m).reverse
	}

	movingAverage { :x :rOrW |
		let answer = [];
		let [r, w] = rOrW.isList.if { [rOrW.size, rOrW] } { [rOrW, List(rOrW, 1)] };
		let wSum = w.sum;
		1.toDo(x.size - r + 1) { :i |
			let n = 0;
			1.toDo(r) { :j |
				n := n + (x[i + j - 1] * w[j])
			};
			answer.add!(n / wSum)
		};
		answer
	}

	movingMedian { :self :windowSize |
		median/1.movingMap(self, windowSize)
	}

	movingSum { :self :windowSize |
		sum/1.movingMap(self, windowSize)
	}

	norm { :self :p |
		(self.abs ^ p).sum ^ (1 / p)
	}

	norm { :self |
		self.dotProduct(self.conjugate).sqrt
	}

	normalize { :self |
		let n = self.norm;
		n.isVeryClose(0).if {
			self
		} {
			self / n
		}
	}

	nubCumulatively { :self :comparator/2 |
		let seen = comparator/2.comparatorToSetOrList;
		self.collect { :each |
			each.select { :item |
				seen.includes(item).if {
					false
				} {
					seen.add!(item);
					true
				}
			}
		}
	}

	nubSieve { :self :comparator/2 |
		let seen = comparator/2.comparatorToSetOrList;
		self.collect { :each |
			seen.includes(each).if {
				false
			} {
				seen.add!(each);
				true
			}
		}
	}

	occurrencesOf { :self :anObject |
		let tally = 0L;
		self.indicesDo { :index |
			(self[index] = anObject).ifTrue {
				tally := tally + 1L
			}
		};
		tally
	}

	orderedDifferences { :a :d |
		let k = a.size;
		(1 + d).toCollect(k) { :i |
			1.toCollect(i - d) { :j |
				a[i] - a[j]
			}
		}
	}

	orderedDifferences { :a |
		a.orderedDifferences(1)
	}

	outerProduct { :self :aList |
		outer(*, self, aList)
	}

	padLeftAndRight { :self :anInteger :anObject |
		let h = self.size;
		(h >= anInteger).if {
			self
		} {
			let i = anInteger - h;
			let j = i // 2;
			let k = i - j;
			List(j, anObject) ++ self ++ List(k, anObject)
		}
	}

	pairsCollect { :self :aFunction/2 |
		1.to(self.size // 2).collect { :index |
			aFunction(self[2 * index - 1], self[2 * index])
		}
	}

	pairsDo { :self :aFunction/2 |
		1.toDo(self.size // 2) { :index |
			aFunction(self[2 * index - 1], self[2 * index])
		}
	}

	pairwiseSum { :self |
		let n = self.size;
		(n <= 128).if {
			self.sum
		} {
			let m = (n / 2).floor;
			ListView(self, 1, m, 1).pairwiseSum
			+
			ListView(self, m + 1, n, 1).pairwiseSum
		}
	}

	part { :self :indices |
		let k = indices.size;
		let i = indices[1];
		let a = i.partIndex(self);
		(k = 1).if {
			a
		} {
			let j = indices.allButFirst;
			i.isCollection.if {
				a.collect { :each |
					each.part(j)
				}
			} {
				a.part(j)
			}
		}
	}

	partIndex { :self :operand |
		operand.atAllSymmetrical(self)
	}

	partition { :self :windowSize :stepSize |
		self.partitionCollect(windowSize, stepSize, copy/1)
	}

	partition { :self :windowSize |
		self.partition(windowSize, windowSize)
	}

	partitionCollect { :self :windowSize :stepSize :aFunction/1 |
		let answer = [];
		self.partitionDo(windowSize, stepSize) { :each |
			answer.add!(aFunction(each))
		};
		answer
	}

	partitionDo { :self :windowSize :stepSize :aFunction/1 |
		(windowSize <= self.size).ifTrue {
			(windowSize = 0).if {
				aFunction([])
			} {
				let answer = List(windowSize, nil);
				1.toByDo(self.size - windowSize + 1, stepSize) { :index |
					self.copyFromToInto(index, index + windowSize - 1, answer);
					aFunction(answer)
				}
			}
		};
		nil
	}

	periodicFunction { :a :d |
		let k = a.size;
		{ :n |
			a[(n - d + 1).mod(k, 1)]
		}
	}

	periodicFunction { :a |
		a.periodicFunction(1)
	}

	pick { :self :aList :anObject |
		(self.depth > 2).if {
			self.withCollect(aList) { :i :j |
				i.pick(j, anObject)
			}
		} {
			let answer = [];
			self.withDo(aList) { :i :j |
				(j = anObject).ifTrue {
					answer.add!(i)
				}
			};
			answer
		}
	}

	pinnedIndex { :self :index |
		(index < 1).if {
			1
		} {
			(index > self.size).if {
				self.size
			} {
				index
			}
		}
	}

	prefixProduct { :self |
		self.scan(*)
	}

	prefixSum { :self :x0 |
		self.scanLeft(+, x0)
	}

	[prefixSum, accumulate] { :self |
		self.scan(+)
	}

	prefixes { :self |
		let answer = [];
		self.prefixesDo { :each |
			answer.add!(each)
		};
		answer
	}

	prefixesDo { :self :aFunction/1 |
		1.toDo(self.size) { :each |
			aFunction(self.copyFromTo(1, each))
		}
	}

	projection { :u :v |
		let w = v.conjugate;
		u.dot(w) / v.dot(w) * v
	}

	putPin! { :self :index :value |
		self.put!(self.pinnedIndex(index), value)
	}

	putWrap! { :self :index :anObject |
		let k = index.wrapExclusive(1, self.size + 1);
		self[k] := anObject
	}

	randomChoice { :self :r :shape |
		let k = self.size;
		{
			let i = r.nextRandomInteger(1L, k);
			self[i]
		} ! shape
	}

	ratios { :self |
		self.partition(2, 1).collect { :each |
			each[2] / each[1]
		}
	}

	repeat { :s :n :m |
		let k = s.size;
		let q = m // k;
		let r = m \\ k;
		(
			[s].replicate(q) ++ [s.take(r)]
		).catenate
	}

	repeat { :s :n |
		[s].replicate(n).catenate
	}

	replaceAllWith! { :self :oldObject :newObject |
		let index = 0L;
		{
			index := self.indexOfStartingAtBy(oldObject, index + 1L, isEqual/2);
			index = 0L
		}.whileFalse {
			self[index] := newObject
		};
		self
	}

	replaceFromToWith! { :self :start :stop :replacement |
		(replacement.size = (stop - start + 1L)).if {
			self.replaceFromToWithStartingAt!(start, stop, replacement, 1L)
		} {
			self.error('@Sequence>> replaceFromToWith!: size of replacement does not match')
		}
	}

	replaceFromToWithStartingAt! { :self :start :stop :replacement :replacementStart |
		let replacementOffset = replacementStart - start;
		let index = start;
		{
			index <= stop
		}.whileTrue {
			self[index] := replacement[replacementOffset + index];
			index := index + 1L
		};
		self
	}

	replicate { :items :counts :aFunction/1 |
		let k = items.size;
		counts.isIntegerValuedNumber.ifTrue {
			counts := List(k, counts)
		};
		(counts.size != k).if {
			counts.error('@Sequence>>replicate: counts not of correct size')
		} {
			let answerSize = counts.sum;
			let answer = items.newOfSize(answerSize);
			let answerIndex = 1;
			1.toDo(items.size) { :index |
				let entry = aFunction(items[index]);
				counts[index].timesRepeat {
					answer[answerIndex] := entry;
					answerIndex := answerIndex + 1
				}
			};
			answer
		}
	}

	[replicate, #] { :items :counts |
		items.replicate(counts, identity/1)
	}

	reverse { :self :level |
		(level <= 1L).if {
			let answer = self.newOfSize(self.size);
			let fromIndex = self.size + 1L;
			self.indicesDo { :toIndex |
				answer[toIndex] := self[fromIndex - 1L];
				fromIndex := fromIndex - 1L
			};
			answer
		} {
			self.collect { :each |
				each.reverse(level - 1L)
			}
		}
	}

	reverse { :self |
		self.reverse(1L)
	}

	reverseDo { :self :aFunction/1 |
		self.size.toByDo(1L, -1L) { :index |
			aFunction(self[index])
		}
	}

	reverseWithDo { :self :aList :aFunction/2 |
		(self.size != aList.size).if {
			self.error('@Sequence>> reverseWithDo: unequal size')
		} {
			self.size.toByDo(1L, -1L) { :index |
				aFunction(self[index], aList[index])
			}
		}
	}

	riffle { :self :anObject |
		let m = self.size;
		(m < 2).if {
			self
		} {
			anObject.isSequence.if {
				let n = anObject.size;
				(n > m).if {
					self.error('riffle: too many items to insert')
				} {
					let answer = [];
					1.toDo(m - 1) { :i |
						answer.add!(self[i]);
						answer.add!(anObject.atWrap(i))
					};
					answer.add!(self[m]);
					(n = m).ifTrue {
						answer.add!(anObject[n])
					};
					answer
				}
			} {
				self.intersperse(anObject)
			}
		}
	}

	rotate { :self :anInteger |
		self.rotateRight(anInteger)
	}

	rotateLeft { :self :anInteger |
		let n = anInteger % self.size;
		(n = 0).if {
			self
		} {
			(1 + n).toAsCollect(self.size + n, self) { :index |
				self.atWrap(index)
			}
		}
	}

	rotateLeft { :self |
		self.rotateLeft(1)
	}

	rotateLeft! { :self |
		let n = self.size;
		let left = self.first;
		1.toDo(n - 1) { :i |
			self[i] := self[i + 1]
		};
		self[n] := left;
		self
	}

	rotateRight { :self |
		self.rotateRight(1)
	}

	rotateRight { :self :anInteger |
		(1 - anInteger).toAsCollect(self.size - anInteger, self) { :index |
			self.atWrap(index)
		}
	}

	runningMax { :self |
		let x = -Infinity;
		self.collect { :each |
			(each > x).ifTrue {
				x := each
			};
			x
		}
	}

	runningMin { :self |
		let x = Infinity;
		self.collect { :each |
			(each < x).ifTrue {
				x := each
			};
			x
		}
	}

	scanLeft { :self :aFunction/2 :x0 :i0 |
		self.ifEmpty {
			self.copy
		} {
			let answer = self.new(self.size);
			let nextItem = x0;
			answer[1] := nextItem;
			1L.toDo(self.size - 1L) { :index |
				nextItem := aFunction(nextItem, self[index + i0]);
				answer[index + 1L] := nextItem
			};
			answer
		}
	}

	[scanLeft, scan] { :self :aFunction/2 :x0 |
		self.scanLeft(aFunction/2, x0, 0L)
	}

	[scanLeft, scan] { :self :aFunction/2 |
		self.ifEmpty {
			self.copy
		} {
			self.scanLeft(aFunction/2, self[1L], 1L)
		}
	}

	scanLeftAssociatingRight { :self :aFunction/2 |
		self.ifEmpty {
			self.copy
		} {
			1L.to(self.size).collect { :each |
				self.foldRightPrefix(each, aFunction/2)
			}
		}
	}

	scanRight { :self :aFunction/2 |
		self.ifEmpty {
			self.copy
		} {
			let answer = self.new(self.size);
			let nextItem = self[self.size];
			answer[self.size] := nextItem;
			(self.size - 1).toByDo(1, -1) { :index |
				nextItem := aFunction(self[index], nextItem);
				answer[index] := nextItem
			};
			answer
		}
	}

	second { :self |
		self[1 + 1]
	}

	second { :self :n |
		self.copyFromTo(n + 1, n * 2)
	}

	secondLast { :self |
		self[self.size - 1]
	}

	select { :self :aFunction/1 |
		let answer = [];
		self.indicesDo { :index |
			aFunction(self[index]).ifTrue {
				answer.add!(self[index])
			}
		};
		self.newFrom(answer)
	}

	selfClassify { :self |
		self.nub.collect { :a |
			self.collect { :b |
				a = b
			}
		}
	}

	semiconvergents { :self :epsilon |
		let answer = [];
		let final = self.fromContinuedFraction;
		final.isZero.if {
			[0/1]
		} {
			let lastError = final;
			withReturn { :return/1 |
				self.prefixesDo { :each |
					let z = each.last;
					let h = (z / 2).roundUp;
					let p = each.allButLast;
					h.toDo(z) { :k |
						let c = p ++ [k];
						let r = c.fromContinuedFraction;
						let nextError = (final - r).abs;
						(nextError < lastError).ifTrue {
							answer.add!(r);
							lastError := nextError
						};
						((final - r).abs < epsilon).ifTrue {
							answer.return
						}
					}
				};
				answer
			}
		}
	}

	sequenceReplace { :list :rules :n |
		let answer = [];
		let i = 1;
		let j = 0;
		let k = list.size;
		rules := rules.nest;
		{ i <= k & { j < n } }.whileTrue {
			let r = 1;
			let m = false;
			{ r <= rules.size & { m.not } }.whileTrue {
				let u = rules[r].key.nest;
				let e = i + u.size - 1;
				(e > k).if {
					r := r + 1
				} {
					let v = ListView(list, i, e, 1);
					u.hasEqualElements(v).if {
						let w = rules[r].value.nest;
						answer.addAll!(w);
						m := true;
						i := i + u.size;
						j := j + 1
					} {
						r := r + 1
					}
				}
			};
			m.ifFalse {
				answer.add!(list[i]);
				i := i + 1
			}
		};
		(i < k).ifTrue {
			answer.addAll!(ListView(list, i, k, 1))
		};
		answer
	}

	sequenceReplace { :list :rules |
		sequenceReplace(list, rules, Infinity)
	}

	shiftRegisterSequence { :initialState :taps :count |
		let register = initialState.copy;
		let k = register.size;
		let step = {
			let bit = taps.collect { :i |
				register[k + 1 - i]
			}.reduce(plus/2) % 2;
			register.removeLast!;
			register.addFirst!(bit);
			bit
		};
		let answer = [register.first];
		(count - 1).timesRepeat {
			answer.add!(step())
		};
		answer
	}

	softMax { :z :beta |
		z.isVector.if {
			let a = (beta * z).exp;
			a / a.sum
		} {
			z.collect { :each |
				each.softMax(beta)
			}
		}
	}

	softMax { :z |
		z.softMax(1)
	}

	split { :self :aFunction/2 |
		self.ifEmpty {
			[]
		} {
			let answer = [];
			let startIndex = 1;
			let previous = self.first;
			2.toDo(self.size) { :index |
				let nextItem = self[index];
				aFunction(previous, nextItem).ifFalse {
					answer.add!(self.copyFromTo(startIndex, index - 1));
					startIndex := index
				};
				previous := nextItem
			};
			answer.add!(self.copyFromTo(startIndex, self.size));
			answer
		}
	}

	splitBy { :self :f/1 |
		self.split { :x :y |
			f(x) = f(y)
		}
	}

	[splitOn, sequenceSplit] { :self :aCollection |
		let answer = [];
		self.splitOnDo(aCollection) { :each |
			answer.add!(each)
		};
		answer
	}

	splitOnDo { :self :aCollection :aFunction/1 |
		let lastIndex = 1;
		let nextIndex = nil;
		{
			nextIndex := self.indexOfSubstringStartingAt(aCollection, lastIndex);
			nextIndex = 0
		}.whileFalse {
			aFunction(self.copyFromTo(lastIndex, nextIndex - 1));
			lastIndex := nextIndex + aCollection.size
		};
		aFunction(self.copyFromTo(lastIndex, self.size))
	}

	splitPlaces { :self :counts |
		let k = counts.size;
		let startIndices = ([1] ++ counts).prefixSum;
		1.toCollect(k) { :i |
			let j = startIndices[i];
			let k = counts[i];
			self.copyFromTo(j, j + k - 1)
		}
	}

	subsetPosition { :self :sublist |
		let i = sublist.collect { :each |
			self.indicesOf(each)
		};
		let b = i.collect(size/1);
		let k = [0 .. b.product - 1];
		k.collect { :each |
			let j = each.mixedRadixEncode(b) + 1;
			i.withCollect(j, at/2)
		}
	}

	suffixProduct { :self |
		self.scanRight(*)
	}

	[suffixSum, reverseAccumulate] { :self |
		self.scanRight(+)
	}

	suffixes { :self |
		let answer = [];
		self.suffixesDo { :each |
			answer.add!(each)
		};
		answer
	}

	suffixesDo { :self :aFunction/1 |
		let size = self.size;
		1.toDo(size) { :each |
			aFunction(self.copyFromTo(each, size))
		}
	}

	suffixesStream { :self |
		let n = self.size;
		let i = 0;
		FunctionStream {
			i := i + 1;
			(i <= n).if {
				self.copyFromTo(i, n)
			} {
				nil
			}
		} {
			i := 0
		}
	}

	swapAllWith! { :self :indices |
		indices.rank.caseOf(
			[
				2 -> {
					indices.do { :each |
						let [i, j] = each;
						let x = self[i];
						self[i] := self[j];
						self[j] := x
					}
				},
				3 -> {
					indices.do { :each |
						let [i, j] = each;
						let x = self.atPath(i);
						self.atPathPut!(i, self.atPath(j));
						self.atPathPut!(j, x)
					}
				}
			]
		)
	}

	swapPathWith! { :self :i :j |
		let x = self.atPath(i);
		self.atPathPut!(i, self.atPath(j));
		self.atPathPut!(j, x)
	}

	swapWith! { :self :i :j |
		let x = self[i];
		self[i] := self[j];
		self[j] := x
	}

	symmetricInterleave { :self :aList |
		let answer = [];
		let k = self.size.max(aList.size);
		1.toDo(k) { :i |
			answer.add!(self.atWrap(i));
			answer.add!(aList.atWrap(i))
		};
		answer
	}

	take { :self :count :fill |
		(count < 0L).if {
			self.takeLast(count.negate, fill)
		} {
			self.takeFirst(count, fill)
		}
	}

	take { :self :count |
		let n = count.min(self.size);
		self.copyFromTo(1, n)
	}

	takeDrop { :self :count |
		[
			self.take(count),
			self.drop(count)
		]
	}

	takeFirst { :self :count :fill |
		(count > self.size).if {
			self ++ List(count - self.size, fill)
		} {
			self.copyFromTo(1, count)
		}
	}

	takeLast { :self :count :fill |
		(count > self.size).if {
			List(count - self.size, fill) ++ self
		} {
			self.copyFromTo(self.size - count + 1, self.size)
		}
	}

	takeList { :self :aList |
		let answer = [];
		let startIndex = 1;
		aList.do { :each |
			let endIndex = startIndex + each - 1;
			answer.add!(self.copyFromTo(startIndex, endIndex));
			startIndex := endIndex + 1
		};
		answer
	}

	takeWhile { :self :aFunction/1 |
		self.detectIndexIfFoundIfNone { :each |
			each.aFunction.not
		} { :i |
			self.copyFromTo(1, i - 1)
		} {
			self
		}
	}

	third { :self |
		self[3]
	}

	third { :self :n |
		self.copyFromTo(n * 2 + 1, n * 3)
	}

	thirdLast { :self |
		self[self.size - 2]
	}

	transpose { :self |
		let [m, n] = self.dimensions(2);
		1.toAsCollect(n, self[1]) { :index |
			self.collect { :row |
				row[index]
			}
		}
	}

	[transposeBy, transpose] { :self :permutation |
		permutation.isPermutationList.if {
			let fromShape = self.shape;
			let toShape = fromShape.atAll(permutation);
			let inverse = permutation.inversePermutation.list(permutation.size);
			{ :toIndex |
				let fromIndex = toIndex.atAll(inverse);
				self.atPath(fromIndex)
			}.fill(toShape)
		} {
			self.error('@Sequence>>transposeBy: not permutation')
		}
	}

	transposeIrregular { :self |
		let n = self.collect(size/1).max;
		1.toAsCollect(n, self.first) { :index |
			self.collect { :row |
				row.atWrap(index)
			}
		}
	}

	triangularDifferenceTable { :a :f/2 |
		let k = a.size;
		1.toCollect(k - 1) { :n |
			1.toCollect(k - n) { :i |
				f(a[i + n], a[i])
			}
		}
	}

	triangularDifferenceTable { :a |
		a.triangularDifferenceTable(-)
	}

	tuples { :self |
		self.tuplesCollect(copy/1)
	}

	tuples { :self :count Integer |
		List(count, self).tuples
	}

	tuplesArray { :self |
		let shape = self.collect(size/1) ++ [self.size];
		self.tuples.reshape(shape)
	}

	tuplesCollect { :self :aFunction/1 |
		let answer = [];
		self.tuplesDo { :each |
			answer.add!(each.aFunction)
		};
		answer
	}

	tuplesDo { :self :aFunction/1 |
		let tupleCount = self.collect(size/1).product;
		let tuple = self.new(self.size);
		1.toDo(tupleCount) { :i |
			let k = i - 1;
			self.size.toByDo(1, -1) { :j |
				let fromSequence = self[j];
				tuple[j] := fromSequence[k % fromSequence.size + 1];
				k := k // fromSequence.size
			};
			aFunction(tuple)
		}
	}

	unaryFunction { :self |
		{ :index |
			self.at(index)
		}
	}

	unique { :self :comparator/2 |
		self.nub(comparator/2).sort!
	}

	uniqueElements { :self :aFunction/2 |
		self.withIndexCollect { :p :i |
			let seen = [];
			self.withIndexDo { :q :j |
				(i != j).ifTrue {
					q.do { :each |
						seen.includesBy(each, aFunction/2).ifFalse {
							seen.add!(each)
						}
					}
				}
			};
			p.difference(seen).nub(aFunction/2)
		}
	}

	uniqueElements { :self |
		self.uniqueElements(=)
	}

	which { :self |
		withReturn { :return/1 |
			self.do { :each |
				let f/0 = each.key;
				f().ifTrue {
					let g/0 = each.value;
					g().return
				}
			};
			nil
		}
	}

	withCollect { :self :aSequence :aFunction/2 |
		self.withCollectWrapping(aSequence, aFunction/2)
	}

	withCollect! { :self :otherCollection :aFunction/2 |
		self.isOfSameSizeCheck(otherCollection);
		self.indicesDo { :index |
			self[index] := aFunction(self[index], otherCollection[index])
		}
	}

	withCollectCrossed { :self :aList :aFunction/2 |
		let answer = self.new(self.size * aList.size);
		let nextIndex = 1;
		self.do { :leftItem |
			aList.do { :rightItem |
				answer[nextIndex] := aFunction(leftItem, rightItem);
				nextIndex := nextIndex + 1
			}
		};
		answer
	}

	withCollectEqual { :self :aList :aFunction/2 |
		self.isOfSameSizeCheck(aList);
		1.toAsCollect(self.size, self) { :index |
			aFunction(self[index], aList[index])
		}
	}

	withCollectFolding { :self :aCollection :aFunction/2 |
		let maximumSize = self.size.max(aCollection.size);
		1.toAsCollect(maximumSize, self) { :index |
			aFunction(self.atFold(index), aCollection.atFold(index))
		}
	}

	withCollectOrAdaptTo { :self :anObject :aFunction/2 |
		(anObject.isCollection & {
			anObject.isSequence
		}).if {
			self.withCollect(anObject, aFunction/2)
		} {
			anObject.adaptToCollectionAndApply(self, aFunction/2)
		}
	}

	withCollectOuter { :self :aList :aFunction/2 |
		aFunction/2.outer(self, aList)
	}

	withCollectTable { :self :aList :aFunction/2 |
		self.collect { :each |
			aFunction(each, aList)
		}
	}

	withCollectTruncating { :self :aList :aFunction/2 |
		(self.size < aList.size).if {
			self.withCollect(aList.take(self.size), aFunction/2)
		} {
			self.take(aList.size).withCollect(aList, aFunction/2)
		}
	}

	withCollectWrapping { :self :aList :aFunction/2 |
		let maximumSize = self.size.max(aList.size);
		1L.toAsCollect(maximumSize, self) { :index |
			aFunction(
				self.atWrap(index),
				aList.atWrap(index)
			)
		}
	}

	withDo { :self :otherCollection :twoArgFunction/2 |
		self.isOfSameSizeCheck(otherCollection);
		self.indicesDo { :index |
			twoArgFunction(self[index], otherCollection[index])
		}
	}

	withIndexCollect { :self :elementAndIndexFunction/2 |
		let answer = self.newOfSize(self.size);
		self.indicesDo { :index |
			answer[index] := elementAndIndexFunction(self[index], index)
		};
		answer
	}

	withIndexCollect! { :self :aFunction/2 |
		self.indicesDo { :index |
			self[index] := aFunction(self[index], index)
		};
		self
	}

	withWithCollect { :self :aSequence :anotherSequence :aFunction/3 |
		let maximumSize = [self, aSequence, anotherSequence].collect(size/1).max;
		1.toAsCollect(maximumSize, self) { :index |
			aFunction(self.atWrap(index), aSequence.atWrap(index), anotherSequence.atWrap(index))
		}
	}

	withWithDo { :self :aList :anotherList :aFunction/3 |
		self.isOfSameSizeCheck(aList);
		self.isOfSameSizeCheck(anotherList);
		self.indicesDo { :index |
			aFunction(self[index], aList[index], anotherList[index])
		}
	}

	withWithWithCollect { :a :b :c :d :f/4 |
		let n = [a, b, c, d].collect(size/1).max;
		1.toAsCollect(n, a) { :i |
			f(a.atWrap(i), b.atWrap(i), c.atWrap(i), d.atWrap(i))
		}
	}

	withWithWithWithCollect { :a :b :c :d :e :f/5 |
		let n = [a, b, c, d, e].collect(size/1).max;
		1.toAsCollect(n, a) { :i |
			f(a.atWrap(i), b.atWrap(i), c.atWrap(i), d.atWrap(i), e.atWrap(i))
		}
	}

	withoutLeadingZeroes { :self |
		let n = self.size;
		(n = 0).if {
			self
		} {
			let i = self.detectIndex(isNonZero/1);
			i.isNil.if {
				self[1].isZero.if {
					self.copyFromTo(1, 1)
				} {
					self
				}
			} {
				self.copyFromTo(i, self.size)
			}
		}
	}

	withoutTrailing { :self :aFunction/1 |
		let n = self.size;
		{
			n >= 2 & {
				aFunction(self[n])
			}
		}.whileTrue {
			n := n - 1
		};
		(n = self.size).if {
			self
		} {
			self.copyFromTo(1, n)
		}
	}

}

+@Sequence {

	applyBinaryMathOperator! { :self :anObject :aFunction/2 |
		anObject.isNumber.if {
			self.collect! { :each |
				aFunction(each, anObject)
			}
		} {
			self.withCollect!(anObject, aFunction/2)
		}
	}

	[divide!, /=] { :self :anObject |
		applyBinaryMathOperator!(self, anObject, /)
	}

	[plus!, +=] { :self :anObject |
		applyBinaryMathOperator!(self, anObject, +)
	}

	[subtract!, -=] { :self :anObject |
		applyBinaryMathOperator!(self, anObject, -)
	}

	[times!, *=] { :self :anObject |
		applyBinaryMathOperator!(self, anObject, *)
	}

}

+Integer {

	binaryDetectIndex { :self :aFunction/1 |
		withReturn { :return/1 |
			let low = 1;
			let high = self;
			{
				low <= high
			}.whileTrue {
				let mid = (low + high) // 2;
				aFunction(mid).if {
					high := mid - 1
				} {
					low := mid + 1
				}
			};
			low
		}
	}

	equispacedTriples { :self |
		let answer = [];
		self.equispacedTriplesDo { :i :j :k |
			answer.add!([i, j, k])
		};
		answer
	}

	equispacedTriplesDo { :self :aFunction/3 |
		1.toDo(self // 2) { :m |
			let n = self - (2 * m);
			1.toDo(n) { :i |
				let j = i + m;
				let k = i + (2 * m);
				aFunction(i, j, k)
			}
		}
	}

	from { :self :operand |
		operand.at(self)
	}

	partIndex { :self :operand |
		operand.atSymmetrical(self)
	}

	toAsCollect { :self :stop :model :aFunction/1 |
		let answerSize = stop - self + 1L;
		let answer = model.newOfSize(answerSize);
		1L.toDo(answerSize) { :index |
			answer[index] := aFunction(index + self - 1L)
		};
		answer
	}

	tuplesIndicesDo { :k :n :f/1 |
		(
			{ [1L .. k] } ! n
		).tuplesDo(f/1)
	}

}

+@Object {

	isSequence { :self |
		false
	}

}
