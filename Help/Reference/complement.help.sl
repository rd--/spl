# complement

- _complement(c)_
- _complement(c₁, c₂)_

In the unary case,
answer the complement of the collection _c_.

The `complement` of a `BitSet` is a `BitSet` with each bit having the `bitNot` of the initial set:

```
>>> let b = BitSet([0 2 4 5 7 9 11], 12);
>>> (b.positionVector, b.complement.positionVector)
([0 2 4 5 7 9 11], [1 3 6 8 10])
```

The complement of a `ResidueSet` is the difference to the complete residue set _Z_:

```
>>> [0 2 4 5 7 9 11]
>>> .ResidueSet(12)
>>> .complement
>>> .positionVector
[1 3 6 8 10]
```

The `complement` of a `Graph` is a graph with the same vertices and the complement edge set,
c.f. `graphComplement`:

```
>>> 6.cycleGraph
>>> .complement
>>> .edgeList
[
	1 3; 1 4; 1 5;
	2 4; 2 5; 2 6;
	3 5; 3 6;
	4 6
].edgeList
```

In the binary case,
answer the items in _c₁_ that are not in _c₂_.

Find elements in the first list that are not in the second list:

```
>>> [1 2 3 4 5].complement([1 3 5])
[2 4]
```

Find divisors of 20 that are not also divisors of 12:

```
>>> 20.divisors.complement(12.divisors)
[5 10 20]
```

Find which triples of digits do not occur in the binary decomposition of 12345:

```
>>> [0 1].tuples(3).complement(
>>> 	12345
>>> 	.integerDigits(2)
>>> 	.partition(3, 1)
>>> )
[0 1 0; 1 0 1]
```

Triangle of prime numbers in which the _n_-th row lists all primes _p_ such that _1/p_ has decimal period _n_,
OEIS [A046107](https://oeis.org/A046107),
the period of each entry is given by
OEIS [A046108](https://oeis.org/A046108):

```
>>> let pp = [];
>>> 1:16.collect { :n |
>>> 	let m = 10 ^ n - 1;
>>> 	let f = m.factorInteger.transpose.first;
>>> 	let p = f.complement(pp);
>>> 	pp.includeAll!(p);
>>> 	p
>>> }
[
	3;
	11;
	37;
	101;
	41 271;
	7 13;
	239 4649;
	73 137;
	333667;
	9091;
	21649 513239;
	9901;
	53 79 265371653;
	909091;
	31 2906161;
	17 5882353
]
```

Where supported `complement` is displayed as ∁.

* * *

See also: BitSet, Graph, ResidueSet, graphComplement, intersection, select, symmetricDifference, take, union, uniqueElements

Guides: Set Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Complement.html)
[2](https://mathworld.wolfram.com/ComplementSet.html)
[3](https://mathworld.wolfram.com/GraphComplement.html)
[4](https://mathworld.wolfram.com/SetDifference.html)
[5](https://reference.wolfram.com/language/ref/Complement.html),
_W_
[1](https://en.wikipedia.org/wiki/Bitwise_complement)
[2](https://en.wikipedia.org/wiki/Complement_graph)
[3](https://en.wikipedia.org/wiki/Complement_(set_theory))

Unicode: U+02201 ∁ Complement

Categories: Enumerating, IdentitySet
