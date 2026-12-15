import * as fileio from './fileio.ts';
import * as kernel from './kernel.ts';

/****** Boolean ******/

export class _BooleanType {
	primitiveValue: boolean;
	typeName: string;
	constructor(x: boolean) {
		this.primitiveValue = x;
		this.typeName = 'Boolean';
	}
}

export function _Boolean(x) { return new _BooleanType(x); }
export const _true = new _BooleanType(true);
export const _false = new _BooleanType(false);
globalThis['_true'] = _true;
globalThis['_false'] = _false;

/****** Nil ******/

export class _NilType {
	primitiveValue: null;
	typeName: string;
	constructor(x: null) {
		this.primitiveValue = x;
		this.typeName = 'Nil';
	}
}

export const _nil = new _NilType(null);
globalThis['_nil'] = _nil;

/****** Float ******/

export class _FloatType {
	primitiveValue: number;
	typeName: string;
	constructor(x: number) {
		this.primitiveValue = x;
		this.typeName = 'Float';
	}
}

export function _Float(x: number): _FloatType { return new _FloatType(x); }

globalThis['_FloatType'] = _FloatType;
globalThis['_Float'] = _Float;

/****** Integer ******/

export class _IntegerType {
	primitiveValue: bigint;
	typeName: string;
	constructor(x: bigint) {
		this.primitiveValue = x;
		this.typeName = 'Integer';
	}
}

export function _Integer(x: bigint): _IntegerType { return new _IntegerType(x); }

globalThis['_IntegerType'] = _IntegerType;
globalThis['_Integer'] = _Integer;

/****** Promise ******/

export class _PromiseType<T> {
	primitiveValue: Promise<T>;
	typeName: string;
	constructor(x: Promise<T>) {
		this.primitiveValue = x;
		this.typeName = 'Nil';
	}
}

export function _Promise(x) { return new _PromiseType(x); }

globalThis['_PromiseType'] = _PromiseType;
globalThis['_Promise'] = _Promise;

export class _ListType<T> {
	primitiveValue: Array<T>;
	typeName: string;
	constructor(x: Array<T>) {
		this.primitiveValue = x;
		this.typeName = 'List';
	}
	_readLocalPackages_1(qualifiedPackageNameList) {
		// console.debug('builtin-typed.ts>>readLocalPackages');
		return fileio.readLocalPackages(
			qualifiedPackageNameList.primitiveValue.map((y) => y.primitiveValue)
		);
	}
	/*
	_readLocalBinaryFile_1(fileName) {
		return fileio.readLocalBinaryFile(
			fileName.primitiveValue
		);
	}
	*/
	_loadPackageSequence_1(packageNameList) {
		// console.debug('builtin-typed.ts>>loadPackageSequence');
		return _Promise(
			kernel.loadPackageSequence(
				packageNameList.primitiveValue.map((y) => y.primitiveValue)
			)
		);
	}
	_declareMethodList_3(p1, p2, p3) {
		const p3Unpacked = p3.primitiveValue.map(
			function(x) {
				const [q1, q2, q3, q4] = x.primitiveValue;
				return [
					q1.primitiveValue.map((x) => x.primitiveValue),
					q2.primitiveValue.map((x) => x.primitiveValue),
					q3.primitiveValue,
					q4
				];
			}
		);
		// console.debug('builtin-typed.ts>>declareMethodList');
		return kernel.declareMethodList(
			p1.primitiveValue.map((y) => y.primitiveValue),
			p2.primitiveValue,
			p3Unpacked
		);
	}
}

export function _List(x) { return new _ListType(x); }

globalThis['_ListType'] = _ListType;
globalThis['_List'] = _List;
globalThis['_loadPackageSequence_1'] = (p1) => p1._loadPackageSequence_1.call(null, p1);
globalThis['_readLocalPackages_1'] = (p1) => p1._readLocalPackages_1.call(null, p1);
globalThis['_declareMethodList_3'] = (p1, p2, p3) => p1._declareMethodList_3.call(null, p1, p2, p3);
globalThis['_declareType_6'] = (p1, p2, p3, p4, p5, p6) => p1._declareType_6.call(null, p1, p2, p3, p4, p5, p6);
globalThis['_declareTrait_2'] = (p1, p2) => p1._declareTrait_2.call(null, p1, p2);

export class _StringType {
	primitiveValue: null;
	typeName: string;
	constructor(x: null) {
		this.primitiveValue = x;
		this.typeName = 'String';
	}
	/*_declareType_6(p1, p2, p3, p4, p5, p6) {
		return kernel.declareType(
			p1.primitiveValue,
			p2.primitiveValue,
			p3.primitiveValue,
			p4.primitiveValue,
			p5.primitiveValue,
			p6.primitiveValue
		);
	}
	_declareTrait_2(p1, p2) {
		return kernel.declareTrait(
			p1.primitiveValue,
			p2.primitiveValue
		);
	}*/
}

export function _String(x) { return new _StringType(x); }

globalThis['_StringType'] = _StringType;
globalThis['_String'] = _String;
