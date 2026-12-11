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
