# Loading Libraries

Initially the only methods built-in to the system are:

- `declareMethodList`
- `declareTrait`
- `declareType`
- `loadPackageSequence`
- `readLocalBinaryFile`
- `readLocalPackages`

The interpreter `loadPackageSequence` calls this with at least _Kernel_,
and ordinarily _StandardLibrary_,
as parameters.
These together define the standard environment.

There are separate definitions of `readLocalBinaryFile` and `readLocalPackages` for cli and navigator contexts.

* * *

Guides: Defining Types
