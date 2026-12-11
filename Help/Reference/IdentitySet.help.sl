# IdentitySet

- _IdentitySet(c)_

`IdentitySet` is a `Type` representing a collection of objects without duplicates.
The comparison operator is `==`, not `=`,
i.e. `IdentitySet` is an identity set, not an equality set.

The empty set constructor:

```
>>> IdentitySet()
>>> .size
0
```

Individual items are added using `add!` or `include!`:

```
>>> let a = IdentitySet();
>>> a.add!(1);
>>> a.add!(2);
>>> a.add!(3);
>>> a
IdentitySet[1 2 3]
```

Answer a `IdentitySet` of the elements of the collection _c_.
At `List`:

```
>>> IdentitySet[1 1 2 1 2 3]
>>> .List
[1 2 3]
```

At `Multiset`:

```
>>> Multiset([1 1 2 1 2 3], ==)
>>> .IdentitySet
IdentitySet[1 2 3]
```

At `String`:

```
>>> IdentitySet'abracadabra'
>>> .size
5
```

Lists that compare `=` do not compare `==`,
`IdentitySet` refuses to construct a set with non-immediate values:

```
>>> {
>>> 	IdentitySet[1 1; 1 1]
>>> }.hasError
true
```

Set predicate:

```
>>> IdentitySet()
>>> .isIdentitySet
true

>>> IdentitySet()
>>> .isSet
true
```

Sets are unordered collections,
and have the expected mathematical behavior in relation to scalars:

```
>>> IdentitySet[1 2 3] * 5
IdentitySet[5 10 15]
```

Sequence where each term is the least integer such that adjacent products are distinct,
OEIS [A088177](https://oeis.org/A088177):

~~~spl svg=A oeis=A088177
let t = [1 1];
3.toDo(200) { :n |
	t.add!(1);
	{
		let s = IdentitySet();
		1.toDo(n - 1) { :i |
			s.include!(t[i] * t[i + 1])
		};
		s.size < (n - 1)
	}.whileTrue {
		t[n] := t[n] + 1
	}
};
t.scatterPlot
~~~

![](Help/Image/IdentitySet-A.svg)

Calculate sequence where each term is the least integer such that adjacent products are distinct,
OEIS [A088177](https://oeis.org/A088177) _(a)_,
and hence adjacent products,
OEIS [A088178](https://oeis.org/A088178) _(b)_:

~~~spl svg=B oeis=A088178
let a = [1 1];
let b = [1];
let p = IdentitySet(b);
let x = 1;
250.timesRepeat {
	let i = 1;
	let y = x;
	{
		p.includes(y)
	}.whileTrue {
		i := i + 1;
		y := y + x
	};
	p.add!(y);
	x := i;
	a.add!(x);
	b.add!(y)
};
b.scatterPlot
~~~

![](Help/Image/IdentitySet-B.svg)

* * *

See also: Collection, List, Multiset, add, include, isIdentitySet, isImmediate, nub, unique

Guides: Set Functions

References:
_Smalltalk_
5.7.1.7
5.7.7

Categories: Collection, Type
