/***** Lift Js to Sl value ; Infer Sl Type for Json values ; Identity in dispatch table model ******/

import * as predicate from './predicates.ts';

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
		return _String(x);
	}
	if (predicate.isJsFloat(x)) {
		return _Float(x);
	}
	if (predicate.isJsBoolean(x)) {
		return _Boolean(x);
	}
	if (predicate.isJsInteger(x)) {
		return _Integer(x);
	}
	if (predicate.isJsNil(x)) {
		return _nil;
	}
	if (predicate.isJsList(x)) {
		// console.log(`fromJsonType: list ${JSON.stringify(x)}`);
		return _List(
			x.map(
				(y) => slInferType(y, origin),
			),
		);
	}
	if (predicate.isJsRecord(x)) {
		// console.log(`fromJsonType: record ${JSON.stringify(x)}`);
		return _Record(
			recordMap(
				x,
				(y) => slInferType(y, origin),
			),
		) as Record<string, Json>;
	}
	throw new Error(`slInferType: ${origin} => ${x} (${typeof x})`);
}
