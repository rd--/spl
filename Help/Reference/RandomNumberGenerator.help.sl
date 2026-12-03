# RandomNumberGenerator

`RandomNumberGenerator` is a `Trait`.

```
>>> system
>>> .traitDictionary['@RandomNumberGenerator']
>>> .isTrait
true
```

Types implementing `RandomNumberGenerator`:

```
>>> system
>>> .traitTypes('@RandomNumberGenerator')
>>> .sort!
[
	'LaggedFibonacci'
	'LinearCongruential'
	'MersenneTwister'
	'Sfc32'
	'SplitMix'
	'System'
]
```

The required method is `nextRandomFloat`,
which must provide the next random number in the half-open range `zero` to `one`.

The provided methods are:

- `randomBit`
- `randomBoolean`
- `randomByteArray`
- `randomComplex`
- `randomCycle`
- `randomElement`
- `randomInteger`
- `randomPermutationList`
- `randomPermutation`
- `randomPoint`
- `randomPrime`
- `randomReal`
- `randomSmallInteger`
- `randomSubsequence`
- `randomWeightedChoice`

`RandomNumberGenerator` implements `next` as `nextRandomFloat`:

- _next(r)_ ≡ _nextRandomFloat(r)_

* * *

See also: Iterator, Stream, Sfc32, randomChoice, randomComplex, randomInteger, randomInteger, randomReal, randomWeightedChoice

Guides: Random Number Generators

References:
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/randstream.html),
_Swift_
[1](https://developer.apple.com/documentation/swift/randomnumbergenerator)

Further Reading: L’Ecuyer 2007

Categories: Random
