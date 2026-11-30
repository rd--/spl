# Tzpl Perspective

## Basic Syntax

### Comments

Block comments:

```
>>> /* Block comment */ nil
nil
```

### Literals

Integer literals:

```
>>> 42
42.0

>>> 42L
42L

>>> 123_456_789L
123456789L
```

Hexadecimal integer literals:

```
>>> 16bFF
255.0

>>> 16b100
256.0
```

Float literals require a digit on both sides of the decimal point:

```
>>> 3.141
3.141

>>> 0.5
0.5

>>> 2.0
2.0
```

Fraction literals, _n/d_ with no spaces around the solidus:

```
>>> 1/2
1/2

>>> 3/4
3/4

>>> -7/8
-7/8
```

Fractions are automatically reduced:

```
>>> 6/4
3/2
```

A fraction literal can be immediately followed by a solidus,
however this is somewhat ambiguous.
Use spaces for division:

```
>>> 1/2 / 3L
1/6
```

Imaginary literals:

```
>>> 4I
Complex(0, 4)

>>> 1.5I
Complex(0, 1.5)
```

String literals:

```
>>> 'Mikhail Lermontov'
'Mikhail Lermontov'
```

Symbol literals:

```
>> `Mikhail Lermontov`
Mikhail Lermontov
```

Boolean literals:

```
>>> true
true

>>> false
false
```

### Semicolons

Semicolons are required statement separators,
the last statement in a sequence of statements does not have a trailing semicolon:

```
>>> let x = 42;
>>> let y = 10;
>>> x + y
52
```

### Printing Output

`printLine` prints its the `printString` of its argument,
followed by a newline,
and answers nil:

```
>> printString(42.0)
42.0

>> printString('Mikhail Lermontov')
'Mikhail Lermontov'

>> printString(2.5)
2.5
```

## Variables and Constants

### Mutable Bindings

Let declares a mutable variable and initializes it:

```
>>> let x = 42;
>>> let pi = 3.14159;
>>> x * pi
131.94678
```

## Types and the Numeric Tower

### Built-in Types

- `Integer`: large arbitrary precision signed integer
- `Float`: double precision floating point number
- `Boolean`: true or false
- `String`: immutable unicode string
- `Fraction`: rational number
- `Complex`: complex number
- `Nil`: no value

### Numeric Tower

Types promote automatically: Integer → Fraction → Float → Complex

`Fraction` literals:

```
>>> let a = 1/2;
>>> let b = 1/3;
>>> a + b
5/6
```

`Integer` division answers a fraction:

```
>>> 7L / 4L
7/4
```

`Integer` and `Float` operations answer `Float` values:

```
>>> 2L + 3.5
5.5
```

Imaginary literals create complex numbers:

```
>>> 3 + 4I
Complex(3.0, 4.0)
```

## Collection Types

List literals:

```
>>> [1, 2, 3, 4, 5]
[1, 2, 3, 4, 5]

>>> [1.0, 2.0, 3.0]
[1.0, 2.0, 3.0]
```

Nested arrays without inner brackets:

```
>>> [1 2 3; 4; 5 6]
[[1, 2, 3], [4], [5, 6]]

>>> [1 2; 3 4:; 5 6; 7 8]
[[[1, 2], [3, 4]], [[5, 6], [7, 8]]]
```

Tuple literals, heterogeneous, fixed-length:

```
>>> (3, 4)
(3, 4)

>>> (1L, 2.5, 'Lermontov')
>>> .
(1L, 2.5, 'Lermontov')
```

Map literals:

```
>>> ['Lermontov': 1814, 'Akhmatova': 1889]
['Lermontov': 1814, 'Akhmatova': 1889]
```

Set construction:

```
>>> IdentitySet([1, 2, 3])
IdentitySet([1, 2, 3])
```

Access by index:

```
>>> let x = [1, 2, 3, 4];
>>> x[3]
3
```

Indexed assignment:

```
>>> let x = [1, 2, 3, 4];
>>> x[3] := -3;
>>> x
[1, 2, -3, 4]
```

Mutating builtins,
names ending in _!_ mutate their first argument in place,
otherwise equal names without the _!_ answer new values.
The character _!_ is part of the identifier,
_add_ and _add!_ are different functions.
The naming convention is idiomatic but not enforced.

```
>>> let x = [1, 2, 3];
>>> x.add!(4);
>>> x.removeFirst!;
>>> x
[2, 3, 4]
```

## General Numeric Functions

`abs`, `sign`, `min`, `max`, `clamp`, cmp=`compare`, `gcd`, `lcm`

`abs`:

```
>>> -5.abs
5

>>> -3.14.abs
3.14

>>> (3+4I).abs
5
```

`clamp`:

```
>>> 15.clamp(0, 10)
10

>>> -5.clamp(0, 10)
0

>>> 5.clamp(0, 10)
5
```

`gcd`:

```
>>> gcd(12, 8)
4

>>> gcd(7, 13)
1

>>> gcd(0, 5)
5

>>> gcd(-12, 8)
4
```

`lcm`:

```
>>> lcm(4, 6)
12

>>> lcm(7, 13)
91

>>> lcm(0, 5)
0

>>> lcm(-4, 6)
12
```

## Rounding Functions

`floor`, ceil=`ceiling`, `round`, trunc=`truncate`, frac=`fractionalPart`

```
>>> 3.7.floor
3

>>> 3.2.ceiling
4

>>> 2.5.round
3

>>> -3.7.truncate
-3

>>> 3.75.fractionalPart
0.75
```

## Powers & Roots

`sqrt`, cbrt=`cubeRoot`, pow=`power` (`^`), hypot=`hypotenuse`, remainder=`ieeeRemainder`

```
>>> 16.sqrt
4

>>> 27.cubeRoot
3

>>> power(2, 10)
1024

>>> hypotenuse(3, 4)
5

>>> ieeeRemainder(5.5, 2)
-0.5
```

## Exponential & Logarithmic Functions

`exp`, exp2, exp10, expm1, `log`, `log2`, `log10`, log1p

```
>>> 1.0.exp
2.718281828

>>> 1.exp.log
1

>>> 1024.log2
10

>>> 1000.log10
3
```

## Trigonometric Functions

`sin`, `cos`, `tan`, asin=`arcSin`, acos=`arcCos`, atan=`arcTan`, `atan2`, sinpi, cospi, tanpi

```
>>> 0.sin
0

>>> atan2(1, 1)
1/4.pi
```

## Hyperbolic Functions

`sinh`, `cosh`, `tanh`, asinh=`arcSinh`, acosh=`arcCosh`, atanh=`arcTanh`

## Special Functions

`erf`, `erfc`, tgamma=`gamma`, lgamma=`logGamma`

```
>>> 5.0.gamma
4L.!

>>> 0.0.erf
0.0
```

## Float Utilities

copysign=`copySign`, nextafter, isNan=`isNaN`, isInf, `isFinite`, isNormal

```
>>> isNaN(0.0 / 0.0)
true

>>> isFinite(1L / 0L)
false

>>> 42.isFinite
true
```

## Bit Manipulation Functions

Bit counting:
clz=`countLeadingZeroes`, clo, ctz, cto, popCount=`bitCount`

```
>>> 1.countLeadingZeroes(2, 64)
63

>>> 16bFF.bitCount
8
```

Bit rotation:
rotl=`bitRotateLeft`, rotr=`bitRotateRight`

Power-of-two utilities:
bitCeil=`nextPowerOfTwo`, bitFloor=`previousPowerOfTwo`, bitWidth, hasSingleBit

```
>>> 5.nextPowerOfTwo
8

>>> 5.previousPowerOfTwo
4

>>> 8.bitCount = 1
true

>>> 6.bitCount = 1
false
```

## Complex Number Functions

`Complex`

```
>>> Complex(3, 4)
3 + 4I

>>> Complex(1, 0)
1 + 0I
```

`real`, imag=`imaginary`, `abs`, norm=`absSquare`, conj=`conjugate`, `arg`, polar

```
>>> let z = 3+4I;
>>> (
>>> 	z.real,
>>> 	z.imaginary,
>>> 	z.abs,
>>> 	z.absSquare,
>>> 	z.conjugate,
>>> 	z.arg
>>> )
(3, 4, 5, 25, 3-4I, 0.927295)
```

## Fraction Functions

numer=`numerator`, denom=`denominator`

```
>>> numerator(7/2)
7

>>> denominator(7/2)
2

>>> numerator(4/6)
2

>>> denominator(4/6)
3

>>> numerator(6L / -8L)
-3

>>> denominator(6L / -8L)
4

>>> denominator(10/5)
1
```

## String Functions

length=`size`, `min`, `max`, cmp=`compare`, `<`, `=`, `>`:

```
>>> 'hello'.size
5

>>> ''.size
0

>>> minBy('apple', 'banana', <|)
'apple'

>>> minBy('apple', 'banana', |>)
'banana'

>>> compare('apple', 'banana')
-1

>>> 'abc' <| 'abd'
true
```

substring=`copyFromTo`:

```
>>> copyFromTo('hello world', 1, 5)
'hello'

>>> copyFromTo('hello world', 7, 11)
'world'

>>> copyFromTo('abcdef', 3, 5)
'cde'
```

contains=`includesSubstring`:

```
>>> includesSubstring('hello world', 'world')
true

>>> includesSubstring('hello world', 'xyz')
false

>>> includesSubstring('abc', '')
true
```

startsWith=`beginsWith`:

```
>>> beginsWith('hello world', 'hello')
true

>>> beginsWith('hello world', 'world')
false
```

`endsWith`:

```
>>> endsWith('hello world', 'world')
true

>>> endsWith('hello world', 'hello')
false
```

split=`splitOn`:

```
>>> splitOn('a,b,c', ',')
['a', 'b', 'c']

>>> splitOn('one--two--three', '--')
['one', 'two', 'three']

>>> splitOn('hello', '')
['h', 'e', 'l', 'l', 'o']
```

`trim`:

```
>>> trim('  hello  ')
'hello'

>>> trim('  leading')
'leading'

>>> trim('trailing  ')
'trailing'
```

toUpper=`toUpperCase`, toLower=`toLowerCase`

```
>>> toUpperCase('hello')
'HELLO'

>>> toLowerCase('HELLO')
'hello'

>>> toUpperCase('Hello World')
'HELLO WORLD'

>>> toLowerCase('Hello World')
'hello world'
```

replace=`stringReplace`:

```
>>> stringReplace('hello world', 'world' -> 'there')
'hello there'

>>> stringReplace('aabbcc', 'bb' -> 'XX')
'aaXXcc'

>>> stringReplace('abcabc', 'abc' -> 'x')
'xx'
```

indexOf=`indexOfSubstring`, lastIndexOf=`lastIndexOfSubstring`

```
>>> indexOfSubstring('hello world', 'world')
7

>>> indexOfSubstring('hello', 'xyz')
0

>>> lastIndexOfSubstring('abcabc', 'bc')
5

>>> let s = 'key=value';
>>> let i = s.indexOfSubstring('=');
>>> s.copyFromTo(i + 1, s.size)
'value'
```

parseInt=`parseSmallInteger`, parseFloat=`parseNumber`

```
>>> parseSmallInteger('42', 10)
42

>>> parseSmallInteger('-17', 10)
-17

>>> parseSmallInteger('12x', 10, { })
nil

>>> parseSmallInteger(' 12', 10, { })
nil

>>> parseSmallInteger('ff', 16)
255

>>> parseSmallInteger('101', 2)
5

>>> parseNumber('3.5')
3.5

>>> parseNumber('1e3')
1000

>>> parseNumber('nope', { 0 })
0
```

`codePoints`:

```
>>> codePoints('ABC')
[65 66 67]

>>> codePoints('')
[]

>>> codePoints('Z')
[90]

>>> codePoints('\u00e9')
[233]

>>> codePoints('\u20ac')
[8364]

>>> codePoints('hello').take(3)
[104 101 108]
```

`at`:

```
>>> let s = 'hello';
>>> (s[1], s[2], s[4])
('h', 'e', 'l')
```

## String Formatting

fmt=`format`:

```
>>> '% + % = %'.format([1, 2, 3])
'1 + 2 = 3'
```

## Range Functions

length=`size`, toArray=`List`:

```
>>> (1 .. 5).size
5

>>> (1 .. 5).List
[1 2 3 4 5]

>>> (1 .. 5).Stream.next
1
```

## Collection Functions

length=`size`:

```
>>> [1 2 3 4 5].size
5

>>> Stream[1 2 3].size
3
```

`isEmpty`:

```
>>> [].isEmpty
true

>>> [1 2 3].isEmpty
false

>>> (1 .. Infinity).isEmpty
false
```

`take`:

```
>>> [1 2 3 4 5].take(3)
[1 2 3]

>>> Stream[1 2 3 4 5]
>>> .take(3)
>>> .next
1
```

`drop`:

```
>>> [1 2 3 4 5].drop(2)
[3 4 5]

>>> Stream[1 2 3 4 5]
>>> .drop(2)
>>> .next
3
```

`takeWhile`:

```
>>> [1 2 3 4 5].takeWhile { :x | x < 4 }
[1 2 3]
```

`dropWhile`:

```
>>> [1 2 3 4 5].dropWhile { :x | x < 4 }
[4 5]
```

stride=`downsample`:

```
>>> [1 2 3 4 5 6 7].downsample(2)
[1 3 5 7]

>>> [1 2 3 4 5 6 7 8 9].downsample(3)
[1 4 7]
```

repeat=`List`:

```
>>> List(5, 0)
[0 0 0 0 0]

>>> List(3, 3.14)
[3.14 3.14 3.14]

>>> List(2, 'hello')
['hello', 'hello']

>>> List(4, true)
[true true true true]

>>> List(0, 42)
[]
```

map=`collect`:

```
>>> [1 2 3].collect { :x | x * x }
[1 4 9]

>>> [1 2 3].collect { :x | x * 2 }
[2 4 6]

>>> [1 2 3].collect { :x | x + 10 }
[11 12 13]
```

filter=`select`:

```
>>> [1 2 3 4 5].select { :x | x > 2 }
[3 4 5]

>>> [1 2 3 4 5].select { :x | x % 2 = 0 }
[2 4]
```

`enumerate`:

```
>>> ['a' 'b' 'c'].enumerate
[1 'a'; 2 'b'; 3 'c']

>>> [10 20 30].enumerate
[1 10; 2 20; 3 30]
```

fold=`foldLeft`:

```
>>> [1 2 3 4 5].foldLeft(+)
15

>>> ['a' 'b' 'c'].foldLeft(++)
'abc'
```

scan=`foldList`:

```
>>> [1 2 3 4 5].foldList(0, +)
[0 1 3 6 10 15]
```

find=`detectIndex`:

```
>>> [10 20 30 40].detectIndex { :x | x > 25 }
3

>>> [1 2 3].detectIndex { :x | x > 10 }
nil
```

cat=`concatenation`, ordinarily `++`:

```
>>> [1 2 3] ++ [4 5 6]
[1 2 3 4 5 6]

>>> (Stream[1 2] ++ Stream[3 4]).upToEnd
[1 2 3 4]
```

`sum`, `product`, `mean`:

```
>>> [1 2 3 4].sum
10

>>> [1/2 1/3 1/6].sum
1/1

>>> (1 .. 5).product
120

>>> [1 2 6].mean
3
```

`min`, `max`:

```
>>> [3 1 4 1 5].min
1

>>> [3 1 4 1 5].max
5

>>> ['banana' 'apple'].minBy(<|)
'apple'
```

sums=`prefixSum`, products=`prefixProduct`, mins=`runningMin`, maxs=`runningMax`:

```
>>> [1 2 3 4].prefixSum
[1 3 6 10]

>>> [3 1 4 1 5].runningMin
[3 1 1 1 1]

>>> (1 .. Infinity).Stream.prefixSum.next(5)
[1 3 6 10 15]
```

any=`anyTrue`, all=`allTrue`:

```
>>> [1 2 3].anyTrue { :x | x > 2 }
true

>>> [1 2 3].allTrue { :x | x > 2 }
false

>>> [true false].anyTrue
true
```

contains=`includes`:

```
>>> [1 2 3].includes(2)
true

>>> [1 2; 3 4].includes([3 4])
true
```

`clump`:

```
>>> [1 .. 10].clump(3)
[1 2 3; 4 5 6; 7 8 9; 10]
```

toSet=`Set`:

```
>>> [1 2 2 3 1].Set.size
3
```

`fromCodePoints`:

```
>>> [72 105 33].fromCodePoints
'Hi!'

>>> 'héllo'.codePoints.fromCodePoints
'héllo'
```

## Array Functions

`reverse`:

```
>>> [1 2 3 4 5].reverse
[5 4 3 2 1]

>>> [1 2 3].reverse
[3 2 1]
```

push=`addLast`:

```
>>> [1 2 3].addLast(4)
[1 2 3 4]
```

pop=`allButLast`:

```
>>> [1 2 3 4].allButLast
[1 2 3]
```

Indexed assignment (one-indexed):

```
>>> let a = [1 2 3 4 5];
>>> a[1] := 100;
>>> a[5] := 999;
>>> a
[100 2 3 4 999]
```

`at`, `atWrap` and `atAll`:

```
>>> let a = [10 20 30];
>>> (a.at(2), a.atWrap(0), a.atAll([3 1 1]))
(20, 30, [30 10 10])
```

`put!` and `putWrap!`:

```
>>> let a = [1 2 3];
>>> a.put!(2, 99);
>>> a.putWrap!(0, 30);
>>> a
[1 99 30]
```

push! = `addLast!`:

```
>>> let a = [1 2 3];
>>> a.addLast!(4);
>>> a
[1 2 3 4]
```

pop! = `removeLast!`:

```
>>> let a = [1 2 3 4];
>>> let b = a.removeLast!;
>>> (a, b)
([1 2 3], 4)
```

clear! = `removeAll!`:

```
>>> let a = [1 2 3];
>>> a.removeAll!;
>>> a
[]
```

append! = `addAllLast!`:

```
>>> let a = [1 2];
>>> a.addAllLast!([3 4]);
>>> a.addAllLast!(5:6);
>>> a
[1 2 3 4 5 6]
```

`sort`:

```
>>> [3 1 4 1 5 9 2 6].sort
[1 1 2 3 4 5 6 9]

>>> [5 3 1 4 2].sort
[1 2 3 4 5]
```

`copy`:

```
>>> let a = [1 2 3];
>>> let b = a.copy;
>>> a.add!(4);
>>> (a, b)
([1 2 3 4], [1 2 3])
```

## List Functions

head = `first`:

```
>>> [1 2 3].first
1

>>> [42].first
42
```

tail = `allButFirst`:

```
>>> [1 2 3].allButFirst
[2 3]

>>> [42].allButFirst
[]
```

cons = `addFirst`:

```
>>> [1 2 3].addFirst(0)
[0 1 2 3]
```

isNil = `isEmpty`, notNil = `isNotEmpty`:

```
>>> let a = [1 2 3];
>>> let b = [];
>>> (a.isEmpty, a.isNotEmpty, b.isEmpty, b.isNotEmpty)
(false, true, true, false)
```

cyc = `cycle`:

```
>>> [1 2 3].cycle.next(10)
[1 2 3 1 2 3 1 2 3 1]
```

iter = `iterate`:

```
>>> { :x | x * 2 }.iterate(1).next(10)
[1 2 4 8 16 32 64 128 256 512]

>>> { :x | x + 1 }.iterate(0).next(5)
[0 1 2 3 4]
```

## Map Functions

get = `lookup` & subscript syntax:

```
>>> let a = (a: 1, b: 2, c: 3);
>>> (
>>> 	a.lookup('b', nil),
>>> 	a.lookup('z', 99),
>>> 	a['c']
>>> )
(2, 99, 3)
```

getOrElse = `atIfAbsent`:

```
>>> let a = (a: 1, b: 2);
>>> a.atIfAbsent('c') { 3 }
3
```

Indexed assignment:

```
>>> let a = (a: 1);
>>> a['b'] := 2;
>>> a['a'] := 99;
>>> a
(a: 99, b: 2)
```

`put`:

```
>>> (a: 1).put('b', 2)
(a: 1, b: 2)
```

remove = `removeKey`:

```
>>> (a: 1, b: 2).removeKey('b')
(a: 1)
```

remove! = `removeKey!`:

```
>>> let a = (a: 1, b: 2);
>>> a.removeKey!('b');
>>> a
(a: 1)
```

contains = `includesKey`:

```
>>> (a: 1, b: 2).includesKey('b')
true
```

`keys`:

```
>>> (a: 1, b: 2).keys
['a' 'b']
```

`values`:

```
>>> (a: 1, b: 2).values
[1 2]
```

pairs = `associations`:

```
>>> (a: 1, b: 2).associations
['a' -> 1, 'b' -> 2]
```

`merge`:

```
>>> let a = (x: 1, y: 2);
>>> let b = (y: 99, z: 3);
>>> [a, b].merge(last/1)
(x: 1, y: 99, z: 3)
```

## Type Conversions

toInt=`truncate`:

```
>>> truncate(3.7)
3

>>> truncate(-2.9)
-2

>>> truncate(7/2)
3
```

toFloat=`Float`, `real`:

```
>>> Float(5L)
5.0

>>> Float(7/2)
3.5

>>> real(3 + 4I)
3
```

toFraction=`integerToFraction`, or `R`:

```
>>> integerToFraction(5)
5/1

>>> 5.R(1)
5/1
```

toComplex=`realToComplex`, or `J`:

```
>>> realToComplex(5)
5J0

>>> realToComplex(3.14)
3.14J0

>>> realToComplex(7/2)
3.5J0

>>> 5.J(0)
5J0
```

* * *

References:
_Tzpl_
[1](https://lfnoise.github.io/tzpl/Tzopilotl_by_Example.html)
[2](https://lfnoise.github.io/tzpl/Builtin_Functions.html)
