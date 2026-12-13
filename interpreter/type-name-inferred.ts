import { PriorityQueue } from './libraries/scsynth-wasm-builds/lib/ext/PriorityQueue.js';

import { isJsRecord } from './predicates.ts';

type TypeName = string;
type SplObject = object & { _typeName: TypeName };

function objectTypeNameByConstructor(x: object): TypeName {
	const name = x.constructor.name;
	if (name == 'Range') {
		return 'DocumentRange';
	}
	if (name == 'Blob') {
		return 'BinaryLargeObject';
	}
	return name;
}

function objectTypeName(x: SplObject): TypeName {
	if (x instanceof Array) {
		return 'List';
	}
	if (x instanceof Map) {
		return 'Map';
	}
	if (x instanceof Set) {
		return 'IdentitySet';
	}
	if (x instanceof Promise) {
		return 'Promise';
	}
	if (x instanceof PriorityQueue) {
		return 'PriorityQueue';
	}
	if (x instanceof Uint8Array) {
		return 'ByteArray';
	}
	if (x instanceof Float32Array) {
		return 'Float32Array';
	}
	if (x instanceof Float64Array) {
		return 'Float64Array';
	}
	if (x instanceof Error) {
		return 'Error';
	}
	if (x instanceof WeakMap) {
		return 'WeakMap';
	}
	if (x._typeName !== undefined) {
		return x._typeName;
	}
	if (isJsRecord(x)) {
		return 'Record';
	}
	return objectTypeNameByConstructor(x);
}

/* This runs slower than the form above, is .constructor.name slow?
function objectTypeName(anObject: object | SplObject): TypeName {
	return anObject instanceof Uint8Array ? 'ByteArray' :
		(anObject._typeName ||
			(isRecord(anObject) ? 'Record' : anObject.constructor.name));
}
*/

export function typeName(x: unknown): TypeName {
	// console.debug(`typeName: ${x}`);
	if (x === null || x === undefined) {
		return 'Nil';
	}
	switch (typeof x) {
		case 'boolean':
			return 'Boolean';
		case 'function':
			return 'Function';
		case 'number':
			return 'Float';
		case 'string':
			return 'String';
		case 'bigint':
			return 'Integer';
		case 'object':
			return objectTypeName(<SplObject> x);
		default:
			throw new Error(`typeName: unknown type: "${x}"`);
	}
}
