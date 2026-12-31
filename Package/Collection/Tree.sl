Tree : [Object, New, Copy, Store, Equal, Do, At, Indices] {

	| value subTrees | <@Object>

	[Graph, treeToGraph] { :self |
		let nodeId = 1;
		let vertexLabels = [];
		let labeledTree = self.collect { :each |
			let answer = nodeId -> each;
			nodeId := nodeId + 1;
			vertexLabels.add!(each);
			answer
		};
		let edgeList = [];
		labeledTree.do { :i |
			i.subTrees.collect { :j |
				edgeList.add!(
					DirectedEdge(
						i.value.key,
						j.value.key
					)
				)
			}
		};
		let graph = Graph(edgeList);
		graph.vertexLabels := vertexLabels;
		graph
	}

	[List, treeToList] { :self |
		let subLists = self.subTrees.collect { :each |
			each.isLeaf.if {
				each.value
			} {
				each.List
			}
		};
		self.value.ifNil {
			subLists
		} {
			[self.value] ++ subLists
		}
	}

	addChild { :self :child |
		child.isTree.ifFalse {
			self.error('Tree>>addChild: not tree')
		};
		self.subTrees.add!(child)
	}

	atIfAbsent { :self :index :ifAbsent/0 |
		self.subTrees.atIfAbsent(index, ifAbsent/0)
	}

	collect { :self :aFunction/1 |
		Tree(
			aFunction(self.value),
			self.subTrees.collect { :each |
				each.collect(aFunction/1)
			}
		)
	}

	deepIndices { :self |
		let answer = [];
		self.deepWithIndicesDo { :unused :index |
			answer.add!(index)
		};
		answer
	}

	deepWithIndicesDo { :self :aFunction/2 |
		self.deepWithIndicesDoStartingAt([], aFunction/2)
	}

	deepWithIndicesDoStartingAt { :self :i :aFunction/2 |
		self.subTrees.withIndexDo { :each :j |
			let index = i ++ [j];
			aFunction(each, index);
			each.deepWithIndicesDoStartingAt(index, aFunction/2)
		}
	}

	depth { :self |
		self.depthStartingAt(1)
	}

	depthStartingAt { :self :depth |
		(self.size = 0).if {
			depth
		} {
			self.subTrees.collect { :each |
				each.depthStartingAt(depth + 1)
			}.max
		}
	}

	flatten { :self |
		self.leaves
	}

	graphPlot { :self |
		self.treeToGraph.graphPlot
	}

	includesValue { :self :anObject |
		self.anySatisfy { :each |
			each.value = anObject
		}
	}

	indices { :self |
		1.to(self.size)
	}

	[isBinaryTree, isBinary] { :self |
		self.subTrees.isEmpty | {
			self.subTrees.size = 2L & {
				self.subTrees.allSatisfy(isBinaryTree/1)
			}
		}
	}

	[isEmpty, isLeaf] { :self |
		self.subTrees.isEmpty
	}

	isEqualBy { :self :anObject :aFunction/2 |
		anObject.isTree & {
			aFunction(self.value, anObject.value) & {
				isEqualBy(self.subTrees, anObject.subTrees, aFunction/2)
			}
		}
	}

	leafCount { :self |
		let answer = 0L;
		self.leavesDo { :each |
			answer := answer + 1L
		};
		answer
	}

	leafIndices { :self |
		let answer = [];
		self.deepWithIndicesDo { :each :index |
			each.isLeaf.ifTrue {
				answer.add!(index)
			}
		};
		answer
	}

	leaves { :self |
		let answer = [];
		self.leavesDo { :each |
			answer.add!(each)
		};
		answer
	}

	leavesDo { :self :aFunction/1 |
		self.do { :each |
			each.isLeaf.ifTrue {
				aFunction(each.value)
			}
		}
	}

	levelOrderDo { :self :aFunction/1 |
		self.subTrees.do { :each |
			aFunction(each)
		};
		self.subTrees.do { :each |
			each.levelOrderDo(aFunction/1)
		}
	}

	levelOrderTable { :self |
		let k = self.depth;
		let a = { [] } ! k;
		self.withLevelDo { :x :i |
			a[i + 1].add!(x.value)
		};
		a
	}

	levelOrderValues { :self |
		let answer = [];
		0.to(self.depth - 1).collect { :each |
			answer.addAll!(self.level([each]).collect(value/1))
		};
		answer
	}

	matulaGoebelNumber { :self |
		self.isLeaf.if {
			1
		} {
			self.subTrees.product { :t |
				t.matulaGoebelNumber.prime
			}
		}
	}

	postOrderDo { :self :aFunction/1 |
		self.subTrees.do { :each |
			each.postOrderDo(aFunction/1)
		};
		aFunction(self)
	}

	postOrderValues { :self |
		let answer = [];
		self.postOrderDo { :each |
			answer.add!(each.value)
		};
		answer
	}

	[preOrderDo, do] { :self :aFunction/1 |
		aFunction(self);
		self.subTrees.do { :each |
			each.do(aFunction/1)
		}
	}

	relabelPreOrder { :self |
		self.copy.also(relabelPreOrder!/1)
	}

	relabelPreOrder! { :self |
		self.relabelUsing!(preOrderDo/2)
	}

	relabelUsing! { :self :aFunction/2 |
		let n = 1;
		aFunction(self) { :x |
			x.isEmpty.ifTrue {
				x.value := n;
				n := n + 1
			}
		}
	}

	reverseDo { :self :aFunction/1 |
		self.subTrees.reverseDo { :each |
			each.reverseDo(aFunction/1)
		};
		aFunction(self);
		nil
	}

	size { :self |
		self.subTrees.size
	}

	treePlot { :self |
		self.treeToGraph.treePlot
	}

	values { :self |
		let answer = [];
		self.do { :each |
			answer.add!(each.value)
		};
		answer
	}

	withLevelDo { :self :aFunction/2 :level |
		self.subTrees.do { :each |
			each.withLevelDo(aFunction/2, level + 1);
			aFunction(each, level)
		}
	}

	withLevelDo { :self :aFunction/2 |
		self.withLevelDo(aFunction/2, 1);
		aFunction(self, 0);
		nil
	}

}

+@Object {

	Tree { :value :subTrees |
		uncheckedTree(value, subTrees)
	}

}

+List {

	expressionTree { :self :anObject |
		Tree(
			anObject,
			self.collect { :each |
				each.isList.if {
					each.expressionTree(anObject)
				} {
					Tree(each, [])
				}
			}
		)
	}

	expressionTree { :self |
		self[1].isList.ifTrue {
			self.error('List>>expressionTree: invalid initial item')
		};
		Tree(
			self[1],
			self.allButFirst.collect { :each |
				each.isList.if {
					each.expressionTree
				} {
					Tree(each, [])
				}
			}
		)
	}

}

+Association {

	rulesTree { :self |
		Tree(
			self.key,
			self.value.collect { :each |
				each.isAssociation.if {
					each.rulesTree
				} {
					Tree(each, [])
				}
			}
		)
	}

}

+Integer {

	allBinaryTrees { :n |
		(n = 0).if {
			[Tree(nil, [])]
		} {
			let trees = [];
			0.toDo(n - 1) { :i |
				i.allBinaryTrees.do { :left |
					(n - 1 - i).allBinaryTrees.do { :right |
						trees.add!(
							Tree(nil, [left, right])
						)
					}
				}
			};
			trees
		}
	}

	calkinWilfTree { :n :r |
		n.unfoldTree(r) { :each |
			let [a, b] = [each.numerator, each.denominator];
			[Fraction(a, a + b), Fraction(a + b, b)]
		}
	}

	calkinWilfTree { :n |
		n.calkinWilfTree(1/1)
	}

	completeKaryTree { :n :k |
		let f = { :n :k |
			(n <= 2).if {
				List(k, nil)
			} {
				{ f(n - 1, k) } ! k
			}
		};
		f(n, k).expressionTree(nil)
	}

	fareyTree { :self |
		(self + 1)
		.sternBrocotTree
		.subTrees
		.first
	}

	karyTree { :n :k |
		let t = Tree(nil, []);
		let f = { :l :i |
			t.level([l]).do { :each |
				(
					(i > 0) & {
						each.isLeaf
					}
				).ifTrue {
					let j = i.min(k);
					each.subTrees := { Tree(nil, []) } ! j;
					i := i - j
				}
			};
			(i > 0).ifTrue {
				f(l + 1, i)
			}
		};
		f(0, n - 1);
		t
	}

	keplerTree { :depth |
		depth.unfoldTree(1/1) { :each |
			(each = 1/1).if {
				[1/2]
			} {
				let n = each.numerator;
				let d = each.denominator;
				let z = n + d;
				[Fraction(n, z), Fraction(d, z)]
			}
		}
	}

	matulaGoebelTree { :n |
		let p = n.primeFactors.primePi;
		Tree(n, p.collect(matulaGoebelTree/1))
	}

	sternBrocotTree { :n :r |
		n.unfoldTree(r) { :each |
			each.sternBrocotChildren
		}
	}

	sternBrocotTree { :n |
		n.sternBrocotTree(1/1)
	}

	unfoldTree { :anInteger :anObject :aFunction/1 |
		(anInteger <= 1).if {
			Tree(anObject, [])
		} {
			let children = aFunction(anObject);
			Tree(
				anObject,
				children.collect { :each |
					(anInteger - 1).unfoldTree(each, aFunction/1)
				}
			)
		}
	}

}

+List {

	coprimeTree { :self :depth |
		depth.unfoldTree(self) { :p |
			let [m, n] = p;
			[
				[2 * m - n, m],
				[2 * m + n, m],
				[m + (2 * n), n]
			]
		}
	}

}

+Function {

	nestTree { :aFunction/1 :aTree :depth |
		(depth = 0).if {
			aTree
		} {
			aTree.isLeaf.if {
				Tree(
					aTree.value,
					aFunction(aTree.value).collect { :each |
						Tree(each, [])
					}
				)
			} {
				nestTree(
					aFunction/1,
					Tree(
						aTree.value,
						aTree.subTrees.collect { :each |
							nestTree(aFunction/1, each, 1)
						}
					),
					depth - 1
				)
			}
		}
	}

}

+@RandomNumberGenerator {

	randomTree { :r :n |
		let p = n.iota.fisherYatesShuffle!(r);
		let t = Tree(p.removeFirst!, []);
		let f = { :l :i |
			t.level([l]).do { :each |
				(i > 0).ifTrue {
					let j = r.randomSmallInteger([1, i], []);
					each.subTrees := p.removeFirst!(j).collect { :m | Tree(m, []) };
					i := i - j
				}
			};
			(i > 0).ifTrue {
				f(l + 1, i)
			}
		};
		f(0, n - 1);
		t
	}

}

+@Collection {

	matulaGoebelNumber { :self |
		self.collect(matulaGoebelNumber/1)
	}

	matulaGoebelTree { :self |
		self.collect(matulaGoebelTree/1)
	}

}
