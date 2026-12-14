/* Meta: Kernel */

[
	/* Builtin */
	'BuiltinMethods'

	/* Kernel Traits */
	'Object'
	'Cache'
	'Compare'
	'Copy'
	'Equal'
	'Json'
	'Number'
	'ImplicitFloat'
	'ImplicitInteger'
	'SmallInteger'
	'RandomNumberGenerator'
	'Store'
	'Binary' /* > Cache */

	/* Collection Traits */
	'Add'
	'ArithmeticProgression'
	'At'
	'Do'
	'Collection'
	'Dictionary' /* @Collection */
	'Indices'
	'New'
	'Ordered'
	'Put'
	'Remove'
	'Sequence' /* Float Integer */
	'Set'
	'Unordered'

	/* Kernel Types */
	'Boolean'
	'Error'
	'Meta'
	'Nil'
	'Function'
	'Adverb' /* Function */
	'Promise'
	'Request'
	'Float'
	'Integer'
	'Character'
	'String' /* Character */
	'System'

	/* Collection Types */
	'Association'
	'List'
	'Range'
	'Record'
	'Map' /* Record */
	'WeakMap'

	'Package' /* System, Record */

	'ArrayBuffer'
	'ByteArray'
	'Float32Array'
	'Float64Array'

	'BinaryLargeObject' /* ByteArray, Float64Array */

	'PrimitiveArray' /* ByteArray, Float32Array, Float64Array, List */
	'PrimitiveMap' /* Map, WeakMap */

	'Response'

].loadPackageSequence
