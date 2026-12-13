SortedList : [Object, New, Copy, Store, Equal, Compare, Do, At, Indices, Collection, Add, Remove, Sequence] {

	| collection sortFunction | <List>

	[List, sortedListToList] { :self |
		self.collection.copy
	}

	add! { :self :item |
		self.collection.isEmpty.if {
			self.collection.add!(item)
		} {
			let nextIndex = self.indexForInserting(item);
			self.collection.insertAt!(item, nextIndex)
		}
	}

	addAll! { :self :aCollection |
		(
			aCollection.size > (self.collection.size // 3L)
		).if {
			self.collection.addAll!(aCollection);
			self.collection.sortBy!(self.sortFunction)
		} {
			aCollection.do { :each |
				self.add!(each)
			}
		};
		aCollection
	}

	atIfAbsent { :self :index :ifAbsent/0 |
		self.collection.atIfAbsent(index, ifAbsent/0)
	}

	collect { :self :aFunction/1 |
		self
		.collection
		.collect(aFunction/1)
		.SortedList(self.sortFunction)
	}

	[concatenation, ++] { :self :aCollection |
		let answer = self.copy;
		answer.addAll!(aCollection);
		answer
	}

	do { :self :aFunction/1 |
		self.collection.do(aFunction/1)
	}

	indexForInserting { :self :newObject |
		let low = 1;
		let high = self.collection.size;
		let sortFunction/2 = self.sortFunction;
		let f = { :a :b |
			a = b | {
				sortFunction(a, b)
			}
		};
		let index = nil;
		{
			index := high + low // 2;
			f(low, high)
		}.whileTrue {
			let existingObject = self.collection[index];
			f(existingObject, newObject).if {
				low := index + 1
			} {
				high := index - 1
			}
		};
		low
	}

	indexOf { :self :anObject |
		let i = self.indexForInserting(anObject);
		(
			i >= 2L & {
				self[i - 1] = anObject
			}
		).if {
			i - 1L
		} {
			0L
		}
	}

	median { :self |
		let n = self.size;
		n.isOdd.if {
			self[n // 2 + 1]
		} {
			let i = n // 2;
			(self[i] + self[i + 1]) / 2
		}
	}

	occurrencesOf { :self :anObject |
		let i = self.indexOf(anObject);
		(i = 0L).if {
			0L
		} {
			let j = i;
			let c = self.collection;
			{
				j := j - 1L;
				j > 0 & {
					c[j] = anObject
				}
			}.whileTrue;
			i - j
		}
	}

	quantile { :self :p :o |
		p.isCollection.if {
			p.collect { :each |
				self.quantile(each, o)
			}
		} {
			let y = self;
			let n = y.size;
			(p = 0).if {
				y[1]
			} {
				(p = 1).if {
					y[n]
				} {
					let [a, b] = o[1];
					let [c, d] = o[2];
					let r = a + ((n + b) * p);
					let f = r.fractionalPart;
					let i0 = r.floor.max(1);
					let i1 = r.ceiling.min(n);
					y[i0] + ((y[i1] - y[i0]) * (c + (d * f)))
				}
			}
		}
	}

	removeIfAbsent! { :self :oldObject :anExceptionFunction/0 |
		let i = self.indexOf(oldObject);
		(i = 0).if {
			anExceptionFunction()
		} {
			self.collection.removeAt!(i)
		}
	}

	size { :self |
		self.collection.size
	}

	species { :unused |
		SortedList/0.emptySpecies
	}

	storeString { :self |
		(self.sortFunction == precedes/2).if {
			'SortedList(%)'.format([self.collection])
		} {
			'SortedList(%, %)'.format(
				[
					self.collection,
					self.sortFunction.name
				]
			)
		}
	}

}

+Void {

	[SortedList, emptySortedList] {
		uncheckedSortedList([], precedes/2)
	}

}

+List {

	[SortedList, listToSortedList] { :self |
		SortedList(self, precedes/2)
	}

	[SortedList, listToSortedList] { :self :sortFunction/2 |
		newSortedList().initializeSlots(
			self.copy.sortBy!(sortFunction/2),
			sortFunction/2
		)
	}

}

+@Collection {

	[SortedList, collectionToSortedList] { :self :sortFunction/2 |
		SortedList(self.items, sortFunction/2)
	}

	[SortedList, collectionToSortedList] { :self |
		SortedList(self.items)
	}

}
