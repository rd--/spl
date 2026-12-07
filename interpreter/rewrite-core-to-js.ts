// @ts-nocheck

import ohm from 'https://unpkg.com/ohm-js@17.1.0/dist/ohm.esm.js';

import { slParse, slSemantics } from './grammar.ts';

import * as rewrite from './rewrite-shared.ts';

import { rewriteSlToCore } from './rewrite-spl-to-core.ts';

function isJsArityQualifiedName(s: string): boolean {
	const isSpecialVar = s.startsWith('__Spl'); /* __SplVar or __SplUnused */
	return !isSpecialVar && s.includes('_', 1);
}

function jsArityQualifiedNameParseArity(s: string): number {
	const r = /_([0-9]+)$/;
	const m = s.match(r);
	if (!m) {
		throw new Error(
			`jsArityQualifiedNameParseArity: cannot parse arity from '${s}'`,
		);
	}
	return Number(m[1]);
}

// These should probably defined at the interpreter (or the definitions at addLoadFileMethods should be moved here...)
function isKernelMethod(x: string): boolean {
	return (x === '_declareMethodList_3')
		|| (x === '_declareType_6')
		|| (x === '_declareTrait_2');
}

function genName(name: string, arity: number): string {
	const jsName = `${name}_${arity}`;
	if (isKernelMethod(jsName)) {
		const kernelName = jsName.slice(1.0, jsName.length - 2.0);
		return 'sl.' + kernelName;
	};
	return jsName;
}

function genArityChecks(argJs: string, arityCheckContextLabel: string): string {
	const argList = argJs.split(', ');
	const checks = argList.map(
		function (nm) {
			if (isJsArityQualifiedName(nm)) {
				return `sl.splArityCheck(${nm}, ${
					jsArityQualifiedNameParseArity(nm)
				}, '${arityCheckContextLabel}');`;
			}
			return '';
		},
	);
	return checks.join('');
}

function arityCheckInitializer(nameJs: string, rhsJs: string): string {
	const binding = `${nameJs} = ${rhsJs}`;
	if (isJsArityQualifiedName(nameJs)) {
		return `${binding}; ${genArityChecks(nameJs, 'Initializer: ' + nameJs)}`;
	}
	return binding;
}

function quoteNewLines(input: string): string {
	return input.replaceAll('\n', '\\n');
}

const asJs: ohm.ActionDict<string> = {
	ApplySyntax(rcv, arg) {
		return `${genName(rcv.asJs, arg.arityOf)}(${arg.asJs})`;
	},
	ArgumentsWithoutAnnotations(arg, _vb) {
		return rewrite.commaListJs(arg.children);
	},
	FunctionWithoutAnnotations(_l, arg, prm, stm, _r) {
		const argJs = arg.asJs;
		const prmJs = prm.asJs;
		const stmJs = stm.asJs;
		const arityCheck = genArityChecks(argJs, 'Function definition: ' + argJs);
		return [
			`sl.annotateFunction(function(${argJs}) {\n`,
			arityCheck,
			(prmJs.length > 0) ? ('/* Primitive */\n' + prmJs + '\n') : '',
			(stmJs.length > 0) ? ('/* Statements */\n' + stmJs + '\n') : '',
			`}, ${JSON.stringify(arg.parametersOf)})`,
		].join('');
	},
	FunctionLiteralInitializer(name, _equals, blk) {
		return arityCheckInitializer(name.asJs, blk.asJs);
	},
	EmptyListSyntax(_l, _r) {
		return '[]';
	},
	ExpressionInitializer(name, _equals, exp) {
		return arityCheckInitializer(name.asJs, exp.asJs);
	},
	FinalStatement(e) {
		return `return ${e.asJs};`;
	},
	LetBinding(_let, tmp) {
		return `let ${tmp.asJs}`;
	},
	NonEmptyListSyntax(_leftBracket, items, _rightBracket) {
		return `[${rewrite.commaListJs(items.asIteration().children)}]`;
	},
	NonEmptyParameterList(_l, sq, _r) {
		return rewrite.commaListJs(sq.asIteration().children);
	},
	NonFinalStatement(e, _semicolon) {
		return `${e.asJs};`;
	},
	ParameterList(_leftParen, sq, _rightParen) {
		return rewrite.commaListJs(sq.asIteration().children);
	},
	ParenthesisedExpression(_leftParen, e, _rightParen) {
		return `(${e.asJs})`;
	},
	Primitive(_l, s, _r) {
		return s.sourceString;
	},
	Program(tmp, stm, _optionalSemicolon) {
		return tmp.asJs + stm.asJs;
	},
	ScalarAssignment(lhs, _ce, rhs) {
		return `${lhs.asJs} = ${rhs.asJs}`;
	},
	Statements(nonFinal, final) {
		return nonFinal.asJs + final.asJs;
	},
	VectorSyntax(_l, items, _r) {
		const c = items.children;
		if (c.length === 1) {
			return `[${c[0].asJs}]`;
		}
		throw new Error(`VectorSyntax: ${c.length}`);
	},

	argumentName(_c, name) {
		return name.asJs;
	},
	arityQualifiedIdentifier(c0, c, ip, _solidus, a) {
		const c0Str = c0.sourceString;
		const cStr = c.sourceString;
		const ipStr = ip.sourceString;
		const aStr = a.sourceString;
		if (ipStr !== '') {
			throw new Error(`arityQualifiedIdentifier: ${ipStr}`);
		}
		return `_${c0Str}${cStr}_${aStr}`;
	},
	floatLiteral(s, i, _, f, _f) {
		const sStr = s.sourceString;
		const iStr = i.sourceString;
		const fStr = f.sourceString;
		return `${sStr}${iStr}.${fStr}`;
	},
	infinityLiteral(s, i) {
		return s.sourceString + i.sourceString;
	},
	lowercaseArityQualifiedIdentifier(c0, c, ip, _solidus, a) {
		const c0Str = c0.sourceString;
		const cStr = c.sourceString;
		const ipStr = ip.sourceString;
		const aStr = a.sourceString;
		if (ipStr !== '') {
			throw new Error(`lowercaseArityQualifiedIdentifier: ${ipStr}`);
		}
		return `_${c0Str}${cStr}_${aStr}`;
	},
	largeIntegerLiteral(s, i, _letterL) {
		const sStr = s.sourceString;
		let iStr = i.sourceString;
		return `${sStr}${iStr}n`;
	},
	lowercaseIdentifier(c0, c, ip) {
		const c0Str = c0.sourceString;
		const cStr = c.sourceString;
		const ipStr = ip.sourceString;
		if (ipStr !== '') {
			throw new Error(`lowercaseIdentifier: ${ipStr}`);
		}
		return `_${c0Str}${cStr}`;
	},
	reservedIdentifier(id) {
		switch (id.sourceString) {
			case 'nil':
				return 'null';
			case 'true':
				return 'true';
			case 'false':
				return 'false';
			default:
				throw new Error('rewrite_core_js: reservedIdentifier?');
		}
	},
	singleQuotedStringLiteral(_l, s, _r) {
		return `'${quoteNewLines(s.sourceString)}'`;
	},
	systemVariableIdentifier(p, k) {
		return p.sourceString + k.sourceString;
	},
	unqualifiedIdentifier(c0, c, ip) {
		const c0Str = c0.sourceString;
		const cStr = c.sourceString;
		const ipStr = ip.sourceString;
		if (ipStr !== '') {
			throw new Error(`unqualifiedIdentifier: ${ipStr}`);
		}
		return `_${c0Str}${cStr}`;
	},
	unusedVariableIdentifier(_underscore) {
		return rewrite.genPackageSym('__SplUnused');
	},
	uppercaseIdentifier(c0, c) {
		const c0Str = c0.sourceString;
		const cStr = c.sourceString;
		return `_${c0Str}${cStr}`;
	},

	EmptyListOf() {
		return '';
	},
	NonemptyListOf(first, _sep, rest) {
		return `${first.asJs}; ${rest.children.map((c) => c.asJs).join('; ')}`;
	},

	_iter(...children) {
		return children.map((c) => c.asJs).join('');
	},
	_terminal() {
		return this.sourceString;
	},
};

slSemantics.addAttribute('asJs', asJs);

const arityOf: ohm.ActionDict<number> = {
	ArgumentsWithoutAnnotations(names, _) {
		return names.children.length;
	},
	NonEmptyParameterList(_l, sq, _r) {
		return sq.asIteration().children.length;
	},
	ParameterList(_l, sq, _r) {
		return sq.asIteration().children.length;
	},

	_iter(...children) {
		return children.map(
			(c) => c.arityOf,
		).reduce(
			(a, b) => a + b,
			0,
		);
	},
};

slSemantics.addAttribute('arityOf', arityOf);

function slFirstLineComment(slText: string): string | null {
	if (slText.startsWith('/*')) {
		const index = slText.indexOf('*/');
		return (index > 0) ? slText.slice(2, index) : null;
	} else {
		return null;
	}
}

// Preserve first line comment for Requires information in .cache
export function rewriteSlToJs(slText: string): string {
	const slCoreText = rewriteSlToCore(slText);
	// console.debug('rewriteSlToJs', slText, slCoreText);
	const jsText = slParse(slCoreText).asJs;
	const slComment = slFirstLineComment(slText);
	if (slComment) {
		return `/* ${slComment} */\n\n` + jsText;
	} else {
		return jsText;
	}
}

export function rewriteSlToJsFor(packageName: string, slText: string): string {
	let jsText: string;
	rewrite.initializeRewriteContext(packageName);
	try {
		jsText = rewriteSlToJs(slText);
		rewrite.initializeRewriteContext('*UnknownPackage*');
		return jsText;
	} catch (err) {
		rewrite.initializeRewriteContext('*UnknownPackage*');
		throw new Error('rewriteSlToJsFor: Rewrite failed: ', { cause: err });
	}
}
