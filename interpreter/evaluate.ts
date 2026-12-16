import * as rewrite from './rewrite-core-to-js.ts';

// True if the input string contains only blanks.
function onlyBlanks(text: string): boolean {
	return text.trim().length == 0;
}

// Evaluate for named context (packageName).  Signals error conditions.
export function evaluateForSignalling(
	packageName: string,
	slText: string,
): unknown {
	// console.debug(`evaluate.ts>>evaluateForSignalling: ${packageName}, ${slText}`);
	if (onlyBlanks(slText)) {
		throw new Error('Empty string');
	} else {
		const jsText = rewrite.rewriteSlToJsFor(packageName, slText);
		if (onlyBlanks(jsText)) {
			throw new Error(`Empty string after rewrite: ${slText}`);
		} else {
			try {
				// console.debug(`evaluate.ts>>evaluateForSignalling: ${jsText}`);
				// <https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/eval#never_use_direct_eval!>
				return eval?.(`"use strict"; ${jsText}`);
			} catch (err) {
				throw new Error('Evaluation failed', { cause: err });
			}
		}
	}
}

// Evaluate for named context (packageName).
// Traps error conditions and answers error values.
export function evaluateFor(
	packageName: string,
	slText: string
): unknown {
	// console.debug(`evaluateFor: ${packageName}, ${slText}`);
	try {
		return evaluateForSignalling(packageName, slText);
	} catch (err: unknown) {
		const errStr = err.toString();
		const errMsg =
			(err instanceof Error)
			? `${errStr} -> ${err.cause}`
			: errStr;
		console.error(
			`evaluateFor: ${packageName}: "${slText}": ${errMsg}`,
		);
		return err;
	}
}

export async function evaluateUrlFor(
	packageName: string,
	url: string,
): Promise<void> {
	// console.debug(`evaluateUrlFor: ${packageName} ${url}`);
	await fetch(url, { cache: 'no-cache' }).then(
		function (response) {
			return response.text();
		},
		function (reason) {
			throw new Error(
				`evaluateUrlFor: fetch failed: ${packageName}, ${url}, ${reason}`,
			);
		},
	).then(
		function (text) {
			return evaluateFor(packageName, text);
		},
		function (reason) {
			throw new Error(
				`evaluateUrlFor: response.text() failed: ${packageName}, ${url}, ${reason}`,
			);
		},
	);
}
