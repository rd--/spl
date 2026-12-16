/* Requires: ArrayBuffer BinaryLargeObject ByteArray Float32Array Float64Array String */

Response! : [Object] {

	arrayBuffer { :self |
		<primitive:	/* (Response) -> Promise<ArrayBuffer> */
		const p1 = _self;
		return p1.arrayBuffer();
		>
	}

	binaryLargeObject { :self |
		<primitive:	/* (Response) -> Promise<BinaryLargeObject> */
		const p1 = _self;
		return p1.blob();
		>
	}

	body { :self |
		<primitive:	/* (Response) -> ReadableStream */
		const p1 = _self;
		return p1.body;
		>
	}

	byteArray { :self |
		<primitive: /* (Response) -> Promise<ByteArray> */
		const p1 = _self;
		return p1.arrayBuffer().then(
			function(x) {
				return new Uint8Array(x);
			}
		);
		>
	}

	clone { :self |
		<primitive: /* (Response) -> Response */
		const p1 = _self;
		return p1.clone();
		>
	}

	headers { :self |
		<primitive: /* (Response) -> Headers */
		const p1 = _self;
		return p1.headers;
		>
	}

	isBodyUsed { :self |
		<primitive: /* (Response) -> Boolean */
		const p1 = _self;
		return p1.bodyUsed;
		>
	}

	isOkay { :self |
		<primitive: /* (Response) -> Boolean */
		const p1 = _self;
		return p1.ok;
		>
	}

	json { :self |
		<primitive: /* (Response) -> Promise<Json> */
		const p1 = _self;
		return p1.json();
		>
	}

	status { :self |
		<primitive: /* (Response) -> Integer */
		const p1 = _self;
		return BigInt(p1.status);
		>
	}

	statusText { :self |
		<primitive: /* (Response) -> String */
		const p1 = _self;
		return p1.statusText;
		>
	}

	text { :self |
		<primitive: /* (Response) -> Promise<String> */
		const p1 = _self;
		return p1.text();
		>
	}

	toMimeType { :self :mimeType :onError/0 |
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

	toMimeType { :self :mimeType |
		self.toMimeType(mimeType) {
			self.error('Response>>toMimeType: unknown mimeType', [mimeType])
		}
	}

	type { :self |
		<primitive: /* (Response) -> String */
		const p1 = _self;
		return p1.type;
		>
	}

	url { :self |
		<primitive: /* (Response) -> String */
		const p1 = _self;
		return p1.url;
		>
	}

}

+[ArrayBuffer, BinaryLargeObject, ByteArray, Float32Array, Float64Array, String] {

	Response { :self :options |
		<primitive:	/* (BinaryLargeObject, Record) -> Response */
		const p1 = _self;
		const p2 = _options;
		return new Response(p1, p2);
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
