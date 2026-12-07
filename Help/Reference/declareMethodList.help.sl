# declareMethodList

- _declareMethodList([t₁, t₂…], p, [m₁, m₂…])_

Declare a set of methods, _m_, at a set of types or traits, _t_.
_p_ is the package name, or by convention _\*UnknownPackage\*_.

Each method _m_ is given as a list _[[n₁, n₂…], [p₁, p₂…], s, f/k]_,
where _n_ is a list of method names (aliases),
_p_ is a list of parameter names,
_s_ is the initial unsimplified source code,
and _f_ is the method definition.

[MethodName[], ParameterNames, MethodSourceCode, Function];

* * *

See also: Trait, Type, declareTrait, declareType

Guides: Reflection Functions, System Functions
