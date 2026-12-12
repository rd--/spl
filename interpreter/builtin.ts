export class _Boolean {
	x: boolean;
	t: string;
	constructor(y: boolean) {
		this.x = y;
		this.t = 'Boolean';
	}
}

export const _true = new _Boolean(true);
export const _fale = new _Boolean(false);

export class _ByteArray {
	x: Uint8Array;
	t: string;
	constructor(y: Uint8Array) {
		this.x = y;
		this.t = 'ByteArray';
	}
	_typeName_0() {
		return byteArrayTypeName;
	}
}

export class _Error {
	x: number;
	t: string;
	constructor(y: number) {
		this.x = y;
		this.t = 'Error';
	}
	_typeName_0() {
		return errorTypeName;
	}
}

export class _Float {
	x: number;
	t: string;
	constructor(y: number) {
		this.x = y;
		this.t = 'Float';
	}
}

export class _Float32Array {
	x: Float32Array;
	t: string;
	constructor(y: Float32Array) {
		this.x = y;
		this.t = 'Float32Array';
	}
}

export class _Float64Array {
	x: Float64Array;
	t: string;
	constructor(y: Float64Array) {
		this.x = y;
		this.t = 'Float64Array';
	}
}

export class _Function {
	x: (...args: any[]) => any;
	t: string;
	constructor(y: (...args: any[]) => any) {
		this.x = y;
		this.t = 'Function';
	}
}

export class _IdentitySet {
	x: Set;
	t: string;
	constructor(y: Set) {
		this.x = y;
		this.t = 'IdentitySet';
	}
}

export class _Integer {
	x: bigint;
	t: string;
	constructor(y: bigint) {
		this.x = y;
		this.t = 'Integer';
	}
}

export class _List {
	x: any[];
	t: string;
	constructor(y: any[]) {
		this.x = y;
		this.t = 'List';
	}
}

export class _Map {
	x: Map<any,any>;
	t: string;
	constructor(y: Map<any,any>) {
		this.x = y;
		this.t = 'Map';
	}
}

export class _Nil {
	x: null;
	t: string;
	constructor(y: null) {
		this.x = y;
		this.t = 'Nil';
	}
}

export const _nil = new _Nil(null);

export class _Promise {
	x: Promise<any>;
	t: string;
	constructor(y: Promise<any>) {
		this.x = y;
		this.t = 'Promise';
	}
}

export class _Record {
	x: object;
	t: string;
	constructor(y: object) {
		this.x = y;
		this.t = 'Record';
	}
}

export class _String {
	x: string;
	t: string;
	constructor(y: string) {
		this.x = y;
		this.t = 'String';
	}
}
