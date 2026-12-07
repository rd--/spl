# spl/interpreter

## Builtin Methods

fileio.ts & load.ts each define:

- readLocalPackages
- readLocalBinaryFile (preferences.json)

There are separate definitions for cli and navigator contexts.

kernel.ts:

- loadPackageSequence
- declareType
- declareTrait
- declareMethodList

## Small Integers

To change the interpretation of small integers:

1. interpreter/cli.ts:cacheRewriteFile
2. interpreter/load.ts:packageFileName
3. interpreter/rewrite-spl-to-core.ts:unqualifiedIntegerLiteral
4. Package/Number/Float.sl: @SmallInteger
