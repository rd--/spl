/***** Lift Js to Sl value ; Identity in dispatch table model ; Here includes type checks ******/

import * as predicate from './predicates.ts';

export const slTrue = true; // new sl._Boolean(true)
export const slFalse = false; // new sl._Boolean(false)

export function slBoolean(x: boolean): boolean {
	if (predicate.isJsBoolean(x)) {
		return x ? slTrue : slFalse;
	}
	throw new Error(`slBoolean: ${x}`);
}

export function slByteArray(x: Uint8Array): Uint8Array {
	if (predicate.isJsByteArray(x)) {
		return x; // _ByteArray(x);
	}
	throw new Error(`slByteArray: ${x}`);
}

export function slError(x: Error): Error {
	if (predicate.isJsError(x)) {
		return x; // _Error(x);
	}
	throw new Error(`error: ${x}`);
}

export function slFloat(x: number): number {
	if (predicate.isJsFloat(x)) {
		return x; // _Float(x);
	}
	throw new Error(`float: ${x}`);
}

export function slFloat32Array(x: Float32Array): Float32Array {
	if (predicate.isJsFloat32Array(x)) {
		return x; // _Float32Array(x);
	}
	throw new Error(`float32Array: ${x}`);
}

export function slFloat64Array(x: Float64Array): Float64Array {
	if (predicate.isJsFloat64Array(x)) {
		return x; // _Float64Array(x);
	}
	throw new Error(`float64Array: ${x}`);
}

export function slFloatList(x: number[]): number[] {
	if (predicate.isJsList(x)) {
		return x.map(slFloat); // _List(x.map(_Float));
	}
	throw new Error(`floatList: ${x}`);
}

type FunctionType = (...args: unknown[]) => unknown;

export function slFunction(x: FunctionType): FunctionType {
	if (predicate.isJsFunction(x)) {
		return x; // new _Function(x);
	}
	throw new Error(`procedure: ${x}`);
}

export function slIdentitySet<T>(x: Set<T>): Set<T> {
	if (predicate.isJsSet(x)) {
		return x; // new _IdentitySet(x);
	}
	throw new Error(`identitySet: ${x}`);
}

export function slInteger(x: number | bigint): bigint {
	// console.debug(`integer: ${x} (${typeof x})`);
	/*if (predicate.isJsSmallInteger(x)) {
		return BigInt(x); // _Integer(BigInt(x));
	}*/
	if (predicate.isJsInteger(x)) {
		return x; // _Integer(x);
	}
	throw new Error(`integer: ${x} (${typeof x})`);
}

export function slIntegerList(x: bigint[]): bigint[] {
	if (predicate.isJsList(x)) {
		return x.map(slInteger); // _List(x.map(_Integer));
	}
	throw new Error(`integerList: ${x}`);
}

export function slList<T>(x: Array<T>): Array<T> {
	if (predicate.isJsList(x)) {
		return x; // _List(x);
	}
	throw new Error(`list: ${x}`);
}

export function slMap(x: Map<unknown, unknown>): Map<unknown, unknown> {
	if (predicate.isJsMap(x)) {
		return x; // _Map(x);
	}
	throw new Error(`map: ${x}`);
}

export const slNil = null; // _Nil(null)

export function slPromise<T>(x: Promise<T>): Promise<T> {
	if (predicate.isJsPromise(x)) {
		return x; // _Promise(x);
	}
	throw new Error(`promise: ${x} ${typeof x}`);
}

export function slRecord(x: Record<string, unknown>): Record<string, unknown> {
	if (predicate.isJsRecord(x)) {
		return x; // _Record(x);
	}
	throw new Error(`record: ${x}`);
}

export function slRecordList(
	x: Record<string, unknown>[],
): Record<string, unknown>[] {
	if (predicate.isJsList(x)) {
		return x.map(slRecord); // _List(x.map(_Record));
	}
	throw new Error(`stringList: ${x}`);
}

export function slString(x: string): string {
	if (predicate.isJsString(x)) {
		return x; // _String(x);
	}
	throw new Error(`string: ${typeof x}, ${x}`);
}

export function slStringList(x: string[]): string[] {
	if (predicate.isJsList(x)) {
		return x.map(slString); // _List(x.map(_String));
	}
	throw new Error(`stringList: ${x}`);
}

/****** Export lifting functions to globalThis ******/

declare global {
	var _nil: null;
	var _true: true;
	var _false: false;
	var _ByteArray: (x: Uint8Array) => Uint8Array;
	var _Boolean: (x: boolean) => boolean;
	var _Error: (x: Error) => Error;
	var _Float: (x: number) => number;
	var _Function: (x: FunctionType) => FunctionType;
	var _Integer: (x: bigint) => bigint;
	var _List: (x: Array<unknown>) => Array<unknown>;
	var _Map: (x: Map<unknown, unknown>) => Map<unknown, unknown>;
	var _Promise: (x: Promise<unknown>) => Promise<unknown>;
	var _Record: (x: Record<string, unknown>) => Record<string, unknown>;
	var _String: (x: string) => string;
}

globalThis._nil = slNil;
globalThis._true = slTrue;
globalThis._false = slFalse;
globalThis._ByteArray = slByteArray;
globalThis._Boolean = slBoolean;
globalThis._Error = slError;
globalThis._Float = slFloat;
globalThis._Function = slFunction;
globalThis._Integer = slInteger;
globalThis._List = slList;
globalThis._Map = slMap;
globalThis._Promise = slPromise;
globalThis._Record = slRecord;
globalThis._String = slString;

/***** Lift Js to Sl value ; Infer Sl Type for Json values ; Identity in dispatch table model ******/

export type Json =
	| string
	| number
	| bigint
	| boolean
	| null
	| JsonRecord
	| JsonArray;
export interface JsonRecord extends Record<string, Json> {}
export interface JsonArray extends Array<Json> {}

function recordMap<K extends PropertyKey, V, R>(
	record: Record<K, V>,
	fn: (v: V, k: K) => R,
): Record<K, R> {
	return Object.fromEntries(
		(Object.entries(record) as [K, V][]).map(
			([k, v]) => [k, fn(v, k)],
		),
	) as Record<K, R>;
}

export function slInferType(x: Json, origin: string): Json {
	// console.log(`fromJsonType: ${origin} => ${x}`);
	// console.log(`fromJsonType: ${JSON.stringify(x)}`);
	if (predicate.isJsString(x)) {
		return slString(x);
	}
	if (predicate.isJsFloat(x)) {
		return slFloat(x);
	}
	if (predicate.isJsBoolean(x)) {
		return slBoolean(x);
	}
	if (predicate.isJsInteger(x)) {
		return slInteger(x);
	}
	if (predicate.isJsNil(x)) {
		return slNil;
	}
	if (predicate.isJsList(x)) {
		// console.log(`fromJsonType: list ${JSON.stringify(x)}`);
		return slList(
			x.map(
				(y) => slInferType(y, origin),
			),
		);
	}
	if (predicate.isJsRecord(x)) {
		// console.log(`fromJsonType: record ${JSON.stringify(x)}`);
		return slRecord(
			recordMap(
				x,
				(y) => slInferType(y, origin),
			),
		) as Record<string, Json>;
	}
	throw new Error(`slInferType: ${origin} => ${x} (${typeof x})`);
}

/***** Lift Js to Sl value ; Opaque object (primitive use only) ; Identity in dispatch table model ******/

export function slOpaqueObject(x: unknown, _origin: string): unknown {
	// console.log(`opaqueObject: ${origin} => ${x}`);
	return x;
}

export function opaqueValue<T>(x: T): T {
	return x;
}

/***** Lower Sl to Js value ; Identity in dispatch table model ******/

export function primitiveValue(x: unknown): unknown {
	if (x === null || x._splType === undefined) {
		return x;
	}
	throw new Error(`primitiveValue: not primitive: ${x}: ${typeof x}, ${x._splType}`);
}
