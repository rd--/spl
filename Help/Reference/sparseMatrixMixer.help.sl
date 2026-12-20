# sparseMatrixMixer

- _sparseMatrixMixer(n, [i₁ i₂ …], m, z)_

Mixes the input list _i_ to a list of _n_ places according to the sparse matrix _m_.

Each element at _m_ is a triple specifing
an input index,
an output index,
and a gain multiplier,
allowing arbitrary mapping of inputs to outputs.
Outputs are zeroed,
using _z_,
and each matrix element summed in.
If _z_ is elided it is set to _dc(0)_.

Mix both the first and second inputs to the first output at unity gain,
and the third input to the second output double gain,
evaluate symbolically:

```
>> let n = 2;
>> let i = [`a`, `b`, `c`];
>> let m = [1 1 1; 2 1 1; 3 2 2];
>> let z = 0;
>> sparseMatrixMixer(n, i, m, z)
[(+ a b), (* c 2)]
```

Mix the first and third inputs to the first and second outputs at unity gain:

~~~spl syn=A
sparseMatrixMixer(
	2,
	sinOsc([111 333 555], 0) / 11,
	[
		1 1 1;
		3 2 1
	]
)
~~~

Mix the fourth and first inputs to the first and second outputs at -18 and -24 decibels:

~~~spl syn=B
sparseMatrixMixer(
	2,
	sinOsc([111 333 555 777], 0),
	[
		4 1 0.125;
		1 2 0.06
	]
)
~~~

* * *

See also: mix, sum

Guides: Unit Generators
