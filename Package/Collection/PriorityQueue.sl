PriorityQueue! : [Object] {

	isEmpty { :self |
		self.size = 0
	}

	peek { :self |
		<primitive:
		const p1 = _self;
		return p1.peek() || null;
		>
	}

	peekPriority { :self |
		<primitive:
		const p1 = _self;
		return p1.peekValue() || null;
		>
	}

	pop! { :self |
		<primitive:
		const p1 = _self;
		return p1.pop() || null
		>
	}

	pseudoSlotNameList { :self |
		['size']
	}

	pushAllWithPriority! { :self :associationsList |
		associationsList.do { :each |
			self.pushWithPriority!(each.key, each.value)
		}
	}

	pushWithPriority! { :self :item :priority Float |
		self.uncheckedPushWithPriority!(item, priority)
	}

	removeAll! { :self |
		<primitive:
		const p1 = _self;
		p1.clear();
		>
		nil
	}

	removeAllAndShrink! { :self |
		self.removeAll!;
		self.shrink!
	}

	shrink! { :self |
		<primitive:
		const p1 = _self;
		p1.shrink();
		>
		nil
	}

	size { :self |
		<primitive:	/* (PriorityQueue) -> Integer */
		const p1 = _self;
		return BigInt(p1.length);
		>
	}

	uncheckedPushWithPriority! { :self :item :priority |
		<primitive:
		const p1 = _self;
		const p2 = _item;
		const p3 = _priority;
		p1.push(p2, p3);
		>
		nil
	}

}

+Void {

	PriorityQueue {
		<primitive:
		return new sl.PriorityQueue();
		>
	}

}
