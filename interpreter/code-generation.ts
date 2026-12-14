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

export function generateTypedMethod(
	typeName: string,
	methodName: string,
	methodArity: bigint,
): string {
	return `
${typeName}.prototype._{$methodName}_{$methodArity} = ;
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
	new sl.MethodDefinition(
		['new${typeName}'],
		[],
		'<primitive: constructor>',
		function() {
			return {_typeName: '${typeName}', ${nilSlots} };
		}
	)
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
	new sl.MethodDefinition(
		['initializeSlots'],
		${JSON.stringify(['self'].concat(slotNameList))},
		'<primitive: initializer>',
		function(anInstance, ${slotNameList.join(', ')}) {
			${assignSlots};
			return anInstance;
		},
	)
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
	new sl.MethodDefinition(
		['unchecked${typeName}', '${typeName}'],
		${JSON.stringify(slotNameList)},
		'<primitive: unchecked constructor>',
		function(${slotNameList.join(', ')}) {
			return _initializeSlots_${1 + slotNameList.length}(
				_new${typeName}_0(),
				${slotNameList.join(', ')}
			);
		}
	)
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
	new sl.MethodDefinition(
		['is${typeName}'],
		['self'],
		'<primitive: type predicate>',
		function(anObject) { return false; }
	)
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
	new sl.MethodDefinition(
		['is${typeName}'],
		['self'],
		'<primitive: type predicate>',
		function(anInstance) { return true; }
	)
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
	new sl.MethodDefinition(
		['${slotName}'],
		['self'],
		'<primitive: accessor>',
		function(anInstance) { return anInstance.${slotName} }
	)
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
	new sl.MethodDefinition(
		['${slotName}MutateInPlace'],
		['self', 'anObject'],
		'<primitive: mutator>',
		function(anInstance, anObject) {
			anInstance.${slotName} = anObject;
			return anObject;
		}
	)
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
