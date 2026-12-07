# Type Definition Syntax

A `Type` definition consists of a name,
an optional `Trait` list,
an opening brace (`{`),
an optional slot name list,
an optional unchecked constructor holder,
zero or more method definitions,
and a closing brace (`}`).

```
>> 'T : [A, B] { | p q | <@Z> f { } [g, h] { } }'
>> .splSimplify
declareType(
	'T',
	false,
	'*UnknownPackage*',
	['@A', '@B'],
	['p', 'q'],
	'@Z'
);
declareMethodList(
	['T'],
	'*UnknownPackage*',
	[
		[['f'], [], 'eyB9', {  }],
		[['g', 'h'], [], 'eyB9', {  }]
	]
);
```

Trait Definition Syntax:

```
>> '@T { f { } [g, h] { } }'
>> .splSimplify
declareTrait(
	'@T',
	'*UnknownPackage*'
);
declareMethodList(
	['@T'],
	'*UnknownPackage*',
	[
		[['f'], [], 'eyB9', {  }],
		[['g', 'h'], [], 'eyB9', {  }]
	]
);
```

Type Extension Syntax:

```
>> '+T { f { } [g, h] { } }'
>> .splSimplify
declareMethodList(
	['T'],
	'*UnknownPackage*',
	[
		[['f'], [], 'eyB9', {  }],
		[['g', 'h'], [], 'eyB9', {  }]
	]
);
```

Trait Extension Syntax:

```
>> '+@T { f { } [g, h] { } }'
>> .splSimplify
declareMethodList(
	['@T'],
	'*UnknownPackage*',
	[
		[['f'], [], 'eyB9', {  }],
		[['g', 'h'], [], 'eyB9', {  }]
	]
);
```

Method Definition Syntax:

```
>> '+[A, @B] { f { } [g, h] { } }'
>> .splSimplify
declareMethodList(
	['A', '@B'],
	'*UnknownPackage*',
	[
		[['f'], [], 'eyB9', {  }],
		[['g', 'h'], [], 'eyB9', {  }]
	]
);
```

A `Type` definition implicitly defines a constructor, a slot initializer and a predicate,
as well as methods to read and write instance variables.

To define a _primitive_ type the name is suffixed with an `!`, as in _Nil!_.

* * *

See also: Trait, Type, :, {, }

Guides: Defining Types, Syntax Guides, Syntax Tokens

Categories: Syntax
