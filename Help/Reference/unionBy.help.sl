# unionBy

- _unionBy(c₁, c₂, f/2)_
- _unionBy([c₁ c₂ …], f/2)_

Answer the set theoretic union of the collections _c₁_ and _c₂_.
Equality is decided by the function _f_.

The binary case at `List`:

```
>>> [1 2 3].unionBy([2 3 4], ==)
[1 2 3 4]

>>> ['a' 'b' 'c'].unionBy(['b' 'c' 'd'], ==)
['a' 'b' 'c' 'd']

>>> [1 1 2 2 3 3].unionBy([2 2 3 3 4 4], ==)
[1 2 3 4]
```

Find divisors that occur in any of 10, 12, and 20:

```
>>> 10.divisors.unionBy(
>>> 	12.divisors.unionBy(
>>> 		20.divisors, ==
>>> 	), ==
>>> )
[1 2 5 10 3 4 6 12 20]

>>> [10 12 20].divisors.unionBy(==)
[1 2 5 10 3 4 6 12 20]
```

* * *

See also: IdentitySet, Set, ++, difference, intersection, union

Categories: Enumerating
