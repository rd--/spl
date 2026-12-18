# spl/interpreter

## Builtin Methods

interpreter/fileio.ts & interpreter/load.ts each define:

- readLocalPackages

There are separate definitions for cli and navigator contexts.

interpreter/kernel.ts defines:

- loadPackageSequence
- declareMethodList

Package/System/BuiltinMethods.sl defines:

- declareType
- declareTrait
