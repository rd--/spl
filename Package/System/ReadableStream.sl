ReadableStream! : [Object] {

	isLocked { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return s.boolean(a.locked);
		>
	}

}
