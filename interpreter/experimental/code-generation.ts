export function generateTypedType(
	typeName: string,
): string {
	// console.debug('code-generation.ts>>generateTypedType', [typeName]);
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
globalThis['_${typeName}Type'] = _${typeName}Type;
globalThis['_${typeName}'] = _${typeName};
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
	return `function ${prefixedName}(${commaSeparated}) {
	return ${receiver}.${prefixedName}.call(null, ${commaSeparated});
}
`;
	*/
	// console.debug('code-generation.ts>>generateTypedDispatchFunction', [name, arity]);
	return `
globalThis['${prefixedName}'] = _Function(
	function(${commaSeparated}) {
		// console.debug('dispatch: ${prefixedName}');
		const method = ${receiver}.${prefixedName};
		if (!method) {
			const receiverString = ${receiver}.toString();
			const receiverTypeName = typeof ${receiver};
			const errorMessage = '${prefixedName}: method not defined: ' + receiverString + '(' + receiverTypeName + ')';
			throw new Error(errorMessage);
		}
		return method.call(null, ${commaSeparated});
	}
);
`;
}
