import * as fileio from './fileio.ts';
import * as kernel from './kernel.ts';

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

export class _NilType {
	primitiveValue: null;
	typeName: string;
	constructor(x: null) {
		this.primitiveValue = x;
		this.typeName = 'Nil';
	}
}

export const _nil = new _NilType(null);

export class _ListType {
	primitiveValue: null;
	typeName: string;
	constructor(x: null) {
		this.primitiveValue = x;
		this.typeName = 'List';
	}
	_readLocalPackages_1(qualifiedPackageNameList) {
		return fileio.readLocalPackages(
			qualifiedPackageNameList.primitiveValue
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
		return kernel.loadPackageSequence(
			packageNameList.primitiveValue
		);
	}
	_declareMethodList_3(p1, p2, p3) {
		return kernel.declaredeclareMethodList(
			p1.primitiveValue,
			p2.primitiveValue,
			p3.primitiveValue
		);
	}
}

export function _List(x) { return new _ListType(x); }

globalThis['_ListType'] = _ListType;
globalThis['_List'] = _List;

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

globalThis['_String'] = _String;
