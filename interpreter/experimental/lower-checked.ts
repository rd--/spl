/***** Lower Sl to Js value ; Checked identity function ******/

export function primitiveValue(x: unknown): unknown {
	if (x === undefined) {
		throw new Error('primitiveValue: undefined?');
	}
	if (x === null) {
		return x;
	}
	if ((x as any)._typeName === undefined) {
		return x;
	}
	throw new Error(
		`primitiveValue: not primitive: ${x}: ${typeof x}, ${(x as any)._typeName}`,
	);
}
