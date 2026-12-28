# integerString

- _integerString(x, b=10)_

Answer a string consisting of the base-_b_ digits in the integer-valued number _x_.

```
>>> 23L.integerString
'23'

>>> 23.0.integerString
'23'

>>> 23/1.integerString
'23'
```

Convert to binary,
giving the result as a string:

```
>>> 23.0.integerString(2)
'10111'

>>> 17651L.integerString(2)
'100010011110011'
```

Base sixteen:

```
>>> 255.integerString(16)
'FF'

>>> 16bFF
255

>>> -42.integerString(16)
'-2A'

>>> -16b2A
-42

>> 50L.!.integerString(16)
49EEBC961ED279B02B1EF4F28D1
9A84F5973A1D2C7800000000000
```

Maximum base is thirty-six:

```
>> 50L.!.integerString(36)
4Q7EYP9ZIZMTQT0648TXT
4FM720CC1S00000000000
```

Octal:

```
>>> 8.integerString(8)
'10'

>>> -56.integerString(8)
'-70'
```

Threads over lists:

```
>>> [3.0 23 47L].integerString(3)
['10' '212' '1202']
```

Show a single number in successive bases from 4 to 36,
threads over lists:

```
>>> 20L.!
>>> .integerString(4:36)
[
	'2013003121313302002231000000000'
	'130402040313000221204440000'
	'302523154413030400000000'
	'4233013654405404511500'
	'207033167620255000000'
	'17178403115182870000'
	'2432902008176640000'
	'48A465613446216AA0'
	'111AAA198400000000'
	'386B8C91C4A80CC40'
	'118D2D096B2393A00'
	'5851344680390000'
	'21C3677C82B40000'
	'E7AD44D9FG741B0'
	'68F15HAG59A0000'
	'30G4092E8G5D0I0'
	'19DJ81EDHF40000'
	'FFFD9KD0G5D600'
	'8D5EAI80DA92G0'
	'4J0935I8L806KB'
	'2IEJJ64L000000'
	'1FKAKGF0C74O00'
	'PCM55B5BG8320'
	'G5HC33E5KQ900'
	'AD9MDO45A5K00'
	'6PBPK5PQ5HJEQ'
	'4HA46OK4O0000'
	'32N98H5IOECUF'
	'23GR7FI1B8000'
	'1F4G8HFH5EUI0'
	'10MHICWMA0HE0'
	'P6X99F2RYA00'
	'IHFBS9340000'
]
```

* * *

See also: digitSum, floatString, fromDigits, integerDigits, integerLength, printString, romanNumeral

Guides: Integer Functions, Printing Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/IntegerString.html),
_Python_
[1](https://docs.python.org/3/builtins/functions.html#bin)
[2](https://docs.python.org/3/builtins/functions.html#hex)
[3](https://docs.python.org/3/builtins/functions.html#oct)
