/*

	const defTypedType =
		preinstalledTypedTypes.includes(typeName)
		? ''
		: code.generateTypedType(typeName);

	addMethodToExistingType(
		'String',
		'Kernel',
		['declareType'],
		[
			'typeName',
			'isHostType',
			'packageName',
			'traitNameList',
			'slotNameList',
			'uncheckedConstructorTypeOrTraitName',
		],
		declareType,
		'<primitive: declare type>',
	);
	addMethodToExistingType(
		'String',
		'Kernel',
		['declareTrait'],
		['traitName', 'packageName'],
		declareTrait,
		'<primitive: declare trait>',
	);

*/

function setTypedDispatchFunction(method: Method): void {
	const name = method.information.name;
	const arity = method.information.arity;
	if (arity === 0n) {
		// console.debug('kernel.ts>>generateTypedDispatchFunction: void', [name, arity]);
		globalThis[`_${name}_${arity}`] = sl.slFunction(method.compiledFuntion);
	}
	{
		const dispatchFunction = code.generateTypedDispatchFunction(
			name,
			arity,
			method.information.enumeratedParameterNameList,
		);
		// console.debug('kernel.ts>>generateTypedDispatchFunction', [name, arity]);
		eval?.(`"use strict"; ${dispatchFunction}`);
	}
}

export function setMethodAtTypedType(
	typeName: string,
	method: Method,
): void {
	if (method.information.arity === 0n) {
		return;
	}
	const jsTypeName = `_${typeName}Type`;
	const jsMethodName =
		`_${method.information.name}_${method.information.arity}`;
	const jsType = globalThis[jsTypeName];
	// console.debug('kernel.ts>>setMethodAtTypedType', [jsTypeName, jsMethodName, jsType]);
	const jsTypePrototype = jsType.prototype;
	jsTypePrototype[jsMethodName] = method.compiledFunction;
}

const preinstalledTypedTypes = [
	'Boolean',
	'Nil',
	'Float',
	'Integer',
	'String',
	'Promise',
	'List',
];

// Attach parameter names to function.  Is this necessary?
export function annotateFunction(
	f: SplFunction,
	parameterNameList: string[],
): SplFunction {
	// console.debug(`annotateFunction: ${f} ${parameterNameList}`);
	// f.parameterNameList = parameterNameList;
	return f;
}

/* This runs slower than the kernel form, is .constructor.name slow?
function objectTypeName(anObject: object | SplObject): TypeName {
	return anObject instanceof Uint8Array ? 'ByteArray' :
		(anObject._typeName ||
			(isRecord(anObject) ? 'Record' : anObject.constructor.name));
}
*/
