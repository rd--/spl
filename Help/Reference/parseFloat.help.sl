# parseFloat

- _parseFloat(s, f/0)_

Answer the `Float` represented by the string _s_,
else evaluate _f_ is specified else signal an `error`.

Parse decimal integer with no fractional part:

```
>>> '23'.parseFloat
23.0
```

Parse negative decimal integer with no fractional part:

```
>>> '-23'.parseFloat
-23.0
```

Parse decimal real number:

```
>>> '3.141'.parseFloat
3.141
```

Parse negative decimal real number:

```
>>> '-672.433244'.parseFloat
-672.433244
```

Parse negative zero:

```
>>> '-0'.parseFloat
-0.0
```

Parse scientific notation:

```
>>> '1.0E6'.parseFloat
1.0E6

>>> '-1.0E6'.parseFloat
-1.0E6

>>> '1.0E-6'.parseFloat
1.0E-6

>>> '-1.0E-6'.parseFloat
-1.0E-6

>>> '3.141E3'.parseFloat
3.141E3

>>> '-3.141E3'.parseFloat
-3.141E3
```

Does not parse infinity:

```
>>> 'Infinity'.parseFloat { nil }
nil

>>> {
>>> 	'Infinity'.parseFloat
>>> }.hasError
true
```

Does not parse radix notation,
signals `error` on failure:

```
>>> '2b1001'.parseFloat { nil }
nil

>>> {
>>> 	'2b1001'.parseFloat
>>> }.hasError
true

>>> 2b1001
10b9
```

* * *

See also: Number, parseDecimalInteger, parseFraction, parseInteger, parseSmallInteger, printString, storeString

Guides: Parsing Functions
