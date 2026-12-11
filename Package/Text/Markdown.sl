/* Requires: Cache Do Tree */

Markdown : [Object, Equal, Cache, Do] {

	| source cache | <String>

	[Tree, markdownToTree] { :self |
		let items = [];
		self.do { :each |
			items.add!(Tree(each, []))
		};
		items.withIndexDo { :each :index |
			let value = each.value;
			{
				value['id'] = Float(index)
			}.assert;
			value.includesKey('parent').ifTrue {
				let parentId = Integer(value['parent']);
				items[parentId].addChild(each)
			}
		};
		items.first.do { :each |
			each.value.removeAllKeys!(['id', 'parent'])
		};
		items.first
	}

	codeBlocks { :self |
		let answer = [];
		self.do { :each |
			(each['type'] = 'codeBlock').ifTrue {
				let codeBlock = (contents: each['literal']);
				let annotation = each.includesKey('info').if {
					each['info']
				} {
					''
				};
				codeBlock['information'] := annotation;
				answer.add!(codeBlock)
			}
		};
		answer
	}

	do { :self :aFunction/1 |
		<primitive:
		const walker = _parseTree_1(_self).walker();
		let event = null;
		let id = 1.0;
		const nodeMap = new Map();
		while ((event = walker.next())) {
			if (event.entering) {
				const node = event.node;
				const item = Object.create(null);
				item.id = id;
				nodeMap.set(node, id)
				id = id + 1.0;
				if(node.parent) {
					item.parent = nodeMap.get(node.parent);
				}
				item.type = node.type;
				if(node.literal) {
					item.literal = node.literal;
				}
				if(node.type === 'link' || node.type === 'image') {
					item.destination = node.destination;
					item.title = node.title;
				}
				if(node.type === 'code_block' && node.info !== null && node.info !== '') {
					item.info = node.info;
				}
				if(node.type === 'heading') {
					item.level = node.level;
				}
				if(node.type === 'list') {
					item.listType = node.listType;
				}
				if(node.sourcepos) {
					item.sourcePosition = node.sourcepos;
				}
				switch(node.type) {
					case 'code_block': item.type = 'codeBlock'; break;
					case 'block_quote': item.type = 'blockQuote'; break;
					case 'emph': item.type = 'emphasis'; break;
					case 'html_block': item.type = 'htmlBlock'; break;
					case 'html_inline': item.type = 'htmlInline'; break;
					case 'item': item.type = 'listItem'; break;
					case 'linebreak': item.type = 'lineBreak'; break;
					case 'softbreak': item.type = 'softBreak'; break;
					case 'thematic_break': item.type = 'thematicBreak'; break;
				}
				_aFunction_1(
					sl.slInferType(item, 'Markdown>>do')
				);
			}
		}
		>
		nil
	}

	elements { :self |
		self.cached('elements') {
			self.items
		}
	}

	htmlString { :self |
		self.cached('htmlString') {
			self.uncheckedHtmlString
		}
	}

	indentedCodeBlocks { :self |
		let answer = [];
		let previous = '';
		let inBlock = false;
		let block = [];
		self.lines.do { :current |
			(current.isNotEmpty & {
				current.first.isTab & {
					previous.isEmpty & {
						inBlock.not
					}
				}
			}).ifTrue {
				inBlock := true
			};
			(current.isEmpty & {
				previous.isNotEmpty & {
					previous.first.isTab & {
						inBlock
					}
				}
			}).ifTrue {
				answer.add!(block.copy);
				block.removeAll!;
				inBlock := false
			};
			inBlock.ifTrue {
				block.add!(current)
			};
			previous := current
		};
		answer
	}

	isEqualBy { :self :anObject :aFunction/2 |
		anObject.isMarkdown & {
			aFunction(self.source, anObject.source)
		}
	}

	lines { :self |
		self.cached('lines') {
			self.source.lines
		}
	}

	markdownString { :self |
		self.source
	}

	parseTree { :self |
		self.cached('parseTree') {
			self.uncheckedParseTree
		}
	}

	printString { :self |
		'<Markdown>'
	}

	uncheckedHtmlString { :self |
		<primitive:
		const w = new commonmark.HtmlRenderer();
		const t = _parseTree_1(_self);
		const r = w.render(t);
		return sl.slString(r);
		>
	}

	uncheckedParseTree { :self |
		<primitive:
		const p = new commonmark.Parser({smart: true});
		const s = _source_1(_self);
		const t = p.parse(s);
		return sl.slOpaqueObject(t, 'Markdown>>uncheckedParseTree');
		>
	}

}

+String {

	Markdown { :self |
		uncheckedMarkdown(self, Record())
	}

	isCodeFence { :self |
		self.beginsWith('~~~') | {
			self.beginsWith('```')
		}
	}

	isCodeFence { :self :letter |
		self.beginsWith(
			letter.repeat(3L)
		)
	}

	markdownToHtml { :self |
		Markdown(self).htmlString
	}

}
