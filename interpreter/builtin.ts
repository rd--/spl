export class _BooleanType {
	primitiveValue: boolean;
	typeName: string;
	constructor(x: boolean) {
		this.primitiveValue = x;
		this.typeName = 'Boolean';
	}
}

export const _true = new _BooleanType(true);
export const _false = new _BooleanType(false);

export class _NilType {
	primitiveValue: null;
	typeName: string;
	constructor(x: null) {
		this.primitiveValue = x;
		this.typeName = 'Nil';
	}
}

export const _nil = new _NilType(null);

/***** Dynamic... *****/

export class _ByteArray {
	primitiveValue: Uint8Array;
	typeName: string;
	constructor(x: Uint8Array) {
		this.primitiveValue = x;
		this.typeName = 'ByteArray';
	}
}

export class _Error {
	primitiveValue: number;
	typeName: string;
	constructor(x: number) {
		this.primitiveValue = x;
		this.typeName = 'Error';
	}
}

export class _Float {
	primitiveValue: number;
	typeName: string;
	constructor(x: number) {
		this.primitiveValue = x;
		this.typeName = 'Float';
	}
}

export class _Float32Array {
	primitiveValue: Float32Array;
	typeName: string;
	constructor(x: Float32Array) {
		this.primitiveValue = x;
		this.typeName = 'Float32Array';
	}
}

export class _Float64Array {
	primitiveValue: Float64Array;
	typeName: string;
	constructor(x: Float64Array) {
		this.primitiveValue = x;
		this.typeName = 'Float64Array';
	}
}

export class _Function {
	primitiveValue: (...args: unknown[]) => unknown;
	typeName: string;
	constructor(x: (...args: unknown[]) => unknown) {
		this.primitiveValue = x;
		this.typeName = 'Function';
	}
}

export class _IdentitySet<T> {
	primitiveValue: Set<T>;
	typeName: string;
	constructor(x: Set<T>) {
		this.primitiveValue = x;
		this.typeName = 'IdentitySet';
	}
}

export class _Integer {
	primitiveValue: bigint;
	typeName: string;
	constructor(x: bigint) {
		this.primitiveValue = x;
		this.typeName = 'Integer';
	}
}

export class _List {
	primitiveValue: unknown[];
	typeName: string;
	constructor(x: unknown[]) {
		this.primitiveValue = x;
		this.typeName = 'List';
	}
}

export class _Map {
	primitiveValue: Map<unknown, unknown>;
	typeName: string;
	constructor(x: Map<unknown, unknown>) {
		this.primitiveValue = x;
		this.typeName = 'Map';
	}
}

export class _Promise {
	primitiveValue: Promise<unknown>;
	typeName: string;
	constructor(x: Promise<unknown>) {
		this.primitiveValue = x;
		this.typeName = 'Promise';
	}
}

export class _Record {
	primitiveValue: object;
	typeName: string;
	constructor(x: object) {
		this.primitiveValue = x;
		this.typeName = 'Record';
	}
}

export class _String {
	primitiveValue: string;
	typeName: string;
	constructor(x: string) {
		this.primitiveValue = x;
		this.typeName = 'String';
	}
}
