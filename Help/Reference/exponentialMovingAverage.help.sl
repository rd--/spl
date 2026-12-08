# exponentialMovingAverage

- _exponentialMovingAverage([x₁ x₂ …], alpha)_

Answer the gives the exponential moving average of the list _x_ with smoothing constant _α_.
The `size` of the answer is size of _x_.

Control data given by NIST:

```
>>> [
>>> 	52.0 47.0 53.0 49.3 50.1 47.0
>>> 	51.0 50.1 51.2 50.5 49.6 47.6
>>> 	49.9 51.3 47.8 51.2 52.6 52.4
>>> 	53.6 52.1]
>>> ].exponentialMovingAverage(
>>> 	0.3,
>>> 	50.0
>>> );
[
	50.00 50.60 49.52 50.56 50.18
	50.16 49.21 49.75 49.85 50.26
	50.33 50.11 49.36 49.52 50.05
	49.38 49.92 50.73 51.23 51.94
	51.99
]
```

Lists of integers yield rational numbers:

```
>>> [1L .. 9L].exponentialMovingAverage(1/3)
[
	1 4/3 17/9 70/27 275/81 1036/243
	3773/729 13378/2187 46439/6561
]
```

Lists of approximate numbers yield approximate numbers:

```
>>> [1.0 5.0 7.0 3.0 6.0 2.0].exponentialMovingAverage(0.5)
[1.0 3.0 5.0 4.0 5.0 3.5]
```

Exponential moving averages of matrices are matrices:

```
>>> [
>>> 	1 2;
>>> 	2 3;
>>> 	3 4;
>>> 	4 5;
>>> 	5 6;
>>> 	6 7
>>> ].exponentialMovingAverage(0.5)
[
	1 2;
	1.5 2.5;
	2.25 3.25;
	3.125 4.125;
	4.0625 5.0625;
	5.03125 6.03125
]
```

Exponential moving average with a smoothing coefficient of `zero` is a constant:

```
>>> 1:5.exponentialMovingAverage(0)
[1 1 1 1 1]
```

Exponential moving average with a smoothing coefficient of `one` is the original list:

```
>>> 1:5.exponentialMovingAverage(1)
[1 2 3 4 5]
```

Plot NIST data set:

~~~spl svg=A
let a = [
	52.0 47.0 53.0 49.3 50.1 47.0
	51.0 50.1 51.2 50.5 49.6 47.6
	49.9 51.3 47.8 51.2 52.6 52.4
	53.6 52.1
];
let b = a.exponentialMovingAverage(
	0.3,
	50.0
);
[a, b].pointLinePlot
~~~

![](Help/Image/exponentialMovingAverage-A.svg)

* * *

See also: accumulate, mean, movingAverage, movingMap, movingMedian, partition

Guides: Signal Processing Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/ExponentialMovingAverage.html)
[2](https://reference.wolfram.com/language/ref/ExponentialMovingAverage.html),
_NIST_
[1](https://www.itl.nist.gov/div898/handbook/pmc/section3/pmc324.htm),
_W_
[1](https://en.wikipedia.org/wiki/Exponential_smoothing)
