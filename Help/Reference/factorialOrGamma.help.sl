# factorialOrGamma

- _x.!_

Answer the `factorial` of the number _x_ if it is a non-negative integer,
else answer `gamma`.
The operator form is `!`.

At integral `Float` and `Integer`:

```
>>> 9.0.!
362880.0

>>> 25L.!
15511210043330985984000000L
```

At `zero`:

```
>>> 0.0.!
1.0

>>> 0L.!
1L
```

At `Range`:

```
>>> 1L:9L.!
[1 2 6 24 120 720 5040 40320 362880]

>>> (1.0 .. 9.0).!
[1 2 6 24 120 720 5040 40320 362880]
```

Evaluate at real values:

```
>>> 1.5.!
1.32934

>>> (22.0 / 10.0).!
2.42397
```

Plot over a subset of the reals:

~~~spl svg=A
(-5.0 -- 5.0).functionPlot { :x |
	x.!.clip(-10.0, 10.0)
}
~~~

![](Help/Image/factorialOrGamma-A.svg)

Plot the volume of the unit hypersphere as a function of dimension:

~~~spl svg=B
(0.0 -- 25.0).functionPlot { :n |
	1.0.pi ^ (n / 2.0) / (n / 2.0).!
}
~~~

![](Help/Image/factorialOrGamma-B.svg)

* * *

See also: !, factorial, gamma

Guides: Combinatorial Functions, Special Functions
