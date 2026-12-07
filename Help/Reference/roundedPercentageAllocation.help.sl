# roundedPercentageAllocation

- _roundedPercentageAllocation(t, [x₁ x₂ …], d)_

Answer a list of numbers that sum to _t_ and are multiples of _d_ and are in proportion to _x_.

Split 100 into proportions of 1/3 and 2/3 to the nearest integer:

```
>>> 100.roundedPercentageAllocation(
>>> 	[1 2] / 3, 1
>>> )
[33 67]

>>> 33 + 67
100
```

Split 100 into proportions of 1/3 and 2/3 to the nearest 1/100:

```
>>> 100.roundedPercentageAllocation(
>>> 	[1 2] / 3, 1 / 100
>>> )
[3333/100 6667/100]

>>> 3333/100 + 6667/100
100/1
```

Floating point variant:

```
>>> 100.0.roundedPercentageAllocation(
>>> 	[1.0 2.0] / 3.0, 0.01
>>> )
[33.33 66.67]

>>> 33.33 + 66.67
100.0
```

Round list of ten random real numbers to nearest integer and also nearest one-hundredth:

```
>>> let f/3 = roundedPercentageAllocation/3;
>>> let r = Sfc32(7382914);
>>> let p = r.randomReal([0.0 1.0], 10L);
>>> let a = f(100L, p, 1L);
>>> let b = f(100L, p, 1/100);
>>> (a, b)
(
	[
		16  7 15  2 17
		 7  5 11 12  8
	],
	[
		15.70 6.65 14.51  2.33 17.95
		 7.24 4.59 10.65 11.94  8.44
	]
)
```

* * *

See also: round, sum

Guides: Rounding Functions

References:
_Mathematica_
[1](https://resources.wolframcloud.com/FunctionRepository/resources/RoundedPercentageAllocation/)
