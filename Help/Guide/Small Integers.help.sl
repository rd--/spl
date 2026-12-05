# Small Integers

Sᴘʟ has two primitive numeric types, `Integer` and `Float`.

There is no distinct small integer type.

The `Float` type,
an IEEE 754 64-bit double-precision floating-point number,
allows for correct implementation of signed 53-bit small integer math.

The literal syntax for writing `Integer` values:

```
>>> let x = 23L;
>>> (x.isInteger, x.isFloat)
(true, false)
```

The literal syntax for writing integer valued `Float` values:

```
>>> let x = 23.0;
>>> (x.isFloat, x.isInteger, x.isSmallInteger)
(true, false, true)
```

The syntax performs bounds checking,
it is an error to write an integer literal that is not a valid small integer.
`Float` values that are not small integers must be written as real numbers,
with a trailing `.0` suffix,
or as large integers:

```
>>> 2L ^ 53L - 1L
9007199254740991L

>>> SmallInteger(2L ^ 53L - 1L)
9007199254740991.0

>>> 9007199254740992L + 1L
9007199254740993L

>>> 9007199254740992.0 + 1.0
9007199254740992.0
```


Both positive and negative signs are allowed:

```
>>> 2 - -2
4

>>> -2 - +2
-4
```

Non-type predicates:

- `isIeeeInteger`
- `isIntegerValuedNumber`
- `isRealValuedNumber`
- `isSmallIntegerValuedNumber`
- `isSmallInteger`

Assertion:

- `assertIsSmallInteger`

* * *

See also: Float, Integer, isInteger, isSmallInteger

Guides: Number Syntax
