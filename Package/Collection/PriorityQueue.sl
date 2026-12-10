PriorityQueue! : [Object] {

	isEmpty { :self |
		self.size = 0
	}

	peek { :self |
		<primitive:
		return _self.peek() || null;
		>
	}

	peekPriority { :self |
		<primitive:
		return _self.peekValue() || null;
		>
	}

	pop! { :self |
		<primitive:
		return _self.pop();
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

	pushWithPriority! { :self :item :priority |
		<primitive:
		return _self.push(
			_item,
			sl.jsIntegerOrFloatToFloat(_priority)
		);
		>
	}

	removeAll! { :self |
		<primitive:
		_self.clear();
		>
		nil
	}

	removeAllAndShrink! { :self |
		self.removeAll!;
		self.shrink!
	}

	shrink! { :self |
		<primitive:
		return _self.shrink();
		>
	}

	size { :self |
		<primitive:
		return sl.jsFloatToInteger(
			_self.length
		);
		>
	}

}

+Void {

	PriorityQueue {
		<primitive:
		return new sl.PriorityQueue();
		>
	}

}
