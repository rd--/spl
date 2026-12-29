import * as fileio from './fileio.ts';
import * as kernel from './kernel.ts';
import * as predicate from './predicates.ts';

/****** Boolean ******/

export class _BooleanType {
	primitiveValue: boolean;
	typeName: string;
	constructor(x: boolean) {
		this.primitiveValue = x;
		this.typeName = 'Boolean';
	}
}

export function slBoolean(x) {
	if (predicate.isJsBoolean(x)) {
		return new _BooleanType(x);
	}
	throw new Error(`slBoolean: ${x} ${typeof x}`);
}

globalThis['_BooleanType'] = _BooleanType;
globalThis['_Boolean'] = slBoolean;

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

globalThis['_NilType'] = _NilType;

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

export function slFloat(x: number): _FloatType {
	return new _FloatType(x);
}

globalThis['_FloatType'] = _FloatType;
globalThis['_Float'] = slFloat;

/****** Integer ******/

export class _IntegerType {
	primitiveValue: bigint;
	typeName: string;
	constructor(x: bigint) {
		this.primitiveValue = x;
		this.typeName = 'Integer';
	}
}

export function slInteger(x: bigint): _IntegerType {
	return new _IntegerType(x);
}

globalThis['_IntegerType'] = _IntegerType;
globalThis['_Integer'] = slInteger;

/****** Promise ******/

export class _PromiseType<T> {
	primitiveValue: Promise<T>;
	typeName: string;
	constructor(x: Promise<T>) {
		this.primitiveValue = x;
		this.typeName = 'Nil';
	}
}

export function slPromise(x) {
	if (predicate.isJsPromise(x)) {
		return new _PromiseType(x);
	}
	throw new Error(`slPromise: ${x} ${typeof x}`);
}

globalThis['_PromiseType'] = _PromiseType;
globalThis['_Promise'] = slPromise;

/****** List ******/

export class _ListType<T> {
	primitiveValue: Array<T>;
	typeName: string;
	constructor(x: Array<T>) {
		this.primitiveValue = x;
		this.typeName = 'List';
	}
	_readLocalPackages_1 = slFunction(
		function (qualifiedPackageNameList) {
			console.debug('builtin-typed.ts>>readLocalPackages');
			return slPromise(
				fileio.readLocalPackages(
					qualifiedPackageNameList.primitiveValue.map((y) => y.primitiveValue),
				),
			);
		},
	);
	/*
	_readLocalBinaryFile_1(fileName) {
		return fileio.readLocalBinaryFile(
			fileName.primitiveValue
		);
	}
	*/
	_loadPackageSequence_1 = slFunction(
		function (packageNameList) {
			// console.debug('builtin-typed.ts>>loadPackageSequence');
			kernel.loadPackageSequence(
				packageNameList.primitiveValue.map((y) => y.primitiveValue),
			);
			return _nil;
		},
	);
	_declareMethodList_3 = slFunction(
		function (p1, p2, p3) {
			const p3Unpacked = p3.primitiveValue.map(
				function (x) {
					const [q1, q2, q3, q4] = x.primitiveValue;
					return [
						q1.primitiveValue.map((x) => x.primitiveValue),
						q2.primitiveValue.map((x) => x.primitiveValue),
						q3.primitiveValue,
						q4.primitiveValue,
					];
				},
			);
			// console.debug('builtin-typed.ts>>declareMethodList');
			kernel.declareMethodList(
				p1.primitiveValue.map((y) => y.primitiveValue),
				p2.primitiveValue,
				p3Unpacked,
			);
		},
	);
}

export function slList(x) {
	return new _ListType(x);
}

globalThis['_ListType'] = _ListType;
globalThis['_List'] = slList;

/****** String ******/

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

export function slString(x) {
	return new _StringType(x);
}

globalThis['_StringType'] = _StringType;
globalThis['_String'] = slString;

/****** Function ******/

export class _FunctionType {
	primitiveValue: Function;
	typeName: string;
	constructor(x: Function) {
		this.primitiveValue = x;
		this.typeName = 'Function';
	}
}

export function slFunction(x) {
	return new _FunctionType(x);
}

globalThis['_FunctionType'] = _FunctionType;
globalThis['_Function'] = slFunction;

/****** Built methods ******/

function checkUndefined(x, r, s) {
	// console.debug('checkUndefined', [x, r, s]);
	if (!x) {
		throw new Error(`checkUndefined: '${r.typeName}', '${s}'`);
	}
	return x;
}

globalThis['_loadPackageSequence_1'] = slFunction((p1) =>
	checkUndefined(p1._loadPackageSequence_1, p1, 'loadPackageSequence')
		.primitiveValue.call(null, p1)
);
globalThis['_readLocalPackages_1'] = slFunction((p1) =>
	checkUndefined(p1._readLocalPackages_1, p1, 'readLocalPackages')
		.primitiveValue.call(null, p1)
);
globalThis['_declareMethodList_3'] = slFunction((p1, p2, p3) =>
	checkUndefined(p1._declareMethodList_3, p1, 'declareMethodList')
		.primitiveValue.call(null, p1, p2, p3)
);
globalThis['_declareType_6'] = slFunction((p1, p2, p3, p4, p5, p6) =>
	checkUndefined(p1._declareType_6, p1, 'declareType').primitiveValue.call(
		null,
		p1,
		p2,
		p3,
		p4,
		p5,
		p6,
	)
);
globalThis['_declareTrait_2'] = slFunction((p1, p2) =>
	checkUndefined(p1._declareTrait_2, p1, 'declareTrait').primitiveValue.call(
		null,
		p1,
		p2,
	)
);
