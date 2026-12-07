# digitAt

- _digitAt(n)_

Answer the value of an apparent byte-indexable field in the integer _n_.

At `Integer`:

```
>>> let n = (
>>> 	1L
>>> 	+ (2L << 8L)
>>> 	+ (3L << 16L)
>>> 	+ (4L << 24L)
>>> );
>>> (
>>> 	n,
>>> 	[1L .. 4L].collect { :i |
>>> 		n.digitAt(i)
>>> 	}
>>> )
(
	67305985L,
	[1L 2L 3L 4L]
)

>>> let m = [
>>> 	1146051034025416L
>>> 	9903760998019254L
>>> 	6360895434064385L
>>> ];
>>> let n = (m * (10L ^ [32L 16L 0L])).sum;
>>> 1L:20L.collect { :i |
>>> 	n.digitAt(i)
>>> }
[
	 1  2  3  4  5  6  7  8  9 10
	11 12 13 14 15 16 17 18 19 20
]
```

* * *

See also: digitLength

Guides: Integer Functions
