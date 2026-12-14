/* Requires: EventTarget Url */

WebSocket! : [Object, EventTarget] {

	binaryType { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _String(p1.binaryType);
		>
	}

	binaryType { :self :aString |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_aString);
		p1.binaryType = p2;
		>
		self
	}

	bufferedAmount { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.bufferedAmount));
		>
	}

	close { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		p1.close();
		>
		nil
	}

	close { :self :code :reason |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_code);
		const p3 = sl.primitiveValue(_reason);
		p1.close(Number(p2), p3);
		>
		nil
	}

	extensions { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _String(p1.extensions);
		>
	}

	onClose { :self :aFunction/1 |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_aFunction_1);
		p1.onclose = p2;
		>
		self
	}

	onMessage { :self :aFunction/1 |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_aFunction_1);
		p1.onmessage = p2;
		>
		self
	}

	onOpen { :self :aFunction |
		self.uncheckedOnOpen { :event |
			aFunction.cull(event)
		}
	}

	protocol { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _String(p1.protocol);
		>
	}

	readyState { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.readyState));
		>
	}

	send { :self :data |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_data);
		p1.send(p2);
		>
		nil
	}

	uncheckedOnOpen { :self :aFunction/1 |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_aFunction_1);
		p1.onopen = p2;
		>
		nil
	}

	url { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _String(p1.url);
		>
	}

}

+[String, URL] {

	WebSocket { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return new WebSocket(p1); /* _WebSocket */
		>
	}

	WebSocket { :self :protocols |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_protocols);
		return new WebSocket(p1, p2); /* _WebSocket */
		>
	}

}
