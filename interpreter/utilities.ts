import * as host from './host.ts';

export function commaList<T>(x: T[], f: (y: T) => string): string {
	return mapJoin(x, f, ', ');
}

export function deleteUnderscores(x: string): string {
	return x.replaceAll('_', '');
}

export function deleteLeadingZeroes(x: string): string {
	return x.replace(/^0+(?!\.|$)/, '');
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

export function getSplConfigurationDirectory(): string {
	return [getSplDirectory(), 'data', 'config'].join('/');
}

export function getSplDirectory(): string {
	return host.environmentVariableGet('SplDirectory') || '?';
}

export function isSplArityQualifiedName(x: string): boolean {
	return x.includes('/');
}

export function isSplTraitName(x: string): boolean {
	return x.startsWith('@');
}

export function mapJoin<T>(
	x: T[],
	f: (y: T) => string,
	s: string,
): string {
	return x.map(f).join(s);
}

export function pathBaseName(path: string): string {
	return path.split(/[\\/]/).pop() || '';
}

export function pathWithoutAnyExtension(path: string): string {
	const baseName = pathBaseName(path);
	if (baseName === '') {
		return '';
	} else {
		const index = baseName.indexOf('.');
		if (index < 1) {
			return baseName;
		} else {
			return baseName.slice(0, index);
		}
	}
}

export function simplifyIntegerDigits(x: string): string {
	return deleteLeadingZeroes(
		deleteUnderscores(x),
	);
}
