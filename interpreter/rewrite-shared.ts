// Shared context and functions for spl->core, core->js and core->ast rewriters

import * as utility from './utilities.ts';

type SlProgramText = string; // Pre spl->core rewrite
type SlCoreProgramText = string; // Post spl->core rewrite

export const rewriteContext = {
	packageName: '*UnknownPackage*',
	packageSymCounter: 0,
};

export function initializeRewriteContext(name: string): void {
	rewriteContext.packageName = name;
	rewriteContext.packageSymCounter = 0;
}

export function genPackageSym(prefix: string): string {
	rewriteContext.packageSymCounter += 1;
	const sym = `${prefix}${rewriteContext.packageSymCounter}`;
	return sym;
}

export function genVarSym(): string {
	return genPackageSym('__SplVar');
}

export function rewriteInPlaceName(c0: string, c: string, ip: string): string {
	// console.debug('rewriteInPlaceName', [c0, c, ip]);
	const preInPlace = c0 + c;
	if (ip === '!') {
		return preInPlace + 'InPlace';
	}
	return preInPlace;
}

interface AsJs {
	asJs: string;
}

export function commaListJs<T extends AsJs>(a: T[]): string {
	return utility.commaList(a, (x) => x.asJs);
}

interface AsSl {
	asSl: string;
}

export function commaListSl<T extends AsSl>(a: T[]): string {
	return utility.commaList(a, (x) => x.asSl);
}
