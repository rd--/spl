export class _Boolean {
	x: boolean;
	constructor(y: boolean) {
		this.x = y;
	}
	_typeName_0() {
		return booleanTypeName;
	}
}

export class _ByteArray {
	x: Uint8Array;
	constructor(y: Uint8Array) {
		this.x = y;
	}
	_typeName_0() {
		return byteArrayTypeName;
	}
}

export class _Error {
	x: number;
	constructor(y: number) {
		this.x = y;
	}
	_typeName_0() {
		return errorTypeName;
	}
}

export class _Float {
	x: number;
	constructor(y: number) {
		this.x = y;
	}
	_typeName_0() {
		return floatTypeName;
	}
}

export class _Float32Array {
	x: Float32Array;
	constructor(y: Float32Array) {
		this.x = y;
	}
	_typeName_0() {
		return float32ArrayTypeName;
	}
}

export class _Float64Array {
	x: Float64Array;
	constructor(y: Float64Array) {
		this.x = y;
	}
	_typeName_0() {
		return float64ArrayTypeName;
	}
}

export class _Function {
	x: (...args: any[]) => any;
	constructor(y: (...args: any[]) => any) {
		this.x = y;
	}
	_typeName_0() {
		return functionTypeName;
	}
}

export class _IdentitySet {
	x: Set;
	constructor(y: Set) {
		this.x = y;
	}
	_typeName_0() {
		return identitySetTypeName;
	}
}

export class _Integer {
	x: bigint;
	constructor(y: bigint) {
		this.x = y;
	}
	_typeName_0() {
		return integerTypeName;
	}
}

export class _List {
	x: any[];
	constructor(y: any[]) {
		this.x = y;
	}
	_typeName_0() {
		return listTypeName;
	}
}

export class _Map {
	x: Map<any,any>;
	constructor(y: Map<any,any>) {
		this.x = y;
	}
	_typeName_0() {
		return mapTypeName;
	}
}

export class _Nil {
	x: null;
	constructor(y: null) {
		this.x = y;
	}
	_typeName_0() {
		return nilTypeName;
	}
}

export class _Promise {
	x: Promise<any>;
	constructor(y: Promise<any>) {
		this.x = y;
	}
	_typeName_0() {
		return promiseTypeName;
	}
}

export class _Record {
	x: object;
	constructor(y: object) {
		this.x = y;
	}
	_typeName_0() {
		return recordTypeName;
	}
}

export class _String {
	x: string;
	constructor(y: string) {
		this.x = y;
	}
	_typeName_0() {
		return stringTypeName;
	}
}

export const booleanTypeName = new _String("Boolean");
export const byteArrayTypeName = new _String("ByteArray");
export const errorTypeName = new _String("Error");
export const floatTypeName = new _String("Float");
export const float32ArrayTypeName = new _String("Float32Array");
export const float64ArrayTypeName = new _String("Float64Array");
export const functionTypeName = new _String("Function");
export const identitySetTypeName = new _String("IdentitySet");
export const integerTypeName = new _String("Integer");
export const listTypeName = new _String("List");
export const mapTypeName = new _String("Map");
export const nilTypeName = new _String("Nil");
export const promiseTypeName = new _String("Promise");
export const recordTypeName = new _String("Record");
export const stringTypeName = new _String("String");

export const nilSingleton: _Nil = new _Nil(null);
