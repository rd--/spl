/* Meta: Kernel */

[
	/* Builtin */
	'BuiltinMethods' /* List String */

	/* Kernel Traits */
	'Object'
	'Cache'
	'Compare' /* @Object */
	'Copy'
	'Equal'
	'Json'
	'Number' /* @Object */
	'ImplicitFloat'
	'ImplicitInteger'
	'SmallInteger'
	'RandomNumberGenerator' /* @Object */
	'Store' /* @Object */
	'Binary' /* @Cache */
	'BinaryLargeObject' /* @Object List */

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

	'PrimitiveArray' /* ByteArray, Float32Array, Float64Array, List */
	'PrimitiveMap' /* Map, WeakMap */

	'Response' /* BinaryLargeObject */

].loadPackageSequence
