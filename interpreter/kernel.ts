// Never use direct eval!
// <https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/eval>

export { MersenneTwister } from './libraries/scsynth-wasm-builds/lib/ext/mersenne-twister.ts';
export { PriorityQueue } from './libraries/scsynth-wasm-builds/lib/ext/PriorityQueue.js';
export { default as Delaunator } from './libraries/scsynth-wasm-builds/lib/ext/delaunator.js';
export { default as earcut } from './libraries/scsynth-wasm-builds/lib/ext/earcut.js';
export {
	parse as parseIni,
	stringify as encodeIni,
} from './libraries/scsynth-wasm-builds/lib/ext/ini.js';

import { PriorityQueue } from './libraries/scsynth-wasm-builds/lib/ext/PriorityQueue.js';

import * as evaluate from './evaluate.ts';
import * as predicate from './predicates.ts';
import * as rewrite from './rewrite-shared.ts';

export { slGrammar, slParse, slSemantics } from './grammar.ts';

type Arity = bigint;
type PackageName = string;
type TypeName = string;
type TraitName = string; // Qualified (@T)
type TypeOrTraitName = string;
type MethodName = string;
type ParameterNames = string[];
type QualifiedMethodName = string; // i.e. MethodName/Arity
type MethodSourceCode = string;
type Base64EncodedMethodSourceCode = string;
type MethodOrigin = Trait | Type;
type SplObject = object & { _splType: TypeName };
type SplFunction = (...args: never) => unknown;
type ArbitraryFunction = (...args: any[]) => any;
type MethodDefinition = [MethodName[], ParameterNames, Base64EncodedMethodSourceCode, Function];

type QualifiedMethodDictionary = Map<QualifiedMethodName, Method>;
type TraitDictionary = Map<TraitName, Trait>;
type TypeDictionary = Map<TypeName, Type>;

type ByTypeMethodDictionary = Map<TypeName, Method>;
type ByArityMethodDictionary = Map<Arity, ByTypeMethodDictionary>;
type MethodDictionary = Map<MethodName, ByArityMethodDictionary>;

function objectNameByConstructor(anObject: SplObject): TypeName {
	const name = anObject.constructor.name;
	if (name == 'Range') {
		return 'DocumentRange';
	}
	if (name == 'Blob') {
		return 'BinaryLargeObject';
	}
	return name;
}

function splObjectTypeName(anObject: SplObject): TypeName {
	if (anObject instanceof Array) {
		return 'List';
	}
	if (anObject instanceof Map) {
		return 'Map';
	}
	if (anObject instanceof Set) {
		return 'IdentitySet';
	}
	if (anObject instanceof Promise) {
		return 'Promise';
	}
	if (anObject instanceof PriorityQueue) {
		return 'PriorityQueue';
	}
	if (anObject instanceof Uint8Array) {
		return 'ByteArray'; /* Rename */
	}
	if (anObject instanceof Float32Array) {
		return 'Float32Array';
	}
	if (anObject instanceof Float64Array) {
		return 'Float64Array';
	}
	if (anObject instanceof Error) {
		return 'Error';
	}
	if (anObject instanceof WeakMap) {
		return 'WeakMap';
	}
	const splType = anObject._splType;
	if (splType !== undefined) {
		return splType;
	}
	if (predicate.isJsRecord(anObject)) {
		return 'Record';
	}
	return objectNameByConstructor(anObject);
}

/* This runs slower than the form above, is .constructor.name slow?
function splObjectTypeName(anObject: SplObject): TypeName {
	return anObject instanceof Uint8Array ? 'ByteArray' :
		(anObject._splType ||
			(isRecord(anObject) ? 'Record' : anObject.constructor.name));
}
*/

export function splTypeName(anObject: unknown): TypeName {
	// console.debug(`splTypeName: ${anObject}`);
	if (anObject === null || anObject === undefined) {
		return 'Nil';
	}
	switch (typeof anObject) {
		case 'boolean':
			return 'Boolean';
		case 'function':
			return 'Function';
		case 'number':
			return 'Float';
		case 'string':
			return 'String';
		case 'bigint':
			return 'Integer';
		case 'object':
			return splObjectTypeName(<SplObject> anObject);
		default:
			throw new Error(`splTypeName: unknown type: "${anObject}"`);
	}
}

export class MethodInformation {
	name: MethodName;
	packageName: PackageName;
	parameterNames: ParameterNames;
	sourceCode: MethodSourceCode;
	origin: MethodOrigin;
	arity: Arity;
	constructor(
		name: MethodName,
		packageName: PackageName,
		parameterNames: ParameterNames,
		sourceCode: MethodSourceCode,
		origin: MethodOrigin,
	) {
		this.name = name;
		this.packageName = packageName;
		this.parameterNames = parameterNames;
		this.sourceCode = sourceCode;
		this.origin = origin;
		this.arity = BigInt(parameterNames.length); // derived
	}
	qualifiedName() {
		// console.debug(`MethodInformation>>qualifiedName: ${this.name}, ${this.arity}`);
		return `${this.name}/${this.arity}`;
	}
}

export class Method {
	compiledFunction: Function;
	information: MethodInformation;
	constructor(compiledFunction: Function, information: MethodInformation) {
		this.compiledFunction = compiledFunction;
		this.information = information;
	}
	qualifiedName() {
		return this.information.qualifiedName();
	}
}

export class Trait {
	name: TraitName;
	packageName: PackageName;
	methodDictionary: QualifiedMethodDictionary;
	constructor(name: TraitName, packageName: PackageName) {
		this.name = name;
		this.packageName = packageName;
		this.methodDictionary = new Map();
	}
}

export class Type {
	name: TypeName;
	packageName: PackageName;
	traitNameArray: TraitName[];
	slotNameArray: string[];
	methodDictionary: QualifiedMethodDictionary;
	constructor(
		name: TypeName,
		packageName: PackageName,
		traitNameArray: TraitName[],
		slotNameArray: string[],
		methodDictionary: QualifiedMethodDictionary,
	) {
		this.name = name;
		this.packageName = packageName;
		this.traitNameArray = traitNameArray;
		this.slotNameArray = slotNameArray;
		this.methodDictionary = methodDictionary;
	}
}

/* NB. "package" is a reserved word
CF. https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Lexical_grammar */
export class Package {
	category: string;
	name: string;
	requires: string[];
	url: string;
	text: string;
	preCompiled: boolean;
	isLoaded: boolean;
	constructor(
		category: string,
		name: string,
		requires: string[],
		url: string,
		text: string,
		preCompiled: boolean,
		isLoaded: boolean,
	) {
		this.category = category;
		this.name = name;
		this.requires = requires;
		this.url = url;
		this.text = text;
		this.preCompiled = preCompiled;
		this.isLoaded = isLoaded;
	}
}

export function parsePackageRequires(text: string): string[] {
	const firstLine = text.split('\n', 1)[0];
	const packageNames = firstLine.match(/Requires: (.*)\*\//);
	if (packageNames == null) {
		return [];
	}
	return packageNames[1].trim().split(' ');
}

function evaluatePackage(pkg: Package): unknown {
	// console.debug(`evaluatePackage: ${pkg.name}, ${pkg.url}, ${pkg.preCompiled}`);
	if (pkg.preCompiled) {
		try {
			// console.debug(`evaluatePackage: preCompiled: ${pkg.text}`);
			// Never use direct eval!
			return eval?.(`"use strict"; ${pkg.text}`);
		} catch (err) {
			throw new Error(`Error loading package: ${pkg.name} ${err}`);
		}
	}
	return evaluate.evaluateFor(pkg.name, pkg.text);
}

async function evaluatePackageArrayInSequence(pkgArray: Package[]) {
	// console.debug(`evaluatePackageArrayInSequence: '${pkgArray}'`);
	for (const pkg of pkgArray) {
		await evaluatePackage(pkg);
	}
}

// Required if methods are added before type definition.
// This should all be cleared up.
// Void is not an ordinary type, it names the place in the method table for no-argument functions.
const preinstalledTypes = ['List', 'Float', 'Integer', 'String', 'Void'];

export class System {
	methodDictionary: MethodDictionary;
	traitDictionary: Map<TraitName, Trait>;
	typeDictionary: Map<TypeName, Type>;
	packageDictionary: Map<PackageName, Package>;
	window: Window;
	cache: Map<string, unknown>;
	constructor() {
		this.methodDictionary = new Map();
		this.traitDictionary = new Map();
		this.typeDictionary = new Map(preinstalledTypes.map(function (each) {
			return [each, new Type(each, 'Kernel', [], [], new Map())];
		}));
		this.window = globalThis; // ech...
		this.packageDictionary = new Map();
		this.cache = new Map();
	}
}

export const system: System = new System();

function traitExists(traitName: TraitName): boolean {
	return system.traitDictionary.has(traitName);
}

function getTrait(traitName: TraitName): Trait {
	if (!traitExists(traitName)) {
		throw new Error(`getTrait: does not exist: ${traitName}`);
	}
	return system.traitDictionary.get(traitName)!;
}

export function declareTrait(traitName: TraitName, packageName: PackageName): void {
	if (traitExists(traitName)) {
		throw new Error(`declareTrait: trait exists: ${traitName}`);
	}
	system.traitDictionary.set(
		traitName,
		new Trait(traitName, packageName)
	);
}

function typeExists(typeName: TypeName): boolean {
	return system.typeDictionary.has(typeName);
}

function getType(typeName: TypeName): Type {
	if (!typeExists(typeName)) {
		throw new Error(`getType: does not exist: ${typeName}`);
	}
	return system.typeDictionary.get(typeName)!;
}

function methodExists(methodName: MethodName): boolean {
	return system.methodDictionary.has(methodName);
}

// CF. rewrite/makeMethodList
export function addMethodToExistingTrait(
	traitName: TraitName,
	packageName: PackageName,
	methodNameList: MethodName[],
	parameterNames: ParameterNames,
	compiledFunction: Function,
	sourceCode: MethodSourceCode,
): Method[] {
	// console.debug(`addMethodToExistingTrait: ${traitName}, ${packageName}, ${methodNameList}, ${parameterNames}`);
	if (!traitExists(traitName)) {
		throw new Error(
			`addMethodToExistingTrait: trait does not exist: ${traitName}, ${methodNameList}, ${parameterNames.length}`,
		);
	}
	const trait = getTrait(traitName);
	const methodList = methodNameList.map(
		(methodName) =>
			new Method(
				compiledFunction,
				new MethodInformation(
					methodName,
					packageName,
					parameterNames,
					sourceCode,
					trait,
				),
			),
	);
	methodList.forEach(
		(method) =>
			trait.methodDictionary.set(
				method.qualifiedName(),
				method,
			),
	);
	return methodList;
}

// addMethodFor decides if the trait method is copied or not.
export function copyTraitMethodsToType(
	traitName: TraitName,
	typeName: TypeName,
): void {
	// console.debug(`copyTraitMethodsToType: ${traitName}, ${typeName}`);
	if (!traitExists(traitName)) {
		throw new Error(
			`copyTraitMethodsToType: trait does not exist: ${traitName}`,
		);
	}
	if (!typeExists(typeName)) {
		throw new Error(
			`copyTraitMethodsToType: type does not exist: ${typeName}`,
		);
	}
	const trait = getTrait(traitName);
	const methodDictionary = trait.methodDictionary;
	for (const [_unusedName, method] of methodDictionary) {
		// console.debug(`copyTraitMethodsToType: ${name}, ${method.information.arity}`);
		addMethodFor(typeName, method, true);
	}
}

// List of names of types that implement named trait.
export function typesImplementingTrait(traitName: TraitName): TypeName[] {
	const answer = [];
	for (const [typeName, typeValue] of system.typeDictionary) {
		if (typeValue.traitNameArray.includes(traitName)) {
			answer.push(typeName);
		}
	}
	return answer;
}

// Attach argument names to function
export function annotateFunction(
	f: SplFunction,
	argumentNames: string[],
): SplFunction {
	// console.debug(`annotateFunction: ${f} ${argumentNames}`);
	f.argumentNames = argumentNames;
	return f;
}

// CF. rewrite/makeMethodList
export function extendTraitWithMethod(
	traitName: TraitName,
	packageName: PackageName,
	methodNameList: MethodName[],
	parameterNames: ParameterNames,
	compiledFunction: Function,
	sourceCode: MethodSourceCode,
): Method[] {
	const methodList = addMethodToExistingTrait(
		traitName,
		packageName,
		methodNameList,
		parameterNames,
		compiledFunction,
		sourceCode,
	);
	typesImplementingTrait(traitName).forEach(
		(typeName) =>
			methodList.forEach(
				(method) => addMethodFor(typeName, method, true),
			),
	);
	return methodList;
}

// CF. rewrite/makeMethodList
export function extendTypeOrTraitWithMethod(
	typeOrTraitName: TypeOrTraitName,
	packageName: PackageName,
	methodNameList: MethodName[],
	parameterNames: ParameterNames,
	compiledFunction: Function,
	sourceCode: MethodSourceCode,
): Method[] {
	// console.debug('extendTypeOrTraitWithMethod', [typeOrTraitName, packageName, methodNameList, parameterNames]);
	const builderFunction = predicate.isTraitName(typeOrTraitName)
		? extendTraitWithMethod
		: addMethodToExistingType;
	return builderFunction(
		typeOrTraitName,
		packageName,
		methodNameList,
		parameterNames,
		compiledFunction,
		sourceCode,
	);
}

// Only for Ugen>>adaptToNumberAndApply.
export function lookupGeneric(
	methodName: MethodName,
	methodArity: Arity,
	receiverType: TypeName,
): Method {
	const byArity = system.methodDictionary.get(methodName)!;
	const byType = byArity.get(methodArity)!;
	return byType.get(receiverType)!;
}

// Only for Ugen>>adaptToNumberAndApply.
export function nameWithoutArity(methodName: MethodName) {
	return methodName.split('/')[0];
}

// Only for Ugen>>adaptToNumberAndApply.
export function applyGenericAt(
	methodName: MethodName,
	parameterArray: unknown[],
	receiverType: TypeName,
) {
	// console.debug(`applyGenericAt: ${methodName}, ${parameterArray.length}, ${receiverType}`);
	const genericMethod = lookupGeneric(
		methodName,
		BigInt(parameterArray.length),
		receiverType,
	);
	if (!genericMethod) {
		throw new Error(`applyGenericAt: ${methodName}: lookup failed`);
	}
	return genericMethod.compiledFunction.apply(null, parameterArray);
}

// The typeTable for zero arity methods always has exactly one entry, for Void.
// NB. methodName is for error reporting only.
export function dispatchVoid(
	methodName: string,
	typeTable: ByTypeMethodDictionary,
) {
	// console.debug(`dispatchVoid: ${methodName}, ${typeTable.size}`);
	const voidMethod = typeTable.get('Void');
	if (!voidMethod) {
		throw new Error(`dispatchVoid: ${methodName}: method lookup failed`);
	}
	return voidMethod.compiledFunction.apply(null, []);
}

// NB. methodName is for error reporting only.
export function dispatchByType(
	methodName: string,
	typeTable: ByTypeMethodDictionary,
	parameterArray: unknown[],
) {
	const receiver = parameterArray[0];
	const receiverType = splTypeName(receiver);
	// console.debug(`dispatchByType: ${methodName}, ${typeTable.size}, ${parameterArray.length}, ${receiverType}`);
	const typeMethod = typeTable.get(receiverType);
	if (!typeMethod) {
		const arity = BigInt(parameterArray.length);
		const qualifiedName = `${methodName}/${arity}`;
		throw new Error(
			`dispatchByType: no method "${qualifiedName}" for "${receiverType}"`,
		);
	}
	return typeMethod.compiledFunction.apply(null, parameterArray);
}

declare var globalThis: { [key: string]: unknown };

// Is existingMethod more specific than method.
// NB. This is not a correct test, it should be fixed.
// It should not over-write less specific traits, however it works for stdlib.
function isMoreSpecific(
	typeName: TypeName,
	existingMethod: Method,
	method: Method,
): boolean {
	const methodOrigin = method.information.origin;
	const methodIsAtType = methodOrigin.name === typeName;
	if (methodIsAtType) {
		return false;
	}
	const existingOrigin = existingMethod.information.origin;
	const existingIsAtType = existingOrigin.name === typeName;
	if (existingIsAtType && !methodIsAtType) {
		return true;
	}
	const typeValue = getType(typeName);
	const existingTraitIndex = typeValue.traitNameArray.findIndex(
		(item) => item === existingOrigin.name,
	);
	const methodTraitIndex = typeValue.traitNameArray.findIndex(
		(item) => item === methodOrigin.name,
	);
	/*
	if((existingTraitIndex > methodTraitIndex)) {
		console.debug(
			'isMoreSpecific',
			typeName,
			method.information.name,
			existingOrigin.name,
			existingTraitIndex,
			methodOrigin.name,
			methodTraitIndex
		);
	};
	*/
	return (existingTraitIndex > methodTraitIndex);
}

function defineGlobalMethodIfRequired(method: Method): void {
	const name = method.information.name;
	const arity = method.information.arity;
	const prefixedNameWithArity = `_${name}_${arity}`;
	// console.debug(`addMethodFor: generate global: ${prefixedNameWithArity}`);
	let globalFunctionWithArity = globalThis[prefixedNameWithArity];
	if (globalFunctionWithArity === undefined) {
		// NB. The method name is passed for error reporting only
		const arityTable = system.methodDictionary.get(name)!;
		const typeTable = arityTable.get(arity)!;
			const voidFunction = function () {
				return dispatchVoid(name, typeTable);
			};
			const typeFunction = function (...args: unknown[]) {
				return dispatchByType(name, typeTable, args);
			};
			const dispatchFunction = (arity === 0n) ? voidFunction : typeFunction;
			globalFunctionWithArity = dispatchFunction;
			globalThis[prefixedNameWithArity] = dispatchFunction;
			Object.defineProperty(
				globalFunctionWithArity,
				'name', {
					value: method.qualifiedName(),
				}
			);
			Object.defineProperty(
				globalFunctionWithArity,
				'length',
				{
					value: arity,
				}
			);
			Object.defineProperty(
				globalFunctionWithArity,
				'parameterNames',
				{
					value: method.information.parameterNames,
				}
			);
		}
}

export function addMethodFor(
	typeName: TypeName,
	method: Method,
	requireTypeExists: boolean,
): Method {
	if (requireTypeExists && !typeExists(typeName)) {
		throw new Error(
			`addMethodFor: type does not exist: ${typeName} (${method})`,
		);
	}
	const name = method.information.name;
	// console.debug(`addMethodFor: ${typeName}, ${method.qualifiedName()}, ${requireTypeExists}`);
	if (!methodExists(name)) {
		// console.debug(`addMethodFor: new method name`);
		system.methodDictionary.set(name, new Map());
	}
	const arity = method.information.arity;
	const arityTable = system.methodDictionary.get(name)!;
	if (!arityTable.has(arity)) {
		// console.debug(`addMethodFor: new method arity`);
		arityTable.set(arity, new Map());
		defineGlobalMethodIfRequired(method)
	}
	const existingEntry = arityTable.get(arity)!.get(typeName);
	if (existingEntry && isMoreSpecific(typeName, existingEntry, method)) {
		// console.debug('addMethodFor: existing more specific entry');
	} else {
		arityTable.get(arity)!.set(typeName, method);
	}
	if (typeName === method.information.origin.name) {
		system.typeDictionary.get(typeName)!.methodDictionary.set(
			method.qualifiedName(),
			method,
		);
	}
	return method;
}

// CF. rewrite/makeMethodList
export function addMethodToExistingType(
	typeName: TypeName,
	packageName: PackageName,
	methodNameList: MethodName[],
	parameterNames: ParameterNames,
	compiledFunction: Function,
	sourceCode: MethodSourceCode,
): Method[] {
	// console.debug(`addMethod: ${typeName}, ${packageName}, ${methodNameList}, ${parameterNames}`);
	if (!typeExists(typeName)) {
		throw new Error(
			`addMethod: type does not exist: ${typeName}, ${methodNameList}, ${parameterNames.length}`,
		);
	}
	const typeValue = system.typeDictionary.get(typeName)!;
	const methodList = methodNameList.map(
		(methodName) =>
			new Method(
				compiledFunction,
				new MethodInformation(
					methodName,
					packageName,
					parameterNames,
					sourceCode,
					typeValue,
				),
			),
	);
	return methodList.map(
		(method) => addMethodFor(typeName, method, true),
	);
}

// Allows methods to be added to 'pre-installed' types before the type is added.
// CF. load &etc. (& parseSmallInteger ...).
// It'd be possible to only allow this for the 'pre-installed' methods, which might be saner.
// Run for built-in types, which may have traits.
// Assumes non-kernel types have at least one slot.
// Define slot methods, type-specific, not over-ridden by subsequent traits.
export function declareType(
	typeName: TypeName,
	isHostType: boolean,
	packageName: PackageName,
	traitNameList: TraitName[],
	slotNameList: string[],
	uncheckedConstructorTypeOrTraitName: TypeOrTraitName | null,
): void {
	// console.debug('declareType', [typeName, isHostType, packageName, traitNameList, slotNameList, uncheckedConstructorTypeOrTraitName]);
	if (typeExists(typeName) && !preinstalledTypes.includes(typeName)) {
		throw new Error(
			`declareType: type exists and is not pre-installed: ${typeName}`,
		);
	}
	const initializeSlots = slotNameList.map(
		(slotName) => `anInstance.${slotName} = ${slotName}`,
	).join('; ');
	const nilSlots = slotNameList.map(
		(slotName) => `${slotName}: null`,
	).join(', ');
	const defNewType = isHostType ? '' : `
sl.addMethodToExistingType(
	'Void',
	'${packageName}',
	['new${typeName}'],
	[],
	function() {
		return {_splType: '${typeName}', ${nilSlots} };
	},
	'<primitive: constructor>'
)`;
	const defInitializeSlots = isHostType ? '' : `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['initializeSlots'],
	${JSON.stringify(['self'].concat(slotNameList))},
	function(anInstance, ${slotNameList.join(', ')}) {
		${initializeSlots};
		return anInstance;
	},
	'<primitive: initializer>'
)`;
	const defUncheckedConstructor = (uncheckedConstructorTypeOrTraitName === null)
		? ''
		: `
sl.extendTypeOrTraitWithMethod(
	'${uncheckedConstructorTypeOrTraitName}',
	'${packageName}',
	['unchecked${typeName}', '${typeName}'],
	${JSON.stringify(slotNameList)},
	function(${slotNameList.join(', ')}) {
		return _initializeSlots_${1 + slotNameList.length}(
			_new${typeName}_0(),
			${slotNameList.join(', ')}
		);
	},
	'<primitive: unchecked constructor>'
)`;
	const defPredicateFalse = `
sl.extendTraitWithMethod(
	'@Object',
	'${packageName}',
	['is${typeName}'],
	['self'],
	function(anObject) { return false; },
	'<primitive: type predicate>'
)`;
	const defPredicateTrue = `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['is${typeName}'],
	['self'],
	function(anInstance) { return true; },
	'<primitive: type predicate>'
)`;
	// console.debug(`declareType: ${typeName}, ${packageName}, ${slotNameList}`);
	const methodDictionary = typeExists(typeName)
		? system.typeDictionary.get(typeName)!.methodDictionary
		: new Map();
	system.typeDictionary.set(
		typeName,
		new Type(typeName, packageName, traitNameList, slotNameList, methodDictionary),
	);
	const defSlotAccess = slotNameList.map(
		(slotName) => `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['${slotName}'],
	['self'],
	function(anInstance) { return anInstance.${slotName} },
	'<primitive: accessor>'
)`,
	).join('; ');
	const defSlotMutate = slotNameList.map(
		(slotName) => `
sl.addMethodToExistingType(
	'${typeName}',
	'${packageName}',
	['${slotName}MutateInPlace'],
	['self', 'anObject'],
	function(anInstance, anObject) {
		anInstance.${slotName} = anObject;
		return anObject;
	},
	'<primitive: mutator>'
)`,
	).join('; ');
	const defCopyTraits = traitNameList.map(
		(traitName) => `
sl.copyTraitMethodsToType(
	'${traitName}',
	'${typeName}'
);`
	).join('; ');
	const allDef = [
		defNewType,
		defInitializeSlots,
		defUncheckedConstructor,
		defPredicateFalse,
		defPredicateTrue,
		defSlotAccess,
		defSlotMutate,
		defCopyTraits
	].filter((x) => x.trim() !== '').join(';');
	// console.debug('declareType', allDef);
	// Never use direct eval!
	eval?.(`"use strict"; ${allDef}`);
}

export function declareMethodList(
	typeOrTraitNameList: TypeOrTraitName[],
	packageName: PackageName,
	methodDefinitionList: MethodDefinition[]
): void {
	// console.debug('declareMethodList', [typeOrTraitNameList, packageName]);
	typeOrTraitNameList.forEach(
		function(typeOrTraitName) {
			// console.debug('declareMethodList: typeOrTraitName', [typeOrTraitName]);
			methodDefinitionList.forEach(
				function(methodDefinition) {
					// console.debug('declareMethodList: methodDefinition', [methodDefinition[0], methodDefinition[1]]);
					extendTypeOrTraitWithMethod(
						typeOrTraitName,
						packageName,
						methodDefinition[0], // MethodName[]
						methodDefinition[1], // ParameterNames
						methodDefinition[3], // Function
						rewrite.decodeStringBase64(
							methodDefinition[2] // Base64MethodSourceCode
						)
					)
				}
			)
		}
	);
}

// Spl is one-indexed, Js is zero-indexed.
// In Js, untyped array size is limited to 2^32 - 1.
// In Js, typed array size is limited to 2^53 - 1.
// Check index is valid and return zero-index as number or -1.0.
export function arrayCheckIndex(a: unknown[], i: number | bigint): number {
	// console.debug('arrayCheckIndex', [a, i]);
	if (/*predicate.isJsFloat(i) || */ predicate.isJsInteger(i)) {
		const zeroIndex = Number(i) - 1.0;
		const k = a.length;
		if (
			Number.isInteger(zeroIndex) &&
			(zeroIndex > -1.0) &&
			(zeroIndex < k)
		) {
			// console.debug('arrayCheckIndex', [zeroIndex, k]);
			return zeroIndex;
		}
	}
	// console.debug('arrayCheckIndex: invalid index');
	return -1.0;
}

export function initializeLocalPackages(
	qualifiedPackageNameList: string[],
): Package[] {
	const packageArray: Package[] = [];
	qualifiedPackageNameList.forEach(
		(qualifiedPackageName) => {
			const parts = qualifiedPackageName.split('-');
			const category = parts[0];
			const name = parts[1];
			const url = `${category}/${name}.sl`;
			const pkg = new Package(
				category,
				name,
				[],
				url,
				'', // text
				true, // preCompiled
				false, // isLoaded
			);
			/* NB. Requires text and preCompiled are set after fetch. */
			/* Add to dictionary (initialized & fetched, not loaded) */
			system.packageDictionary.set(name, pkg);
			packageArray.push(pkg);
		},
	);
	return packageArray;
}

/* Evaluate already fetched packages in sequence. */
export async function loadPackageSequence(
	packageNameList: string[],
): Promise<void> {
	// console.debug(`loadPackageSequence: '${packageNameList}'`);
	const packageArray: Package[] = [];
	packageNameList.forEach(
		(name) => {
			const pkg = system.packageDictionary.get(name);
			if (pkg == undefined) {
				throw new Error(
					`loadPackageSequence: no such package: ${name}, ${pkg}, ${packageNameList.length}, [${packageNameList}]`,
				);
			}
			pkg.isLoaded = true;
			packageArray.push(pkg);
		},
	);
	await evaluatePackageArrayInSequence(packageArray);
}

declare global {
	var _system: System;
	var _workspace: object;
}

export function assignGlobals() {
	globalThis._system = system;
	globalThis._workspace = {};
}

/* https://regex101.com/r/Awcj1k/1 */
export function stringToSentences(str: string): Array<string> {
	return str.match(
		/(?=[^])(?:\P{Sentence_Terminal}|\p{Sentence_Terminal}(?!['"`\p{Close_Punctuation}\p{Final_Punctuation}\s]))*(?:\p{Sentence_Terminal}+['"`\p{Close_Punctuation}\p{Final_Punctuation}]*|$)/guy,
	) || [];
}

export function splArityCheck(f: Function, n: number, c: string): void {
	// console.debug('splArityCheck', f, n, c);
	if (typeof f !== 'function') {
		throw new Error(`splArityCheck: not function: context=${c}`);
	}
	const k = f.length;
	if (k != n) {
		const errorMessage =
			`splArityCheck: expected=${n}, actual=${k}, context=${c}`;
		throw new Error(errorMessage);
	}
}

export function jsAssertIsFloat(x: unknown): number {
	if (predicate.isJsFloat(x)) {
		return x;
	}
	throw new Error(`jsAssertIsFloat: not Float: ${x}`);
}

export function jsAssertIsInteger(x: unknown): bigint {
	if (predicate.isJsInteger(x)) {
		return x;
	}
	throw new Error(`jsAssertIsInteger: not Float: ${x}`);
}

export function jsIntegerOrFloatToFloat(x: bigint): number {
	if (predicate.isJsFloat(x)) {
		return x;
	}
	if (predicate.isJsInteger(x)) {
		return Number(x);
	}
	throw new Error(`jsIntegerOrFloatToFloat: not Integer or Float: ${x}`);
}

export function jsIntegerToFloat(x: bigint): number {
	if (predicate.isJsInteger(x)) {
		return Number(x);
	}
	throw new Error(`jsIntegerToFloat: not Integer: ${x}`);
}

export function jsFloatToInteger(x: number): bigint {
	if (predicate.isJsFloat(x)) {
		return BigInt(x);
	}
	throw new Error(`jsFloatToInteger: not Float: ${x}`);
}

export function addKernelBuiltinMethods(): void {
	addMethodToExistingType(
		'List',
		'Kernel',
		['loadPackageSequence'],
		['packageNameList'],
		loadPackageSequence,
		'<primitive: package loader>',
	);
	addMethodToExistingType(
		'String',
		'Kernel',
		['declareType'],
		['typeName', 'isHostType', 'packageName', 'traitNameList', 'slotNameList', 'uncheckedConstructorTypeOrTraitName'],
		declareType,
		'<primitive: declare type>',
	);
	addMethodToExistingType(
		'String',
		'Kernel',
		['declareTrait'],
		['traitName', 'packageName'],
		declareTrait,
		'<primitive: declare trait>',
	);
	addMethodToExistingType(
		'List',
		'Kernel',
		['declareMethodList'],
		['typeOrTraitNameList', 'packageName', 'methodDefinitionList'],
		declareMethodList,
		'<primitive: declare method list>',
	);
}

/***** Sl to Js value ; Identity in dispatch table model ******/

export function primitiveValue<T>(x: T): T {
	return x;
}

/***** Js to Sl value ; Identity in dispatch table model ; Here includes type checks ******/

export function boolean(x: boolean): boolean {
	if (predicate.isJsBoolean(x)) {
		return x; // new _Boolean(x);
	}
	throw new Error(`boolean: ${x}`);
}

export function byteArray(x: Uint8Array): Uint8Array {
	if(predicate.isJsByteArray(x)) {
		return x; // new _ByteArray(x);
	}
	throw new Error(`byteArray: ${x}`);
}

export function error(x: Error): Error {
	if (predicate.isJsError(x)) {
		return x; // new _Error(x);
	}
	throw new Error(`error: ${x}`);
}

export function float(x: number): number {
	if (predicate.isJsFloat(x)) {
		return x; // new _Float(x);
	}
	throw new Error(`float: ${x}`);
}

export function float32Array(x: Float32Array): Float32Array {
	if(predicate.isJsFloat32Array(x)) {
		return x; // new _Float32Array(x);
	}
	throw new Error(`float32Array: ${x}`);
}

export function float64Array(x: Float64Array): Float64Array {
	if(predicate.isJsFloat64Array(x)) {
		return x; // new _Float64Array(x);
	}
	throw new Error(`float64Array: ${x}`);
}

export function floatList(x: number[]): number[] {
	if(predicate.isJsList(x)) {
		return x.map(float); // new _List(x.map(float));
	}
	throw new Error(`floatList: ${x}`);
}

export function identitySet<T>(x: Set<T>): Set<T> {
	if(predicate.isJsSet(x)) {
		return x; // new _IdentitySet(x);
	}
	throw new Error(`identitySet: ${x}`);
}

export function integer(x: number | bigint): bigint {
	// console.debug(`integer: ${x} (${typeof x})`);
	if (predicate.isJsSmallInteger(x)) {
		return BigInt(x); // new _Integer(BigInt(x));
	}
	if (predicate.isJsInteger(x)) {
		return x; // new _Integer(x);
	}
	throw new Error(`integer: ${x} (${typeof x})`);
}

export function integerList(x: bigint[]): bigint[] {
	if(predicate.isJsList(x)) {
		return x.map(integer); // new _List(x.map(integer));
	}
	throw new Error(`integerList: ${x}`);
}

export function list<T>(x: Array<T>): Array<T> {
	if(predicate.isJsList(x)) {
		return x; // new _List(x);
	}
	throw new Error(`list: ${x}`);
}

export function map(x: Map<any, any>): Map<any, any> {
	if(predicate.isJsMap(x)) {
		return x; // new _Map(x);
	}
	throw new Error(`map: ${x}`);
}

export function nil(x: null): null {
	if(predicate.isJsNil(x)) {
		return null; // nilSingleton;
	}
	throw new Error(`nil: ${x}`);
}

export function promise(x: Uint8Array): Uint8Array {
	if(predicate.isJsPromise(x)) {
		return x; // new _Promise(x);
	}
	throw new Error(`promise: ${x}`);
}

// Cannot be called function because function is a reserved word.
export function procedure(x: ArbitraryFunction): ArbitraryFunction {
	if(predicate.isJsFunction(x)) {
		return x; // new _Function(x);
	}
	throw new Error(`procedure: ${x}`);
}

export function record(x: Record<string, any>): Record<string, any> {
	if(predicate.isJsRecord(x)) {
		return x; // new _Record(x);
	}
	throw new Error(`record: ${x}`);
}

export function string(x: string): string {
	if(predicate.isJsString(x)) {
		return x; // new _String(x);
	}
	throw new Error(`string: ${typeof x}, ${x}`);
}

export function stringList(x: string[]): string[] {
	if(predicate.isJsList(x)) {
		return x.map(string); // new _List(x.map(string));
	}
	throw new Error(`stringList: ${x}`);
}


/***** Json to Sl value (Identity in dispatch table model) ******/

export type Json =
  | string
  | number // Float
  | bigint // Integer
  | boolean
  | null  // Nil
  | JsonRecord
  | JsonArray;
export interface JsonRecord extends Record<string, Json> {}; // Record
export interface JsonArray extends Array<Json> {}; // List

function recordMap<K extends PropertyKey, V, R>(
  record: Record<K, V>,
  fn: (v: V, k: K) => R
): Record<K, R> {
	return Object.fromEntries(
		(Object.entries(record) as [K, V][]).map(
			([k, v]) => [k, fn(v, k)]
		)
	) as Record<K, R>;
}

// Construct an Spl type from a Json value (extended to allow bigint)
export function fromJsonType(x: Json, origin: string): Json {
	// console.log(`fromJsonType: ${origin} => ${x}`);
	// console.log(`fromJsonType: ${JSON.stringify(x)}`);
	if(predicate.isJsString(x)) {
		return string(x);
	};
	if(predicate.isJsFloat(x)) {
		return float(x);
	};
	if(predicate.isJsBoolean(x)) {
		return boolean(x);
	};
	if(predicate.isJsInteger(x)) {
		return integer(x);
	};
	if(predicate.isJsNil(x)) {
		return nil(null);
	};
	if(predicate.isJsList(x)) {
		// console.log(`fromJsonType: list ${JSON.stringify(x)}`);
		return list(
			x.map(
				(y) => fromJsonType(y, origin)
			)
		);
	};
	if(predicate.isJsRecord(x)) {
		// console.log(`fromJsonType: record ${JSON.stringify(x)}`);
		return record(
			recordMap(
				x,
				(y) => fromJsonType(y, origin)
			)
		);
	};
	throw new Error(`fromJsonType: ${origin} => ${x} (${typeof x})`);
}

export function opaqueObject(x: unknown, origin: string): unknown {
	// console.log(`opaqueObject: ${origin} => ${x}`);
	return x;
}
