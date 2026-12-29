import { typeName as nontracingTypeName } from './type-name.ts';

type TypeNameTrace = Map<string, bigint>;

export const typeNameTrace: TypeNameTrace = new Map();

declare global {
	var typeNameTrace: TypeNameTrace;
}

globalThis['typeNameTrace'] = typeNameTrace;

export function typeName(x: unknown): string {
	const y = nontracingTypeName(x);
	const k = typeNameTrace.getOrInsert(y, 0n);
	typeNameTrace.set(y, k + 1n);
	return y;
}
