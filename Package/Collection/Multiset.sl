Multiset : [Object, New, Copy, Store, Equal, Do, Collection, Add, Remove, Unordered] {

	| valuesAndCounts | <@Dictionary>

	[IdentitySet, multisetToIdentitySet] { :self |
		IdentitySet(
			self.valuesAndCounts.keys
		)
	}

	[List, multitsetToList] { :self |
		let answer = [];
		self.do { :each |
			answer.add!(each)
		};
		answer
	}

	[Map, multisetToMap] { :self |
		self.isIdentityMultiset.if {
			self.valuesAndCounts
		} {
			self.error('multisetToMap')
		}
	}

	[Set, multisetToSet] { :self |
		Set(
			self.valuesAndCounts.keys,
			self.comparator
		)
	}

	add! { :self :anObject |
		self.addWithOccurrences!(anObject, 1L)
	}

	addWithOccurrences! { :self :anObject :anInteger |
		self.uncheckedAddWithOccurrences!(anObject, anInteger)
	}

	associations { :self |
		self.valuesAndCounts.associations
	}

	comparator { :self |
		self.valuesAndCounts.comparator
	}

	countsAndElements { :self |
		let answer = [];
		self.valuesAndCounts.associationsDo { :each |
			answer.add!([each.key, each.value])
		};
		answer
	}

	cumulativeCounts { :self |
		let s = self.size / 100.0;
		let n = 0.0;
		self.sortedCounts.collect { :a |
			n := n + a.key;
			(n / s.round(0.1)) -> a.value
		}
	}

	do { :self :aFunction/1 |
		self.valuesAndCounts.associationsDo { :each |
			each.value.timesRepeat {
				aFunction(each.key)
			}
		}
	}

	elementsAndCounts { :self |
		let answer = [];
		self.valuesAndCounts.associationsDo { :each |
			answer.add!([each.key, each.value])
		};
		answer
	}

	includes { :self :anObject |
		self.valuesAndCounts.includesIndex(anObject)
	}

	intersection { :self :operand |
		let answer = self.new;
		self.associations.do { :each |
			let x = each.key;
			let i = each.value;
			let j = operand.occurrencesOf(x);
			let k = i.min(j);
			(k > 0L).ifTrue {
				answer.addWithOccurrences!(x, k)
			}
		};
		answer
	}

	[isEqual, =] { :self :operand |
		operand.isMultiset & {
			self.size = operand.size & {
				self.valuesAndCounts.associationsAllSatisfy { :each |
					operand.occurrencesOf(each.key) = each.value
				}
			}
		}
	}

	isEqualityMultiset { :self |
		self.comparator == =
	}

	isIdentityMultiset { :self |
		self.comparator == ==
	}

	keySort { :self |
		self.sortedElements
	}

	[maximum, max] { :self |
		self.valuesAndCounts.indices.reduce(max/2)
	}

	[minimum, min] { :self |
		self.valuesAndCounts.indices.reduce(min/2)
	}

	occurrencesOf { :self :anObject |
		self.valuesAndCounts.atIfAbsent(anObject) {
			0L
		}
	}

	postCopy { :self |
		self.valuesAndCounts := self.valuesAndCounts.copy
	}

	postCopy { :self |
		self.valuesAndCounts := self.valuesAndCounts.copy
	}

	randomChoice { :self :r :shape |
		let e = self.valuesAndCounts.keys;
		let w = self.valuesAndCounts.values;
		r.randomWeightedChoice(e, w, shape)
	}

	removeAll! { :self |
		self.valuesAndCounts.removeAll!
	}

	removeIfAbsent! { :self :oldObject :whenAbsent/0 |
		self.includes(oldObject).if {
			let count = self.valuesAndCounts[oldObject];
			(count = 1L).if {
				self.valuesAndCounts.removeKey!(oldObject)
			} {
				self.valuesAndCounts[oldObject] := count - 1L
			}
		} {
			whenAbsent()
		};
		oldObject
	}

	size { :self |
		let tally = 0L;
		self.valuesAndCounts.do { :each |
			tally := tally + each
		};
		tally
	}

	sortedCounts { :self :aFunction/2 |
		self
		.valuesAndCounts
		.associationsSwapped
		.sortBy!(aFunction/2)
	}

	sortedCounts { :self |
		self.sortedCounts(succeeds/2)
	}

	sortedElements { :self |
		self
		.valuesAndCounts
		.associations
		.sortByOn!(precedes/2, key/1)
	}

	species { :self |
		{ :unused |
			self.comparator.comparatorToMultiset
		}
	}

	sum { :self |
		self.ifEmpty {
			self.error('sum: empty')
		} {
			let sum = 0L;
			self.valuesAndCounts.withIndexDo { :count :value |
				sum := sum + (value * count)
			};
			sum
		}
	}

	uncheckedAddWithOccurrences! { :self :anObject :anInteger |
		let dictionary = self.valuesAndCounts;
		dictionary.includesIndex(anObject).if {
			dictionary[anObject] := dictionary[anObject] + anInteger
		} {
			dictionary[anObject] := anInteger
		};
		anObject
	}

	valueSort { :self |
		self.associations.sortByOn!(precedes/2, value/1)
	}

}

+@Dictionary {

	[Multiset, dictionaryToMultiset] { :self |
		uncheckedMultiset(self)
	}

	Multiset { :self :operand |
		self.error('Multiset/2: not defined at @Dictionary')
	}

}

+List {

	assocationListToMultiset { :self |
		self.assocationListToDicionary.dictionaryToMultiset
	}

	inferredMultiset { :self |
		self.allTrue(isImmediate/1).if {
			Multiset(self, ==)
		} {
			Multiset(self, =)
		}
	}

	sortedCounts { :self :comparator/2 |
		Multiset(self, comparator/2).sortedCounts
	}

	sortedElements { :self :comparator/2 |
		Multiset(self, comparator/2).sortedElements
	}

}

+Function {

	comparatorToMultiset { :comparator/2 |
		Multiset(
			comparatorToDictionary(comparator/2)
		)
	}

}

+@Collection {

	[Multiset, collectionToMultiset] { :self :comparator/2 |
		self.isDictionary.ifTrue {
			self.error('collectionToMultiset: not defined at @Dictionary')
		};
		let answer = comparatorToMultiset(comparator/2);
		answer.addAll!(self);
		answer
	}

	Multiset { :self |
		Multiset(self, =)
	}

	histogramOf { :self :comparator/2 :aFunction/1 |
		let answer = comparatorToMultiset(comparator/2);
		self.collectInto!(aFunction/1, answer);
		answer
	}

	inferredMultiset { :self |
		self.allTrue(isImmediate/1).if {
			Multiset(self, ==)
		} {
			Multiset(self, =)
		}
	}

}

+List {

	commonest { :self :comparator/2 |
		let byCount = Multiset(self, comparator/2).sortedCounts;
		let count = byCount.first.key;
		byCount.select { :each |
			each.key = count
		}.collect(value/1)
	}

	commonest { :self |
		self.commonest(=)
	}

	counts { :self :comparator/2 |
		Multiset(self, comparator/2).sortedElements
	}

	counts { :self |
		self.counts(=)
	}

	multisetIntersection { :self :comparator/2 |
		self.collect { :x |
			Multiset(x, comparator/2)
		}.reduce(intersection/2)
	}

}

+String {

	counts { :self |
		self.characters.counts
	}

}
