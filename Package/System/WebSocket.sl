/* Requires: EventTarget Url */

WebSocket! : [Object, EventTarget] {

	binaryType { :self |
		<primitive:	/* (WebSocket) -> String */
		const p1 = _self;
		return p1.binaryType;
		>
	}

	binaryType { :self :aString |	/* (WebSocket, String) -> Nil */
		<primitive:
		const p1 = _self;
		const p2 = _aString;
		p1.binaryType = p2;
		>
		nil
	}

	bufferedAmount { :self |
		<primitive:	/* (WebSocket) -> Integer */
		const p1 = _self;
		return BigInt(p1.bufferedAmount);
		>
	}

	close { :self |
		<primitive:	/* (WebSocket) -> Nil */
		const p1 = _self;
		p1.close();
		>
		nil
	}

	close { :self :code :reason |
		<primitive:	/* (WebSocket, Integer, String) -> Nil */
		const p1 = _self;
		const p2 = _code;
		const p3 = _reason;
		p1.close(Number(p2), p3);
		>
		nil
	}

	extensions { :self |
		<primitive:	/* (WebSocket) -> String */
		const p1 = _self;
		return p1.extensions;
		>
	}

	onClose { :self :aFunction/1 |
		<primitive:	/* (WebSocket, Function) -> Nil */
		const p1 = _self;
		const p2 = _aFunction_1;
		p1.onclose = p2;
		>
		nil
	}

	onMessage { :self :aFunction/1 |
		<primitive:	/* (WebSocket, Function) -> Nil */
		const p1 = _self;
		const p2 = _aFunction_1;
		p1.onmessage = p2;
		>
		nil
	}

	onOpen { :self :aFunction |
		self.uncheckedOnOpen { :event |
			aFunction.cull(event)
		}
	}

	protocol { :self |
		<primitive:	/* (WebSocket) -> String */
		const p1 = _self;
		return p1.protocol;
		>
	}

	readyState { :self |
		<primitive:	/* (WebSocket) -> Integer */
		const p1 = _self;
		return BigInt(p1.readyState);
		>
	}

	send { :self :data |
		<primitive:	/* (WebSocket, ByteArray) -> Nil */
		const p1 = _self;
		const p2 = _data;
		p1.send(p2);
		>
		nil
	}

	uncheckedOnOpen { :self :aFunction/1 |
		<primitive:	/* (WebSocket, Function) -> Nil */
		const p1 = _self;
		const p2 = _aFunction_1;
		p1.onopen = p2;
		>
		nil
	}

	url { :self |
		<primitive:	/* (WebSocket) -> String */
		const p1 = _self;
		return p1.url;
		>
	}

}

+[String, URL] {

	WebSocket { :self |
		<primitive: 	/* (Url) -> WebSocket */
		const p1 = _self;
		return new WebSocket(p1);
		>
	}

	WebSocket { :self :protocols |
		<primitive: /* _ */ 	/* (Url, String[]) -> WebSocket */
		const p1 = _self;
		const p2 = _protocols;
		return new WebSocket(p1, p2);
		>
	}

}
