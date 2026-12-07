# declareType

- _declareType(T, h, p, [t₁, t₂…], [s₁, s₂…], c)_

Declare a `Type` with type name _T_.
_h_ tells if the type is a builtin type.
_p_ is the package name, or by convention _\*UnknownPackage\*_.
_t₁,t₂…_ is a list of the names of the traits _T_ implements.
_s₁,s₂…_ is a list of the names of the slots _T_ has.
_c_ is the name of the type or trait that the _unchecked_ constructor is defined for, or `nil`.

* * *

See also: Trait, Type, declareMethodList, declareTrait

Guides: Reflection Functions, System Functions
