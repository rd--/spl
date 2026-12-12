// Shared context and functions for spl->core, core->js and core->ast rewriters

type SlProgramText = string; // Pre spl->core rewrite
type SlCoreProgramText = string; // Post spl->core rewrite

export const rewriteContext = {
	packageName: '*UnknownPackage*',
	packageSymCounter: 0,
	methodBodyInitialSourceTable: new Map<SlCoreProgramText, SlProgramText>(),
};

export function initializeRewriteContext(name: string): void {
	rewriteContext.packageName = name;
	rewriteContext.packageSymCounter = 0;
	rewriteContext.methodBodyInitialSourceTable.clear();
}

export function genPackageSym(prefix: string): string {
	rewriteContext.packageSymCounter += 1;
	const sym = `${prefix}${rewriteContext.packageSymCounter}`;
	return sym;
}

export function genVarSym(): string {
	return genPackageSym('__SplVar');
}

export function deleteUnderscores(text: string): string {
	return text.replaceAll('_', '');
}

export function deleteLeadingZeroes(s: string): string {
	return s.replace(/^0+(?!\.|$)/, '');
}

export function rewriteInPlaceName(c0: string, c: string, ip: string): string {
	// console.debug('rewriteInPlaceName', [c0, c, ip]);
	const preInPlace = c0 + c;
	if (ip === '!') {
		return preInPlace + 'InPlace';
	}
	return preInPlace;
}

export function procList<T>(
	nodeArray: T[],
	fn: (x: T) => string,
	sep: string,
): string {
	return nodeArray.map(fn).join(sep);
}

export function commaList<T>(nodeArray: T[], fn: (x: T) => string): string {
	return procList(nodeArray, fn, ', ');
}

interface AsJs {
	asJs: string;
}

export function commaListJs<T extends AsJs>(nodeArray: T[]): string {
	return commaList(nodeArray, (e) => e.asJs);
}

interface AsSl {
	asSl: string;
}

export function commaListSl<T extends AsSl>(nodeArray: T[]): string {
	return commaList(nodeArray, (e) => e.asSl);
}

export function dropFirstLetter(x: string): string {
	return x.substring(1);
}

export function dropLastLetter(x: string): string {
	return x.substring(0, x.length - 1);
}

export function dropFirstAndLastLetters(x: string): string {
	return x.substring(1, x.length - 1);
}

export function simplifyIntegerDigits(x: string): string {
	return deleteLeadingZeroes(
		deleteUnderscores(x),
	);
}

export function encodeStringBase64(x: string): string {
	const byteArray = new TextEncoder().encode(
		x.normalize('NFC'),
	);
	return byteArray.toBase64(
		{
			alphabet: 'base64',
			omitPadding: false,
		},
	);
}

export function decodeStringBase64(x: string): string {
	const byteArray = Uint8Array.fromBase64(
		x,
		{
			alphabet: 'base64',
			lastChunkHandling: 'strict',
		},
	);
	return new TextDecoder('utf-8')
		.decode(byteArray)
		.normalize('NFC');
}
