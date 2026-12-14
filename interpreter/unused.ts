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

// Spl does not promote small integers on overflow.
// The mechanism exists to report unintended overflow.
// It is not always on because some floating point calculations do in fact overflow.
// The Help/Reference documentation tests do, however, run without overflow.
export function checkSmallIntegerOverflow(
	a: number,
	b: number,
	x: number,
	o: string,
	f: Function,
): number | bigint {
	/*if (
		Number.isSafeInteger(a)
			&& Number.isSafeInteger(b)
			&& !Number.isSafeInteger(x)
	) {
		const y = f(BigInt(a), BigInt(b));
		console.debug(`**** Check Small Integer Overflow: ${a} ${o} ${b} = ${x}: True answer ${y}L`);
		// throw new Error('checkSmallIntegerOverflow: overflow');
		return x;
	}*/
	return x;
}
