Html : [Object, Store, Equal] {

	| htmlString | <String>

	HtmlElement { :self :document |
		document.parseHtml(
			self.htmlString
		)
	}

	isDocument { :self |
		self.htmlString.beginsWith('<!DOCTYPE html>')
	}

	isFragment { :self |
		self.isDocument.not
	}

}

+String {

	Html { :self |
		uncheckedHtml(self)
	}

}

+List {

	integerPartitionsTable { :self |
		let period = self.anyOne.sum;
		let cell = { :c |
			c.isIntegerValuedNumber.ifFalse {
				self.error('integerPartitionsTable: not integer')
			};
			(c = 1).if {
				'<td>1</td>'
			} {
				'<td colspan="%">%</td>'.format([c, c])
			}
		};
		let row = { :r |
			(r.sum = period).ifFalse {
				self.error('integerPartitionsTable: row does not sum to period')
			};
			'<tr>%</tr>'.format([
				r.collect(cell/1).stringCatenate
			])
		};
		Html(
			'<table style="%">\n<tbody>\n%\n</tbody>\n</table>'.format([
				'width: 100%; border: solid 1px black',
				self.collect(row/1).unlines
			])
		)
	}

}
