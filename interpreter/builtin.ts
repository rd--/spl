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
