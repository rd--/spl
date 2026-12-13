export function generateTypedType(
	typeName: string,
): string {
	return `
class _${typeName}Type {
	constructor(x) {
		this.primitiveValue = x;
		this.typeName = '${typeName}';
	}
};
function _${typeName}(x) {
	return new _${typeName}Type(x);
}
`;
}

export function generateTypedDispatchFunction(
	name: string,
	arity: bigint,
	parameterNameList: string[],
): string {
	const prefixedName = `_${name}_${arity}`;
	const receiver = parameterNameList[0];
	const commaSeparated = parameterNameList.join(', ');
/*
	return `
function ${prefixedName}(${commaSeparated}) {
	return ${receiver}.${prefixedName}.call(null, ${commaSeparated});
}
`;
*/
	return `
globalThis['${prefixedName}'] = function(${commaSeparated}) {
	const method = ${receiver}.${prefixedName};
	console.log(['${name}', ${arity}, '${commaSeparated}', ${receiver}, method]);
	return method.call(null, ${commaSeparated});
}
`;
}

export function generateNewMethod(
	packageName: string,
	typeName: string,
	slotNameList: string[],
): string {
	const nilSlots = slotNameList.map(
		(slotName) => `${slotName}: null`,
	).join(', ');
	return `
sl.addMethodToExistingType(
	'Void',
	'${packageName}',
	['new${typeName}'],
	[],
	function() {
		return {_typeName: '${typeName}', ${nilSlots} };
	},
	'<primitive: constructor>'
)`;
}

export function generateInitializeSlotsMethod(
	packageName: string,
	typeName: string,
	slotNameList: string[],
): string {
	const assignSlots = slotNameList.map(
		(slotName) => `anInstance.${slotName} = ${slotName}`,
	).join('; ');
	return `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['initializeSlots'],
	${JSON.stringify(['self'].concat(slotNameList))},
	function(anInstance, ${slotNameList.join(', ')}) {
		${assignSlots};
		return anInstance;
	},
	'<primitive: initializer>'
)`;
}

export function generateUncheckedConstructor(
	packageName: string,
	typeName: string,
	slotNameList: string[],
	uncheckedConstructorTypeOrTraitName: string,
): string {
	return `
sl.extendTypeOrTraitWithMethod(
	'${uncheckedConstructorTypeOrTraitName}',
	'${packageName}',
	['unchecked${typeName}', '${typeName}'],
	${JSON.stringify(slotNameList)},
	function(${slotNameList.join(', ')}) {
		return _initializeSlots_${1 + slotNameList.length}(
			_new${typeName}_0(),
			${slotNameList.join(', ')}
		);
	},
	'<primitive: unchecked constructor>'
)`;
}

export function generateFalseTypePredicate(
	packageName: string,
	typeName: string,
): string {
	return `
sl.extendTraitWithMethod(
	'@Object',
	'${packageName}',
	['is${typeName}'],
	['self'],
	function(anObject) { return false; },
	'<primitive: type predicate>'
)`;
}

export function generateTrueTypePredicate(
	packageName: string,
	typeName: string,
): string {
	return `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['is${typeName}'],
	['self'],
	function(anInstance) { return true; },
	'<primitive: type predicate>'
)`;
}

export function generateSlotReader(
	packageName: string,
	typeName: string,
	slotName: string,
): string {
	return `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['${slotName}'],
	['self'],
	function(anInstance) { return anInstance.${slotName} },
	'<primitive: accessor>'
)`;
}

export function generateSlotWriter(
	packageName: string,
	typeName: string,
	slotName: string,
): string {
	return `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['${slotName}MutateInPlace'],
	['self', 'anObject'],
	function(anInstance, anObject) {
		anInstance.${slotName} = anObject;
		return anObject;
	},
	'<primitive: mutator>'
)`;
}

export function generateTraitCopier(
	traitName: string,
	typeName: string,
): string {
	return `
sl.copyTraitMethodsToType(
	'${traitName}',
	'${typeName}'
);`;
}
