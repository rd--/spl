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
import * as code from './code-generation.ts';
import { typeName } from './type-name-inferred.ts';
import * as utility from './utilities.ts';
//import * as builtin from './builtin-typed.ts'; // +typed

export { slGrammar, slParse, slSemantics } from './grammar.ts';

/****** Types ******/

type Arity = bigint;
type PackageName = string;
type TypeName = string;
type TraitName = string; // Qualified (@T)
type TypeOrTraitName = string;
type MethodName = string;
type ParameterName = string;
type QualifiedMethodName = string; // i.e. MethodName/Arity
type MethodSourceCode = string;
type MethodOrigin = Trait | Type;
type Base64String = string;
type SplFunction = (...args: never) => unknown;
type CoreMethodDefinition = [
	MethodName[],
    ParameterName[],
	Base64String,
    Function
];

type QualifiedMethodDictionary = Map<QualifiedMethodName, Method>;
type TraitDictionary = Map<TraitName, Trait>;
type TypeDictionary = Map<TypeName, Type>;

type ByTypeMethodDictionary = Map<TypeName, Method>;
type ByArityMethodDictionary = Map<Arity, ByTypeMethodDictionary>;
type MethodDictionary = Map<MethodName, ByArityMethodDictionary>;

/****** Classes ******/

export class MethodInformation {
	name: MethodName;
	packageName: PackageName;
	parameterNameList: ParameterName[];
	sourceCode: MethodSourceCode;
	origin: MethodOrigin;
	arity: Arity;
	constructor(
		name: MethodName,
		packageName: PackageName,
		parameterNameList: ParameterName[],
		sourceCode: MethodSourceCode,
		origin: MethodOrigin,
	) {
		this.name = name;
		this.packageName = packageName;
		this.parameterNameList = parameterNameList;
		this.sourceCode = sourceCode;
		this.origin = origin;
		this.arity = BigInt(parameterNameList.length); // derived
	}
	get qualifiedName() {
		// console.debug(`MethodInformation>>qualifiedName: ${this.name}, ${this.arity}`);
		return `${this.name}/${this.arity}`;
	}
	get prefixedNameWithArity() {
		return `_${this.name}_${this.arity}`;
	}
	get enumeratedParameterNameList() {
		return this.parameterNameList.map((_x, i) => `p${i + 1.0}`);
	}
}

export class MethodDefinition {
	nameList: MethodName[];
	parameterNameList: ParameterName[];
	sourceCode: MethodSourceCode;
	compiledFunction: Function;
	constructor(
		nameList: MethodName[],
		parameterNameList: ParameterName[],
		sourceCode: MethodSourceCode,
		compiledFunction: Function
	) {
		this.nameList = nameList;
		this.parameterNameList = parameterNameList;
		this.sourceCode = sourceCode;
		this.compiledFunction = compiledFunction;
	}
	static fromCoreMethodDefinition(
		coreMethodDefinition: CoreMethodDefinition
	): MethodDefinition {
		return new MethodDefinition(
			coreMethodDefinition[0],
			coreMethodDefinition[1],
			utility.decodeStringBase64(coreMethodDefinition[2]),
			coreMethodDefinition[3]
		);
	}
}

export class Method {
	compiledFunction: Function;
	information: MethodInformation;
	constructor(
		compiledFunction: Function,
		information: MethodInformation
	) {
		this.compiledFunction = compiledFunction;
		this.information = information;
	}
	get qualifiedName() {
		return this.information.qualifiedName;
	}
	get prefixedNameWithArity() {
		return this.information.prefixedNameWithArity;
	}
	defineFunctionProperties(x: Function) {
		Object.defineProperty(
			x,
			'name',
			{
				value: this.qualifiedName,
			},
		);
		Object.defineProperty(
			x,
			'length',
			{
				value: this.information.arity,
			},
		);
		Object.defineProperty(
			x,
			'parameterNameList',
			{
				value: this.information.parameterNameList,
			},
		);
	}
	static exists(methodName: MethodName): boolean {
		return system.methodDictionary.has(methodName);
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
	static exists(traitName: TraitName): boolean {
		return system.traitDictionary.has(traitName);
	}
	static lookup(traitName: TraitName): Trait {
		if (!Trait.exists(traitName)) {
			throw new Error(`Trait>>lookup: does not exist: ${traitName}`);
		}
		return system.traitDictionary.get(traitName)!;
	}
	static typesImplementingTrait(traitName: TraitName): TypeName[] {
		const answer = [];
		for (const [typeName, typeValue] of system.typeDictionary) {
			if (typeValue.traitNameArray.includes(traitName)) {
				answer.push(typeName);
			}
		}
		return answer;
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
	static exists(typeName: TypeName): boolean {
		return system.typeDictionary.has(typeName);
	}
	static lookup(typeName: TypeName): Type {
		if (!Type.exists(typeName)) {
			throw new Error(`Type>>lookup: does not exist: ${typeName}`);
		}
		return system.typeDictionary.get(typeName)!;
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
	static parseRequires(text: string): string[] {
		const firstLine = text.split('\n', 1)[0];
		const packageNames = firstLine.match(/Requires: (.*)\*\//);
		if (packageNames == null) {
			return [];
		}
		return packageNames[1].trim().split(' ');
	}
	evaluate(): unknown {
		// console.debug(`kernel.ts>>Package.evaluate: ${this.name}, ${this.url}, ${this.preCompiled}`);
		if (this.preCompiled) {
			try {
				// Never use direct eval!
				// console.debug(`kernel.ts>>Package.evaluate: preCompiled: ${this.text}`);
				return eval?.(`"use strict"; ${this.text}`);
			} catch (err) {
				throw new Error(`Error loading package: name=${this.category}-${this.name} error=${err}`);
			}
		}
		return evaluate.evaluateFor(this.name, this.text);
	}
}

// Required if methods are added before type definition.
// This should all be cleared up.
// Void is not an ordinary type, it names the place in the method table for no-argument functions.
const systemPreinstalledTypes = ['List', 'Float', 'Integer', 'String', 'Void'];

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
		this.typeDictionary = new Map(
			systemPreinstalledTypes.map(
				(typeName) => [
					typeName,
					new Type(typeName, 'Kernel', [], [], new Map())
				]
			)
		);
		this.window = globalThis; // ech...
		this.packageDictionary = new Map();
		this.cache = new Map();
	}
}

export const system: System = new System();

/****** Kernel ******/

function evaluatePackageArrayInSequence(pkgArray: Package[]) {
	// console.debug(`kernel.ts>>evaluatePackageArrayInSequence: '${pkgArray.map((x) => x.name)}'`);
	for (const pkg of pkgArray) {
		pkg.evaluate();
	}
}

export function declareTrait(
	traitName: TraitName,
	packageName: PackageName,
): void {
	// console.debug('kernel.ts>>declareTrait', [traitName, packageName]);
	if (Trait.exists(traitName)) {
		throw new Error(`declareTrait: trait exists: ${traitName}`);
	}
	system.traitDictionary.set(
		traitName,
		new Trait(traitName, packageName),
	);
}

export function addMethodToExistingTrait(
	traitName: TraitName,
	packageName: PackageName,
	methodDefinition: MethodDefinition
): Method[] {
	// console.debug(`addMethodToExistingTrait: ${traitName}, ${packageName}`);
	if (!Trait.exists(traitName)) {
		throw new Error(
			`addMethodToExistingTrait: trait does not exist: ${traitName}`,
		);
	}
	const trait = Trait.lookup(traitName);
	// console.log('addMethodToExistingTrait', methodDefinition.nameList);
	const methodList = methodDefinition.nameList.map(
		(methodName) =>
			new Method(
				methodDefinition.compiledFunction,
				new MethodInformation(
					methodName,
					packageName,
					methodDefinition.parameterNameList,
					methodDefinition.sourceCode,
					trait,
				),
			),
	);
	methodList.forEach(
		(method) =>
			trait.methodDictionary.set(
				method.qualifiedName,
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
	// console.debug(`kernel.ts>>copyTraitMethodsToType: ${traitName}, ${typeName}`);
	if (!Trait.exists(traitName)) {
		throw new Error(
			`kernel.ts>>copyTraitMethodsToType: trait does not exist: ${traitName}`,
		);
	}
	if (!Type.exists(typeName)) {
		throw new Error(
			`kernel.ts>>copyTraitMethodsToType: type does not exist: ${typeName}`,
		);
	}
	const trait = Trait.lookup(traitName);
	const methodDictionary = trait.methodDictionary;
	for (const [_unusedName, method] of methodDictionary) {
		// console.debug(`kernel.ts>>copyTraitMethodsToType: ${name}, ${method.information.arity}`);
		addMethodFor(typeName, method, true);
	}
}

// Attach parameter names to function.  Is this necessary?
export function annotateFunction(
	f: SplFunction,
	parameterNameList: string[],
): SplFunction {
	// console.debug(`annotateFunction: ${f} ${parameterNameList}`);
	f.parameterNameList = parameterNameList;
	return f;
}

export function extendTraitWithMethod(
	traitName: TraitName,
	packageName: PackageName,
	methodDefinition: MethodDefinition,
): Method[] {
	const methodList = addMethodToExistingTrait(
		traitName,
		packageName,
		methodDefinition
	);
	Trait.typesImplementingTrait(traitName).forEach(
		(typeName) =>
			methodList.forEach(
				(method) => addMethodFor(typeName, method, true),
			),
	);
	return methodList;
}

export function extendTypeOrTraitWithMethod(
	typeOrTraitName: TypeOrTraitName,
	packageName: PackageName,
	methodDefinition: MethodDefinition
): Method[] {
	// console.debug('extendTypeOrTraitWithMethod', [typeOrTraitName, packageName]);
	const builderFunction = utility.isSplTraitName(typeOrTraitName)
		? extendTraitWithMethod
		: addMethodToExistingType;
	return builderFunction(
		typeOrTraitName,
		packageName,
		methodDefinition
	);
}

// The typeTable for zero arity methods always has exactly one entry, for Void.
// NB. methodName is for error reporting only.
export function tableDispatchVoid(
	methodName: string,
	typeTable: ByTypeMethodDictionary,
) {
	// console.debug(`tableDispatchVoid: ${methodName}, ${typeTable.size}`);
	const voidMethod = typeTable.get('Void');
	if (!voidMethod) {
		throw new Error(`tableDispatchVoid: ${methodName}: method lookup failed`);
	}
	return voidMethod.compiledFunction.call(null);
}

// NB. methodName is for error reporting only.
export function tableDispatchByType(
	methodName: string,
	typeTable: ByTypeMethodDictionary,
	parameterArray: unknown[],
) {
	const receiver = parameterArray[0];
	const receiverType = typeName(receiver);
	// console.debug(`tableDispatchByType: ${methodName}, ${typeTable.size}, ${parameterArray.length}, ${receiverType}`);
	const typeMethod = typeTable.get(receiverType);
	if (!typeMethod) {
		const arity = BigInt(parameterArray.length);
		const qualifiedName = `${methodName}/${arity}`;
		throw new Error(
			`tableDispatchByType: no method "${qualifiedName}" for "${receiverType}"`,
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
	const typeValue = Type.lookup(typeName);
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

function defineTableDispatchFunction(method: Method): Function {
	// NB. The method name is passed for error reporting only
	const name = method.information.name;
	const arity = method.information.arity;
	const arityTable = system.methodDictionary.get(name)!;
	const typeTable = arityTable.get(arity)!;
	const voidFunction = function () {
		return tableDispatchVoid(name, typeTable);
	};
	const typeFunction = function (...args: unknown[]) {
		return tableDispatchByType(name, typeTable, args);
	};
	const dispatchFunction = (arity === 0n) ? voidFunction : typeFunction;
	method.defineFunctionProperties(dispatchFunction);
	return dispatchFunction;
}

function setTypedDispatchFunction(method: Method): void {
	const name = method.information.name;
	const arity = method.information.arity;
	if (arity === 0n) {
		// console.debug('kernel.ts>>generateTypedDispatchFunction: void', [name, arity]);
		globalThis[`_${name}_${arity}`] = sl.slFunction(method.compiledFuntion);
	} {
		const dispatchFunction = code.generateTypedDispatchFunction(
			name,
			arity,
			method.information.enumeratedParameterNameList
		);
		// console.debug('kernel.ts>>generateTypedDispatchFunction', [name, arity]);
		eval?.(`"use strict"; ${dispatchFunction}`);
	}
}

function defineGlobalMethodIfRequired(method: Method): void {
	const prefixedName = method.prefixedNameWithArity;
	// console.debug(`defineGlobalMethodIfRequired: ${prefixedName}`);
	if (globalThis[prefixedName] === undefined) {
		globalThis[prefixedName] = defineTableDispatchFunction(method); // +checked
		// setTypedDispatchFunction(method); // +typed
	}
}

export function setMethodAtTypedType(
	typeName: string,
	method: Method
): void {
	if (method.information.arity === 0n) {
		return;
	}
	const jsTypeName = `_${typeName}Type`;
	const jsMethodName = `_${method.information.name}_${method.information.arity}`;
	const jsType = globalThis[jsTypeName];
	// console.debug('kernel.ts>>setMethodAtTypedType', [jsTypeName, jsMethodName, jsType]);
	const jsTypePrototype = jsType.prototype;
	jsTypePrototype[jsMethodName] = method.compiledFunction;
}

export function addMethodFor(
	typeName: TypeName,
	method: Method,
	requireTypeExists: boolean,
): Method {
	if (requireTypeExists && !Type.exists(typeName)) {
		throw new Error(
			`addMethodFor: type does not exist: ${typeName} (${method})`,
		);
	}
	const name = method.information.name;
	// console.debug(`kernel.ts>>addMethodFor: ${typeName}, ${method.qualifiedName}, ${requireTypeExists}`);
	if (!Method.exists(name)) {
		// console.debug(`kernel.ts>>addMethodFor: new method name`);
		system.methodDictionary.set(name, new Map());
	}
	const arity = method.information.arity;
	const arityTable = system.methodDictionary.get(name)!;
	if (!arityTable.has(arity)) {
		// console.debug(`kernel.ts>>addMethodFor: new method arity`);
		arityTable.set(arity, new Map());
		defineGlobalMethodIfRequired(method);
	}
	const existingEntry = arityTable.get(arity)!.get(typeName);
	if (existingEntry && isMoreSpecific(typeName, existingEntry, method)) {
		// console.debug('kernel.ts>>addMethodFor: existing more specific entry');
	} else {
		arityTable.get(arity)!.set(typeName, method);
		// setMethodAtTypedType(typeName, method); // +typed
	}
	if (typeName === method.information.origin.name) {
		system.typeDictionary.get(typeName)!.methodDictionary.set(
			method.qualifiedName,
			method,
		);
	}
	return method;
}

export function addMethodToExistingType(
	typeName: TypeName,
	packageName: PackageName,
	methodDefinition: MethodDefinition
): Method[] {
	// console.debug(`addMethodToExistingType: ${typeName}, ${packageName}`);
	if (!Type.exists(typeName)) {
		throw new Error(
			`addMethodToExistingType: type does not exist: ${typeName}`,
		);
	}
	const typeValue = system.typeDictionary.get(typeName)!;
	const methodList = methodDefinition.nameList.map(
		(methodName) =>
			new Method(
				methodDefinition.compiledFunction,
				new MethodInformation(
					methodName,
					packageName,
					methodDefinition.parameterNameList,
					methodDefinition.sourceCode,
					typeValue,
				),
			),
	);
	return methodList.map(
		(method) => addMethodFor(typeName, method, true),
	);
}

const preinstalledTypedTypes = ['Boolean', 'Nil', 'Float', 'Integer', 'String', 'Promise', 'List'];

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
	// console.debug('kernel.ts>>declareType', [typeName, isHostType, packageName, traitNameList, slotNameList, uncheckedConstructorTypeOrTraitName]);
	if (Type.exists(typeName) && !systemPreinstalledTypes.includes(typeName)) {
		throw new Error(
			`kernel.ts>>declareType: type exists and is not pre-installed: ${typeName}`,
		);
	}
	const methodDictionary =
		Type.exists(typeName)
		? system.typeDictionary.get(typeName)!.methodDictionary
		: new Map();
	system.typeDictionary.set(
		typeName,
		new Type(
			typeName,
			packageName,
			traitNameList,
			slotNameList,
			methodDictionary,
		),
	);
	const defTypedType =
		preinstalledTypedTypes.includes(typeName)
		? ''
		: code.generateTypedType(typeName); // +typed
	const defNewType =
		isHostType
		? ''
		: code.generateNewMethod(
			packageName,
			typeName,
			slotNameList,
		);
	const defInitializeSlots =
		isHostType
		? ''
		: code.generateInitializeSlotsMethod(
			packageName,
			typeName,
			slotNameList,
		);
	const defUncheckedConstructor =
		(uncheckedConstructorTypeOrTraitName === null)
		? ''
		: code.generateUncheckedConstructor(
			packageName,
			typeName,
			slotNameList,
			uncheckedConstructorTypeOrTraitName,
		);
	const defPredicateFalse = code.generateFalseTypePredicate(
		packageName,
		typeName,
	);
	const defPredicateTrue = code.generateTrueTypePredicate(
		packageName,
		typeName,
	);
	const defSlotAccess = slotNameList.map(
		(slotName) =>
			code.generateSlotReader(
				packageName,
				typeName,
				slotName,
			),
	).join('; ');
	const defSlotMutate = slotNameList.map(
		(slotName) =>
			code.generateSlotWriter(
				packageName,
				typeName,
				slotName,
			),
	).join('; ');
	const defCopyTraits = traitNameList.map(
		(traitName) =>
			code.generateTraitCopier(
				traitName,
				typeName,
			),
	).join('; ');
	const allDef = [
		// defTypedType, // +typed
		defNewType,
		defInitializeSlots,
		defUncheckedConstructor,
		defPredicateFalse,
		defPredicateTrue,
		defSlotAccess,
		defSlotMutate,
		defCopyTraits,
	].filter((x) => x.trim() !== '').join(';');
	// console.debug('kernel.ts>>declareType', allDef);
	// Never use direct eval!
	eval?.(`"use strict"; ${allDef}`);
}

export function declareMethodList(
	typeOrTraitNameList: TypeOrTraitName[],
	packageName: PackageName,
	coreMethodDefinitionList: CoreMethodDefinition[],
): void {
	// console.debug('kernel.ts>>declareMethodList', [typeOrTraitNameList, packageName]);
	typeOrTraitNameList.forEach(
		function (typeOrTraitName) {
			// console.debug('kernel.ts>>declareMethodList: typeOrTraitName', [typeOrTraitName]);
			coreMethodDefinitionList.forEach(
				function (coreMethodDefinition) {
					// console.debug('kernel.ts>>declareMethodList: methodDefinition', coreMethodDefinition[1]);
					extendTypeOrTraitWithMethod(
						typeOrTraitName,
						packageName,
						MethodDefinition.fromCoreMethodDefinition(coreMethodDefinition)
					);
				},
			);
		},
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
	// console.log('kernel.ts>>initializeLocalPackages', qualifiedPackageNameList);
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
export function loadPackageSequence(
	packageNameList: string[],
): void {
	// console.debug('kernel.ts>>loadPackageSequence', [packageNameList.length]);
	const packageArray: Package[] = [];
	packageNameList.forEach(
		(name) => {
			// console.log('kernel.ts>>loadPackageSequence', [name]);
			const pkg = system.packageDictionary.get(name);
			if (pkg == undefined) {
				throw new Error(
					`kernel.ts>>loadPackageSequence: no such package: ${name}, ${pkg}, ${packageNameList.length}`,
				);
			}
			pkg.isLoaded = true;
			packageArray.push(pkg);
		},
	);
	evaluatePackageArrayInSequence(packageArray);
}

declare global {
	var _system: System;
	var _workspace: object;
}

export function assignGlobals() {
	globalThis['_system'] = system;
	globalThis['_workspace'] = {};
}

/* https://regex101.com/r/Awcj1k/1 */
export function stringToSentences(str: string): Array<string> {
	return str.match(
		/(?=[^])(?:\P{Sentence_Terminal}|\p{Sentence_Terminal}(?!['"`\p{Close_Punctuation}\p{Final_Punctuation}\s]))*(?:\p{Sentence_Terminal}+['"`\p{Close_Punctuation}\p{Final_Punctuation}]*|$)/guy,
	) || [];
}

export function splArityCheck(splFunction: Function, n: number, c: string): void {
	// console.debug('splArityCheck', splFunction, n, c);
	const f = splFunction; // +typed .primitiveValue
	if (typeof f !== 'function') {
		throw new Error(`splArityCheck: not function: context=${c} (${typeof splFunction}; ${typeof f})`);
	}
	const k = f.length;
	if (k != n) {
		const errorMessage =
			`splArityCheck: expected=${n}, actual=${k}, context=${c}`;
		throw new Error(errorMessage);
	}
}

export function addKernelBuiltinMethods(): void {
	addMethodToExistingType(
		'List',
		'Kernel',
		new MethodDefinition(
			['loadPackageSequence'],
			['packageNameList'],
			'<primitive: package loader>',
			loadPackageSequence
		)
	);
	/*addMethodToExistingType(
		'String',
		'Kernel',
		['declareType'],
		[
			'typeName',
			'isHostType',
			'packageName',
			'traitNameList',
			'slotNameList',
			'uncheckedConstructorTypeOrTraitName',
		],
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
	);*/
	addMethodToExistingType(
		'List',
		'Kernel',
		new MethodDefinition(
			['declareMethodList'],
			['typeOrTraitNameList', 'packageName', 'methodDefinitionList'],
			'<primitive: declare method list>',
			declareMethodList
		)
	);
}
