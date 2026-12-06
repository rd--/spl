# product

- _product(c)_
- _product(c, f/1)_

Answer the product of all the elements in the collection _c_.

```
>>> [4 5 6].product
120

>>> [1 2 3 5 7 9].product
1890

>>> [1 2 3 5 7 9].reduce(*)
1890

>>> (1:6 ^ 2).product
518400
```

The product of an empty collection is the `Integer` `one`:

```
>>> [].product
1L
```

Factorial is product of a `Range` from `one` with step size `one`:

```
>>> 9.factorial
1:9.product

>>> 1:9.product
362880
```

There is a closed form for arithmetic series:

```
>>> 1:19.approximateProduct
121645100408832000.0

>>> 1L:19L.product
121645100408832000L

>>> 3:23.approximateProduct
1.2926E22

>>> 3L:23.product
12926008369442488320000L

>>> [5L, 7L .. 31L].product
63966261320836875L

>>> [1, 1.05 .. 2].product
1599.155

>>> [1, 1.05 .. 2].reduce(*)
1599.155

>>> [-3, -1 .. 23].product
948702429675

>>> [-3, -1 .. 23].reduce(*)
948702429675
```

Of fractions,
three tetrachord of Didymus the Musician:

```
>>> [16/15 10/9 9/8].product
4/3

>>> [16/15 25/24 6/5].product
4/3

>>> [32/31 31/30 5/4].product
4/3
```

At a matrix answer the products of the columns:

```
>>> [3 3].iota.product
[28 80 162]

>>> [1 4 7; 2 5 8; 3 6 9]
>>> .collect(product/1)
[28 80 162]
```

Collecting answers the products of the rows:

```
>>> [3 3].iota.collect(product/1)
[6 120 504]

>>> [1 4 7; 2 5 8; 3 6 9].product
[6 120 504]
```

The binary form applies the function _f_ to each element before multiplying:

```
>>> 1:6.product(square/1)
518400
```

Product representation of π:

```
>>> let n = 1E4;
>>> 2 * 1:n.product { :k |
>>> 	let m = 2.0 * k;
>>> 	(4 * (k ^ 2)) / ((m - 1) * (m + 1))
>>> }
3.1415
```

OEIS [A005701](https://oeis.org/A005701):

```
>>> 0:9.collect { :n |
>>> 	(n + [1 2 3 6]).product
>>> } / 12
[3 14 40 90 175 308 504 780 1155 1650]
```

A multiplication magic square, by Sayles in 1913:

```
>>> let m = [
>>> 	18  1 12;
>>> 	4  6  9;
>>> 	3 36  2
>>> ];
>>> (
>>> 	m.collect(product/1),
>>> 	m.transpose.collect(product/1),
>>> 	m.diagonal.product,
>>> 	m.antidiagonal.product
>>> )
([216 216 216], [216 216 216], 216, 216)
```

Plot a function:

~~~spl svg=A
(1.0 -- 50.0).functionPlot { :i |
	let z = 2 + (i * 2.pi / 15).sin;
	(11 / 12) ^ i * z
}
~~~

![](Help/Image/product-A.svg)

Plot the sequence of partial products of the function:

~~~spl svg=B
1:50.collect { :j |
	1:j.collect { :i |
		let z = 2 + (i * 2.pi / 15).sin;
		(11 / 12) ^ i * z
	}.product
}.discretePlot
~~~

![](Help/Image/product-B.svg)

Cumulant expansion numbers,
OEIS [A127671](https://oeis.org/A127671):

~~~spl svg=C oeis=A127671
let c = { :p |
	let s = p.unique(==);
	let k = p.size;
	let j = k - 1;
	let h = s.product { :x |
		p.occurrencesOf(x).!
	};
	let q = p.!.product * h;
	p.sum.! * j.! * (-1 ^ j) / q
};
1:11.collect { :n |
	n.integerPartitions.collect(c/1)
}.catenate.scatterPlot.logScale
~~~

![](Help/Image/product-C.svg)

Number of cubes in multiplicative group modulo _n_,
OEIS [A087692](https://oeis.org/A087692):

~~~spl svg=D oeis=A087692
2:85.collect { :n |
	n.factorInteger.product { :f |
		let [p, k] = f;
		(p = 3).if {
			(k = 1).if {
				2
			} {
				2 * (3 ^ (k - 2))
			}
		} {
			let q = (p - 1) * (p ^ (k - 1));
			(p % 6 = 1).if {
				q / 3
			} {
				q
			}
		}
	}
}.discretePlot
~~~

![](Help/Image/product-D.svg)

The number of recursive divisors of _n_,
OEIS [A282446](https://oeis.org/A282446):

~~~spl svg=E oeis=A282446
let a = Map { :n |
	(n = 1L).if {
		1L
	} {
		n.factorInteger.product { :f |
			let [_, m] = f;
			1L + a[m]
		}
	}
};
a[1L .. 115L]
.scatterPlot
~~~

![](Help/Image/product-E.svg)

Where supported `product` is displayed as Π.

* * *

See also: *, injectInto, reduce, sum

Guides: Collection Functions, Mathematical Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Product.html)
[2](https://reference.wolfram.com/language/ref/Product.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/double.prod.html),
_W_
[1](https://en.wikipedia.org/wiki/Product_(mathematics))
[2](https://en.wikipedia.org/wiki/Empty_product)

Unicode: U+03A0 Π Greek capital letter pi

Categories: Math, Operator
