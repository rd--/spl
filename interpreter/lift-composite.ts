/***** Lift Js to Sl value ; Composite ******/

import './builtin-type-constructors.ts'

import * as predicate from './predicates.ts';

export function slFloatList(x: number[]): number[] {
	if (predicate.isJsList(x)) {
		return _List(x.map(_Float));
	}
	throw new Error(`floatList: ${x}`);
}

export function slIntegerList(x: bigint[]): bigint[] {
	if (predicate.isJsList(x)) {
		return _List(x.map(_Integer));
	}
	throw new Error(`integerList: ${x}`);
}

export function slRecordList(
	x: Record<string, unknown>[],
): Record<string, unknown>[] {
	if (predicate.isJsList(x)) {
		return _List(x.map(_Record));
	}
	throw new Error(`stringList: ${x}`);
}

export function slStringList(x: string[]): string[] {
	if (predicate.isJsList(x)) {
		return _List(x.map(_String));
	}
	throw new Error(`stringList: ${x}`);
}
