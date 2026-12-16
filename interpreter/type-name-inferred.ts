import { PriorityQueue } from './libraries/scsynth-wasm-builds/lib/ext/PriorityQueue.js';

type TypeName = string;
type SplObject = object & { _typeName: TypeName };

function objectTypeNameByConstructor(x: object): TypeName {
	const c = x.constructor;
	if (c === undefined) {
		return 'Record';
	};
	const name = c.name;
	if (name === 'Object') {
		return 'Record';
	}
	if (name == 'Range') {
		return 'DocumentRange';
	}
	if (name == 'Blob') {
		return 'BinaryLargeObject';
	}
	return name;
}

function objectTypeName(x: SplObject): TypeName {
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
	const typeName = x._typeName;
	if (typeName !== undefined) {
		return typeName;
	}
	return objectTypeNameByConstructor(x);
}

export function typeName(x: unknown): TypeName {
	// console.debug(`typeName: ${x}`);
	const y = typeof x;
	if (y === 'boolean') {
		return 'Boolean';
	}
	if (y === 'number') {
		return 'Float';
	}
	if (y === 'string') {
		return 'String';
	}
	if (y === 'bigint') {
		return 'Integer';
	}
	if (y === 'function') {
		return 'Function';
	}
	if (Array.isArray(x)) {
		return 'List';
	}
	if (x === null) {
		return 'Nil';
	}
	if (x === undefined) {
		return 'Nil';
	}
	if (y === 'object') {
		return objectTypeName(<SplObject> x);
	}
	throw new Error(`typeName: unknown type: "${x}"`);
}
