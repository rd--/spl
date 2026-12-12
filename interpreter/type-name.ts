import { PriorityQueue } from './libraries/scsynth-wasm-builds/lib/ext/PriorityQueue.js';

import { isJsRecord } from './predicates.ts';

type TypeName = string;
type SplObject = object & { _splType: TypeName };

function objectNameByConstructor(anObject: SplObject): TypeName {
	const name = anObject.constructor.name;
	if (name == 'Range') {
		return 'DocumentRange';
	}
	if (name == 'Blob') {
		return 'BinaryLargeObject';
	}
	return name;
}

function splObjectTypeName(anObject: SplObject): TypeName {
	if (anObject instanceof Array) {
		return 'List';
	}
	if (anObject instanceof Map) {
		return 'Map';
	}
	if (anObject instanceof Set) {
		return 'IdentitySet';
	}
	if (anObject instanceof Promise) {
		return 'Promise';
	}
	if (anObject instanceof PriorityQueue) {
		return 'PriorityQueue';
	}
	if (anObject instanceof Uint8Array) {
		return 'ByteArray';
	}
	if (anObject instanceof Float32Array) {
		return 'Float32Array';
	}
	if (anObject instanceof Float64Array) {
		return 'Float64Array';
	}
	if (anObject instanceof Error) {
		return 'Error';
	}
	if (anObject instanceof WeakMap) {
		return 'WeakMap';
	}
	const splType = anObject._splType;
	if (splType !== undefined) {
		return splType;
	}
	if (isJsRecord(anObject)) {
		return 'Record';
	}
	return objectNameByConstructor(anObject);
}

/* This runs slower than the form above, is .constructor.name slow?
function splObjectTypeName(anObject: SplObject): TypeName {
	return anObject instanceof Uint8Array ? 'ByteArray' :
		(anObject._splType ||
			(isRecord(anObject) ? 'Record' : anObject.constructor.name));
}
*/

export function splTypeName(anObject: unknown): TypeName {
	// console.debug(`splTypeName: ${anObject}`);
	if (anObject === null || anObject === undefined) {
		return 'Nil';
	}
	switch (typeof anObject) {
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
			return splObjectTypeName(<SplObject> anObject);
		default:
			throw new Error(`splTypeName: unknown type: "${anObject}"`);
	}
}
