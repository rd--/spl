export function isArray<T>(x: unknown): x is Array<T> {
	return Array.isArray(x);
}

export function isByte(x: number | bigint): boolean {
	return (isInteger(x) || isSmallInteger(x)) &&
		(x >= 0.0) &&
		(x < 256.0);
}

export function isByteArray(x: unknown): x is Uint8Array {
	return x instanceof Uint8Array;
}

export function isFloat(x: unknown): x is number {
	return typeof x === 'number';
}

export function isFunction(x: unknown): x is Function {
	return x instanceof Function;
}

export function isInteger(x: unknown): x is bigint {
	return typeof x === 'bigint';
}

export function isRecord(x: object): boolean {
	const c = x.constructor;
	return c === undefined || c.name === 'Object';
}

export function isSet<T>(x: unknown): x is Set<T> {
	return x instanceof Set;
}

export function isSmallInteger(x: unknown): x is number {
	return isFloat(x) &&
		Number.isSafeInteger(x);
}

export function isString(x: unknown): x is string {
	return typeof x === 'string';
}

// Trait names being with an ampersand (@T)
export function isTraitName(x: string): boolean {
	return x.startsWith('@');
}

/****** Js Predicates ******/

// Is signed 32-bit integer valued float?
export function isJsBitwiseFloat(x: number): boolean {
	return isSmallInteger(x) &&
		(x >= -2_147_483_648.0) &&
		(x <= 2_147_483_648.0);
}

export function isJsBoolean(x: unknown): x is boolean {
	return typeof x === 'boolean';
}

export function isJsByteArray(x: unknown): x is Uint8Array {
	return x instanceof Uint8Array;
}

export function isJsError(x: unknown): x is Error {
	return x instanceof Error;
}

export function isJsFloat(x: unknown): x is number {
	return typeof x === 'number';
}

export function isJsFloat32Array(x: unknown): x is Float32Array {
	return x instanceof Float32Array;
}

export function isJsFloat64Array(x: unknown): x is Float64Array {
	return x instanceof Float64Array;
}

export function isJsFunction(x: unknown): x is Function {
	return x instanceof Function;
}

export function isJsInteger(x: unknown): x is bigint {
	return typeof x === 'bigint';
}

export function isJsList<T>(x: unknown): x is Array<T> {
	return Array.isArray(x);
}

export function isJsMap<K,V>(x: unknown): x is Map<K,V> {
	return x instanceof Map;
}

export function isJsNil(x: unknown): x is null {
	return x === null || x === undefined;
}

export function isJsPromise<T>(x: unknown): x is Promise<T> {
	return x instanceof Promise;
}

export function isJsRecord(x: object): x is object {
	const c = x.constructor;
	return c === undefined || c.name === 'Object';
}

export function isJsSet<T>(x: unknown): x is Set<T> {
	return x instanceof Set;
}

export function isJsSmallInteger(x: unknown): x is number {
	return isJsFloat(x) &&
		Number.isSafeInteger(x);
}

export function isJsString(x: unknown): x is string {
	return typeof x === 'string';
}
