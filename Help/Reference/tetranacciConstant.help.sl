# tetranacciConstant

- _tetranacciConstant(n)_

Answer _n_ times the tetranacci constant.

The tetranacci constant,
OEIS [A086088](https://oeis.org/A086088):

```
>>> let t = 1.tetranacciConstant;
>>> (t, t + (t ^ -4))
(1.927562, 2)
```

The tetranacci constant is also stored as a named constant with higher precision,
OEIS [A086088](https://oeis.org/A086088):

```
>>> let n = 'TetranacciConstant';
>>> let k = n.namedConstant;
>>> (k, k.scale)
(1.927562, 101)

>> 'TetranacciConstant'
>> .namedConstant
1.927561975482925304261905861736
62216869855425516338472714664703
80096660622978155591498182534618
9065325D
```

The nearest integer to _t^n_,
OEIS [A073817](https://oeis.org/A073817):

```
>>> let t = 1.tetranacciConstant;
>>> (t ^ 6:23).round
[
	51 99 191 367 708 1365 2631
	5071 9775 18842 36319 70007
	134943 260111 501380 966441
	1862875 3590807
]

>>> [1 1 1 1].linearRecurrence([4 1 3 7], 13)
[4 1 3 7 15 26 51 99 191 367 708 1365 2631]
```

Scatter plot of the digits of the tetranacci constant:

~~~spl svg=A
'TetranacciConstant'
.namedConstant
.integerDigits
.scatterPlot
~~~

![](Help/Image/tetranacciConstant-A.svg)

* * *

See also: linearRecurrence, namedConstant, tribonacciConstant

Guides: Mathematical Constants

References:
_Mathematica_
[1](https://mathworld.wolfram.com/TetranacciConstant.html)
