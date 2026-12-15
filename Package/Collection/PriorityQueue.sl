PriorityQueue! : [Object] {

	isEmpty { :self |
		self.size = 0
	}

	peek { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return p1.peek() || _nil;
		>
	}

	peekPriority { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return p1.peekValue() || _nil;
		>
	}

	pop! { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return p1.pop() || _nil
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
		const p1 = sl.primitiveValue(_self);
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
		const p1 = sl.primitiveValue(_self);
		p1.shrink();
		>
		nil
	}

	size { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.length));
		>
	}

	uncheckedPushWithPriority! { :self :item :priority |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_item);
		const p3 = sl.primitiveValue(_priority);
		p1.push(p2, p3);
		>
		nil
	}

}

+Void {

	PriorityQueue {
		<primitive:
		return new sl.PriorityQueue(); /* _PriorityQueue */
		>
	}

}
