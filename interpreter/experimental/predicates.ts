/****** Sl predicates ******/

export function isSlFloat(x: unknown): x is number {
	return typeof x === 'number';
}

export function isSlInteger(x: unknown): x is bigint {
	return typeof x === 'bigint';
}

export function isSlString(x: unknown): x is string {
	return typeof x === 'string';
}
