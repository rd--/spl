/***** Lift Js to Sl value ; Checked identity function ******/

import './declare-builtin.ts';

import * as predicate from './predicates.ts';

export const slTrue = true;
export const slFalse = false;

export function slBoolean(x: boolean): boolean {
	if (predicate.isJsBoolean(x)) {
		return x ? slTrue : slFalse;
	}
	throw new Error(`slBoolean: ${x}`);
}

export function slByteArray(x: Uint8Array): Uint8Array {
	if (predicate.isJsByteArray(x)) {
		return x;
	}
	throw new Error(`slByteArray: ${x}`);
}

export function slError(x: Error): Error {
	if (predicate.isJsError(x)) {
		return x;
	}
	throw new Error(`slError: ${x}`);
}

export function slFloat(x: number): number {
	if (predicate.isJsFloat(x)) {
		return x;
	}
	throw new Error(`slFloat: ${x}`);
}

export function slFloat32Array(x: Float32Array): Float32Array {
	if (predicate.isJsFloat32Array(x)) {
		return x;
	}
	throw new Error(`slFloat32Array: ${x}`);
}

export function slFloat64Array(x: Float64Array): Float64Array {
	if (predicate.isJsFloat64Array(x)) {
		return x;
	}
	throw new Error(`slFloat64Array: ${x}`);
}

type FunctionType = (...args: unknown[]) => unknown;

export function slFunction(x: FunctionType): FunctionType {
	if (predicate.isJsFunction(x)) {
		return x;
	}
	throw new Error(`slFunction: ${x}`);
}

export function slIdentitySet<T>(x: Set<T>): Set<T> {
	if (predicate.isJsSet(x)) {
		return x;
	}
	throw new Error(`slIdentitySet: ${x}`);
}

export function slInteger(x: number | bigint): bigint {
	if (predicate.isJsInteger(x)) {
		return x;
	}
	throw new Error(`slInteger: ${x} (${typeof x})`);
}

export function slList<T>(x: Array<T>): Array<T> {
	if (predicate.isJsList(x)) {
		return x;
	}
	throw new Error(`slList: ${x}`);
}

export function slMap(x: Map<unknown, unknown>): Map<unknown, unknown> {
	if (predicate.isJsMap(x)) {
		return x;
	}
	throw new Error(`slMap: ${x}`);
}

export const slNil = null;

export function slPromise<T>(x: Promise<T>): Promise<T> {
	if (predicate.isJsPromise(x)) {
		return x;
	}
	throw new Error(`slPromise: ${x} ${typeof x}`);
}

export function slRecord(x: Record<string, unknown>): Record<string, unknown> {
	if (predicate.isJsRecord(x)) {
		return x;
	}
	throw new Error(`slRecord: ${x}`);
}

export function slResponse(x: Response): Response {
	if (predicate.isJsResponse(x)) {
		return x;
	}
	throw new Error(`slResponse: ${x}`);
}

export function slString(x: string): string {
	if (predicate.isJsString(x)) {
		return x;
	}
	throw new Error(`slString: ${typeof x}, ${x}`);
}

/****** Export lifting constants and functions to globalThis ******/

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
globalThis._Response = slResponse;
globalThis._String = slString;
