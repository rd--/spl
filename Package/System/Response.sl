Response! : [Object] {

	arrayBuffer { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(a.arrayBuffer());
		>
	}

	asMimeType { :self :mimeType :onError/0 |
		mimeType.caseOf(
			[
				'application/json' -> {
					self.json
				},
				'application/octet-stream' -> {
					self.byteArray
				},
				'text/plain' -> {
					self.text
				}
			]
		) {
			onError()
		}
	}

	asMimeType { :self :mimeType |
		self.asMimeType(mimeType) {
			self.error('Response>>asMimeType: unknown mimeType: ' ++ mimeType)
		}
	}

	binaryLargeObject { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(a.blob());
		>
	}

	body { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.body; /* ReadableStream */
		>
	}

	byteArray { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const r = a.arrayBuffer().then(
			function(b) {
				return new Uint8Array(b);
			}
		);
		return sl.slPromise(r);
		>
	}

	clone { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.clone(); /* Response */
		>
	}

	headers { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.headers; /* Headers */
		>
	}

	isBodyUsed { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(a.bodyUsed);
		>
	}

	isOkay { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(a.ok);
		>
	}

	json { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(a.json());
		>
	}

	status { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(a.status));
		>
	}

	statusText { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.statusText);
		>
	}

	text { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(a.text());
		>
	}

	type { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.type);
		>
	}

	url { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.url);
		>
	}

}

+[ArrayBuffer, BinaryLargeObject, ByteArray, Float32Array, Float64Array, String] {

	Response { :self :options |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_options);
		return new Response(a, b); /* Response */
		>
	}

	Response { :self |
		Response(
			self,
			(
				status: 200.0,
				statusText: '',
				headers: Record()
			)
		)
	}

}
