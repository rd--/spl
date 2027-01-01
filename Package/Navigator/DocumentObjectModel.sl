/* Requires: BinaryLargeObject Event EventTarget */

@AbstractRange {

}

@AnimationTimeline {

	currentTime { :self |
		<primitive:
		return _self.currentTime;
		>
	}

}

@CharacterData {

	data { :self |
		<primitive:
		return _self.data;
		>
	}

	length { :self |
		<primitive:
		return _self.length;
		>
	}

}

@CssProperties {

	at { :self :name |
		self.getPropertyValue(name)
	}

	cssText { :self |
		<primitive:
		return _self.cssText;
		>
	}

	cssTextMutate! { :self :aString |
		<primitive:
		return _self.cssText = _aString;
		>
	}

	getPropertyPriority { :self :name |
		<primitive:
		return _self.getPropertyPriority();
		>
	}

	getPropertyValue { :self :name |
		<primitive:
		return _self.getPropertyValue(_name);
		>
	}

	length { :self |
		<primitive:
		return _self.length;
		>
	}

	put! { :self :name :value |
		self.setProperty(name, value, '')
	}

	removeProperty { :self :name |
		<primitive:
		return _self.removeProperty(_name);
		>
	}

	setProperties { :self :aDictionary |
		aDictionary.withIndexDo { :value :key |
			self.setProperty(key, value, '')
		}
	}

	setProperty { :self :name :value :priority |
		<primitive:
		return _self.setProperty(_name, _value, _priority);
		>
	}

}

@CssRule {

	cssText { :self |
		<primitive:
		return _self.cssText;
		>
	}

}

@Document {

	adoptedStyleSheetsMutate! { :self :styleSheets |
		<primitive:
		_self.adoptedStyleSheets = _styleSheets;
		>
		nil
	}

	body { :self |
		<primitive:
		return _self.body;
		>
	}

	createElement { :self :tagName |
		<primitive:
		return _self.createElement(_tagName);
		>
	}

	createElement { :self :tagName :attributeDictionary |
		let element = self.createElement(tagName);
		element.setAttributes(attributeDictionary);
		element
	}

	createElementNS { :self :namespaceURI :qualifiedName |
		<primitive:
		return _self.createElementNS(_namespaceURI, _qualifiedName);
		>
	}

	createRange { :self |
		<primitive:
		return _self.createRange();
		>
	}

	createTextNode { :self :aString |
		<primitive:
		return _self.createTextNode(_aString);
		>
	}

	defaultView { :self |
		<primitive:
		return _self.defaultView;
		>
	}

	documentElement { :self |
		<primitive:
		return _self.documentElement;
		>
	}

	getElementById { :self :aString |
		<primitive:
		return _self.getElementById(_aString);
		>
	}

	getSelection { :self |
		<primitive:
		return _self.getSelection();
		>
	}

	importNode { :self :externalNode :deep |
		<primitive:
		return _self.importNode(_externalNode, _deep);
		>
	}

	parseHtml { :self :aString |
		let template = self.createElement('template');
		template.innerHtml := aString;
		(template.content.childNodes.length = 1).if {
			template.content.firstChild
		} {
			self.error('parseHtml: not singular node')
		}
	}

	querySelector { :self :aString |
		<primitive:
		return _self.querySelector(_aString);
		>
	}

	querySelectorAll { :self :aString |
		<primitive:
		return _self.querySelectorAll(_aString);
		>
	}

	styleSheetList { :self |
		<primitive:
		return [..._self.styleSheets];
		>
	}

	styleSheets { :self |
		<primitive:
		return _self.styleSheets;
		>
	}

	timeline { :self |
		<primitive:
		return _self.timeline;
		>
	}

	visibilityState { :self |
		<primitive:
		return _self.visibilityState;
		>
	}

}

+String {

	createElement { :self |
		system.window.document.createElement(self)
	}

	createElement { :self :attributeDictionary |
		system.window.document.createElement(self, attributeDictionary)
	}

	getElementById { :self |
		system.window.document.getElementById(self)
	}

	querySelector { :self |
		system.window.document.querySelector(self)
	}

}

@DOMMatrixReadOnly {

	is2D { :self |
		<primitive:
		return _self.is2D;
		>
	}

	isIdentity { :self |
		<primitive:
		return _self.isIdentity;
		>
	}

	transformPoint { :self :point |
		<primitive:
		return _self.transformPoint(_point);
		>
	}

}

@DOMPointReadOnly {

	matrixTransform { :self :matrix |
		<primitive:
		return _self.matrixTransform(_matrix);
		>
	}

	w { :self |
		<primitive:
		return _self.w;
		>
	}

	x { :self |
		<primitive:
		return _self.x;
		>
	}

	y { :self |
		<primitive:
		return _self.y;
		>
	}

	z { :self |
		<primitive:
		return _self.z;
		>
	}

}

@Element {

	append { :self :aList |
		<primitive:
		return _self.append(..._aList);
		>
	}

	attributes { :self |
		<primitive:
		return _self.attributes;
		>
	}

	childElementCount { :self |
		<primitive:
		return _self.childElementCount;
		>
	}

	children { :self |
		<primitive:
		return _self.children;
		>
	}

	classList { :self |
		<primitive:
		return _self.classArray;
		>
	}

	className { :self |
		<primitive:
		return _self.className;
		>
	}

	classNameMutate! { :self :aString |
		<primitive:
		return _self.className = _aString;
		>
	}

	getAttribute { :self :name |
		<primitive:
		return _self.getAttribute(_name);
		>
	}

	getBoundingClientRect { :self |
		<primitive:
		return _self.getBoundingClientRect();
		>
	}

	hasPointerCapture { :self :pointerId |
		<primitive:
		return _self.hasPointerCapture(pointerId);
		>
	}

	id { :self |
		<primitive:
		return _self.id;
		>
	}

	innerHtml { :self |
		<primitive:
		return _self.innerHTML;
		>
	}

	innerHtmlMutate! { :self :aString |
		<primitive:
		return _self.innerHTML = _aString;
		>
	}

	insertAdjacentElement { :self :position :element |
		<primitive:
		return _self.insertAdjacentElement(_position, _element);
		>
	}

	insertAdjacentHtml { :self :position :text |
		<primitive:
		return _self.insertAdjacentHTML(_position, _text);
		>
	}

	insertAdjacentText { :self :where :data |
		<primitive:
		return _self.insertAdjacentText(_where, _data);
		>
	}

	localName { :self |
		<primitive:
		return _self.localName;
		>
	}

	matches { :self :selectors |
		<primitive:
		return _self.matches(_selectors);
		>
	}

	nextElementSibling { :self |
		<primitive:
		return _self.nextElementSibling;
		>
	}

	outerHtml { :self |
		<primitive:
		return _self.outerHTML;
		>
	}

	outerHtmlMutate! { :self :aString |
		<primitive:
		return _self.outerHTML = _aString;
		>
	}

	previousElementSibling { :self |
		<primitive:
		return _self.previousElementSibling;
		>
	}

	releasePointerCapture { :self :pointerId |
		<primitive:
		return _self.releasePointerCapture(_pointerId);
		>
	}

	remove { :self |
		<primitive:
		return _self.remove();
		>
	}

	removeAllChildren! { :self |
		self.children.htmlCollectionToList.do { :each |
			each.remove
		}
	}

	removeAttribute { :self :aString |
		<primitive:
		return _self.removeAttribute(_aString);
		>
	}

	setAttribute { :self :name :value |
		<primitive:
		return _self.setAttribute(_name, _value);
		>
	}

	setAttributeNS { :self :namespace :name :value |
		<primitive:
		return _self.setAttributeNS(_namespace, _name, _value);
		>
	}

	setAttributes { :self :aDictionary |
		aDictionary.withIndexDo { :value :key |
			self.setAttribute(key, value)
		}
	}

	setAttributesNS { :self :namespace :aDictionary |
		aDictionary.withIndexDo { :value :key |
			self.setAttributeNS(namespace, key, value)
		}
	}

	setPointerCapture { :self :pointerId |
		<primitive:
		return _self.setPointerCapture(_pointerId);
		>
	}

	tagName { :self |
		<primitive:
		return _self.tagName;
		>
	}

}

@HtmlCollection {

	[List, htmlCollectionToList] { :self |
		<primitive:
		return Array.from(_self);
		>
	}

	at { :self :anInteger |
		/* One-indexed */
		self.item(anInteger - 1)
	}

	item { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.item(p2);
		>
	}

	length { :self |
		<primitive:
		return _self.length;
		>
	}

	namedItem { :self :aString |
		<primitive:
		return _self.namedItem(_aString);
		>
	}

}

@HtmlElement {

	accessKey { :self |
		<primitive:
		return _self.accessKey;
		>
	}

	accessKeyMutate! { :self :aString |
		<primitive:
		return _self.accessKey = _aString;
		>
	}

	blur { :self |
		<primitive:
		return _self.blur();
		>
	}

	click { :self |
		<primitive:
		return _self.click();
		>
	}

	computedStyle { :self |
		<primitive:
		return globalThis.getComputedStyle(_self);
		>
	}

	contentEditable { :self |
		<primitive:
		return _self.contentEditable;
		>
	}

	contentEditableMutate! { :self :aString |
		<primitive:
		return _self.contentEditable = _aString;
		>
	}

	crossOrigin { :self |
		/* Valid at <audio>, <img>, <link>, <script>, and <video> */
		<primitive:
		return _self.crossorigin;
		>
	}

	crossOriginMutate! { :self :aString |
		<primitive:
		return _self.crossorigin = _aString;
		>
	}

	focus { :self :options |
		<primitive:
		return _self.focus(options);
		>
	}

	focus { :self |
		<primitive:
		return _self.focus();
		>
	}

	innerText { :self |
		<primitive:
		return _self.innerText;
		>
	}

	innerTextMutate! { :self :aString |
		<primitive:
		return _self.innerText = _aString;
		>
	}

	isContentEditable { :self |
		<primitive:
		return _self.isContentEditable;
		>
	}

	isHtmlElement { :self |
		true
	}

	style { :self |
		<primitive:
		return _self.style;
		>
	}

	tabIndex { :self |
		<primitive:
		return _self.tabIndex;
		>
	}

	tabIndexMutate! { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.tabIndex = p2;
		>
	}

	title { :self |
		<primitive:
		return _self.title;
		>
	}

	titleMutate! { :self :aString |
		<primitive:
		return _self.title = _aString;
		>
	}

}

+@Object {

	isHtmlElement { :self |
		false
	}

}

@MouseEvent {

	buttons { :self |
		<primitive:
		return _self.buttons;
		>
	}

	clientX { :self |
		<primitive:
		return _self.clientX;
		>
	}

	clientY { :self |
		<primitive:
		return _self.clientY;
		>
	}

	layerX { :self |
		<primitive:
		return _self.layerX;
		>
	}

	layerY { :self |
		<primitive:
		return _self.layerY;
		>
	}

	movementX { :self |
		<primitive:
		return _self.movementX;
		>
	}

	movementY { :self |
		<primitive:
		return _self.movementY;
		>
	}

	offsetX { :self |
		<primitive:
		return _self.offsetX;
		>
	}

	offsetY { :self |
		<primitive:
		return _self.offsetY;
		>
	}

	pageX { :self |
		<primitive:
		return _self.pageX;
		>
	}

	pageY { :self |
		<primitive:
		return _self.pageY;
		>
	}

	screenX { :self |
		<primitive:
		return _self.screenX;
		>
	}

	screenY { :self |
		<primitive:
		return _self.screenY;
		>
	}

	x { :self |
		<primitive:
		return _self.x;
		>
	}

	y { :self |
		<primitive:
		return _self.y;
		>
	}

}

@Node {

	appendChild { :self :aChild |
		<primitive:
		return _self.appendChild(_aChild);
		>
	}

	appendChildren { :self :aList |
		aList.do { :each |
			self.appendChild(each)
		}
	}

	childNodes { :self |
		<primitive:
		return _self.childNodes;
		>
	}

	cloneNode { :self :deep |
		<primitive:
		return _self.cloneNode(_deep);
		>
	}

	firstChild { :self |
		<primitive:
		return _self.firstChild;
		>
	}

	isAllWhiteSpace { :self |
		self.textContent.isAllWhiteSpace
	}

	isAttribute { :self |
		self.nodeType = 2
	}

	isCData { :self |
		self.nodeType = 4
	}

	isComment { :self |
		self.nodeType = 8
	}

	isCommentOrWhiteSpace { :self |
		self.isComment | {
			self.isText & {
				self.isAllWhiteSpace
			}
		}
	}

	isElement { :self |
		self.nodeType = 1
	}

	isText { :self |
		self.nodeType = 3
	}

	nextSibling { :self |
		<primitive:
		return _self.nextSibling;
		>
	}

	nodeType { :self |
		<primitive:
		return _self.nodeType;
		>
	}

	nodeValue { :self |
		<primitive:
		return _self.nodeValue;
		>
	}

	normalize { :self |
		<primitive:
		return _self.normalize();
		>
	}

	parentElement { :self |
		<primitive:
		return _self.parentElement;
		>
	}

	parentNode { :self |
		<primitive:
		return _self.parentNode;
		>
	}

	previousSibling { :self |
		<primitive:
		return _self.previousSibling;
		>
	}

	textContent { :self |
		<primitive:
		return _self.textContent;
		>
	}

	textContentMutate! { :self :aString |
		<primitive:
		return _self.textContent = _aString;
		>
	}

}

@StyleSheet {

	href { :self |
		<primitive:
		return _self.href;
		>
	}

	title { :self |
		<primitive:
		return _self.title;
		>
	}

	type { :self |
		<primitive:
		return _self.type;
		>
	}

}

@Text {

	assignedSlot { :self |
		<primitive:
		return _self.assignedSlot;
		>
	}

	splitText { :self :offset |
		<primitive:
		return _self.splitText(_offset);
		>
	}

	wholeText { :self |
		<primitive:
		return _self.wholeText;
		>
	}

}

@UiEvent {

}

Attr! : [Object, Node] {

	name { :self |
		<primitive:
		return _self.name;
		>
	}

	ownerElement { :self |
		<primitive:
		return _self.ownerElement;
		>
	}

	value { :self |
		<primitive:
		return _self.value;
		>
	}

}

CanvasGradient! : [Object] {

}

CanvasPattern! : [Object] {

}

CanvasRenderingContext2D! : [Object] {

	arcTo { :self :x1 :y1 :x2 :y2 :radius |
		<primitive:
		return _self.arcTo(_x1, _y1, _x2, _y2, _radius);
		>
	}

	ellipse { :self :x :y :radiusX :radiusY :rotation :startAngle :endAngle |
		<primitive:
		return _self.ellipse(_x, _y, _radiusX, _radiusY, _rotation, _startAngle, _endAngle);
		>
	}

	fill { :self |
		<primitive:
		return _self.fill();
		>
	}

	fillStyle { :self |
		<primitive:
		return _self.fillStyle;
		>
	}

	fillStyleMutate! { :self :anObject |
		<primitive:
		return _self.fillStyle = _anObject;
		>
	}

	moveTo { :self :x :y |
		<primitive:
		return _self.moveTo(_x, _y);
		>
	}

	rotate { :self :angle |
		<primitive:
		return _self.rotate(_angle);
		>
	}

	transform { :self :a :b :c :d :e :f |
		<primitive:
		return _self.transform(_a, _b, _c, _d, _e, _f);
		>
	}

	translate { :self :x :y |
		<primitive:
		return _self.translate(_x, _y);
		>
	}

}

ClipboardEvent! : [Object, Event] {

	clipboardData { :self |
		<primitive:
		return _self.clipboardData;
		>
	}

}

CSSFontFaceRule! : [Object, CssRule] {

	style { :self |
		<primitive:
		return _self.style;
		>
	}

}

CSSRuleList! : [Object] {

	at { :self :index |
		/* One-indexed */
		self.item(index - 1)
	}

	item { :self :index |
		<primitive:
		return _self.item(_index);
		>
	}

	length { :self |
		<primitive:
		return _self.length;
		>
	}

	size { :self |
		self.length
	}

}

CSSStyleDeclaration! /* Chromium */ : [Object, CssProperties] {

}

CSS2Properties! /* Firefox */ : [Object, CssProperties] {

}

CSSStyleRule! : [Object, CssRule] {

}

CSSStyleSheet! : [Object, StyleSheet] {

	cssRuleList { :self |
		<primitive:
		return [..._self.cssRules];
		>
	}

	cssRules { :self |
		<primitive:
		return _self.cssRules;
		>
	}

	deleteRule { :self :index |
		<primitive:
		return _self.deleteRule(_index);
		>
	}

	insertRule { :self :rule :index |
		<primitive:
		return _self.insertRule(_rule, _index);
		>
	}

	insertRule { :self :rule |
		<primitive:
		return _self.insertRule(_rule);
		>
	}

	replace { :self :text |
		<primitive:
		return _self.replace(_text);
		>
	}

	replaceSync { :self :text |
		<primitive:
		return _self.replaceSync(_text);
		>
	}

}

+Void {

	CssStyleSheet {
		<primitive:
		return new CSSStyleSheet();
		>
	}

}

+Record {

	CssStyleSheet { :options |
		<primitive:
		return new CSSStyleSheet(_options);
		>
	}

}

CustomEvent! : [Object, Event] {

	detail { :self |
		<primitive:
		return _self.detail;
		>
	}

}

DataTransfer! : [Object] {

	getData { :self :format |  <primitive:
		return _self.getData(_format);
		>
	}

}

+String {

	CustomEvent { :self :options |
		<primitive:
		return new CustomEvent(_self, _options);
		>
	}

}

DocumentFragment! : [Object, EventTarget, Node] {

}

DocumentTimeline! : [Object, AnimationTimeline] {

}

DOMMatrix! : [Object, DOMMatrixReadOnly] {

}

DOMMatrixReadOnly! : [Object, DOMMatrixReadOnly] {

}

+List {

	DOMMatrix { :self |
		<primitive:
		return new DOMMatrix(_self);
		>
	}

	DOMMatrixReadOnly { :self |
		<primitive:
		return new DOMMatrixReadOnly(_self);
		>
	}

}

DOMParser! : [Object] {

	parseFromString { :self :aString :mimeType |
		<primitive:
		return _self.parseFromString(_aString, _mimeType);
		>
	}

}

+Void {

	DOMParser {
		<primitive:
		return new DOMParser();
		>
	}

}

DOMPoint! : [Object, DOMPointReadOnly] {

}

DOMPointReadOnly! : [Object, DOMPointReadOnly] {

}

+Float {

	DOMPoint { :self :y :z :w |
		<primitive:
		return new DOMPoint(_self, _y, _z, _w);
		>
	}

	DOMPointReadOnly { :self :y :z :w |
		<primitive:
		return new DOMPointReadOnly(_self, _y, _z, _w);
		>
	}

}

+Record {

	DOMPointReadOnly { :self |
		<primitive:
		return DOMPointReadOnly.fromPoint(_self);
		>
	}

}

DocumentRange! : [Object, AbstractRange] {

	cloneRange { :self |
		<primitive:
		return _self.cloneRange();
		>
	}

	commonAncestorContainer { :self |
		<primitive:
		return _self.commonAncestorContainer;
		>
	}

	createContextualFragment { :self :tagString |
		<primitive:
		return _self.createContextualFragment(_tagString);
		>
	}

	deleteContents { :self |
		<primitive:
		return _self.deleteContents();
		>
	}

	endContainer { :self |
		<primitive:
		return _self.endContainer;
		>
	}

	endOffset { :self |
		/* One-indexed */
		<primitive:
		return _self.endOffset + 1;
		>
	}

	insertNode { :self :aNode |
		<primitive:
		return _self.insertNode(_aNode);
		>
	}

	isInTextAreaElement { :self |
		self.startContainer.isElement & {
			self.startContainer.childNodes[self.startOffset].isHTMLTextAreaElement
		}
	}

	selectNodeContents { :self :aNode |
		<primitive:
		return _self.selectNodeContents(_aNode);
		>
	}

	setEnd { :self :endNode :endOffset |
		/* One-indexed */
		<primitive:
		return _self.setEnd(_endNode, _endOffset - 1);
		>
	}

	setStart { :self :startNode :startOffset |
		/* One-indexed */
		<primitive:
		return _self.setStart(_startNode, _startOffset - 1);
		>
	}

	startContainer { :self |
		<primitive:
		return _self.startContainer;
		>
	}

	startOffset { :self |
		/* One-indexed */
		<primitive:
		return _self.startOffset + 1;
		>
	}

	toString { :self |
		<primitive:
		return _self.toString();
		>
	}

}

DOMRect! : [Object] {

	height { :self |
		<primitive:
		return _self.height;
		>
	}

	pseudoSlotNameList { :self |
		['x' 'y' 'width' 'height']
	}

	width { :self |
		<primitive:
		return _self.width;
		>
	}

	x { :self |
		<primitive:
		return _self.x;
		>
	}

	y { :self |
		<primitive:
		return _self.y;
		>
	}

}

DOMTokenList! : [Object] {

	add { :self :aString |
		<primitive:
		return _self.add(_aString);
		>
	}

	contains { :self :aString |
		<primitive:
		return _self.contains(_aString);
		>
	}

	remove { :self :aString |
		<primitive:
		return _self.remove(_aString);
		>
	}

}

HTMLBodyElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLButtonElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLCanvasElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	getContext { :self :contextType :contextAttributes |
		<primitive:
		return _self.getContext(_contextType, _contextAttributes);
		>
	}

	height { :self |
		<primitive:
		return _self.height;
		>
	}

	width { :self |
		<primitive:
		return _self.width;
		>
	}

}

HTMLCollection! : [Object, HtmlCollection] {

}

HTMLDialogElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	close { :self |
		<primitive:
		return _self.close();
		>
	}

	show { :self |
		<primitive:
		return _self.show();
		>
	}

	showModal { :self |
		<primitive:
		return _self.showModal();
		>
	}

}

HTMLDetailsElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLDivElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLDocument! : [Object, EventTarget, Node, Element, HtmlElement, Document] {

}

HTMLElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLHeadingElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLHtmlElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLImageElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	alt { :self |
		<primitive:
		return _self.value;
		>
	}

	complete { :self |
		<primitive:
		return _self.complete;
		>
	}

	height { :self |
		<primitive:
		return _self.height;
		>
	}

	src { :self |
		<primitive:
		return _self.src;
		>
	}

	srcMutate! { :self :url |
		<primitive:
		return _self.src = _url;
		>
	}

	width { :self |
		<primitive:
		return _self.width;
		>
	}

	x { :self |
		<primitive:
		return _self.x;
		>
	}

	y { :self |
		<primitive:
		return _self.y;
		>
	}

}

+Float {

	Image { :self :height |
		<primitive:
		return new Image(_self, _height);
		>
	}

}

HTMLInputElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	selectionEnd { :self |
		<primitive:
		return _self.selectionEnd;
		>
	}

	selectionStart { :self |
		<primitive:
		return _self.selectionStart;
		>
	}

	setSelectionRange { :self :selectionStart :selectionEnd |
		<primitive:
		return _self.setSelectionRange(selectionStart, selectionEnd);
		>
	}

	type { :self |
		<primitive:
		return _self.type;
		>
	}

	value { :self |
		<primitive:
		return _self.value;
		>
	}

	valueMutate! { :self :aValue |
		<primitive:
		return _self.value = _aValue;
		>
	}

}

HTMLLIElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLOptionsCollection! : [Object, HtmlCollection] {

}

HTMLOptionElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	index { :self |
		<primitive:
		return _self.index;
		>
	}

	label { :self |
		<primitive:
		return _self.label;
		>
	}

	selected { :self |
		<primitive:
		return _self.selected;
		>
	}

	text { :self |
		<primitive:
		return _self.text;
		>
	}

	textMutate! { :self :aString |
		<primitive:
		return _self.text = _aString;
		>
	}

	value { :self |
		<primitive:
		return _self.value;
		>
	}

	valueMutate! { :self :aString |
		<primitive:
		return _self.value = _aString;
		>
	}

}

HTMLParagraphElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLPreElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLSelectElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	add { :self :item :before |
		<primitive:
		return _self.add(_item, _before);
		>
	}

	deselect { :self |
		self.selectedIndex := -1
	}

	indexOf { :self :aString |
		aString.isEmpty.if {
			-1
		} {
			withReturn { :return/1 |
				0.toDo(self.length - 1) { :index |
					(self.options.item(index).value = aString).ifTrue {
						index.return
					}
				};
				-1
			}
		}
	}

	item { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.item(p2);
		>
	}

	labels { :self |
		<primitive:
		return _self.labels;
		>
	}

	length { :self |
		<primitive:
		return _self.length;
		>
	}

	lengthMutate! { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.length = p2;
		>
	}

	options { :self |
		<primitive:
		return _self.options;
		>
	}

	remove { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.remove(p2);
		>
	}

	removeAll! { :self |
		self.length := 0
	}

	select { :self :aString |
		self.selectedIndex := self.indexOf(aString)
	}

	selectedIndex { :self |
		<primitive:
		return _self.selectedIndex;
		>
	}

	selectedIndexMutate! { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.selectedIndex = p2;
		>
	}

	size { :self |
		<primitive:
		return _self.size;
		>
	}

	sizeMutate! { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.size = p2;
		>
	}

	type { :self |
		<primitive:
		return _self.type;
		>
	}

	value { :self |
		(self.selectedIndex = -1).if {
			''
		} {
			self.item(self.selectedIndex).value
		}
	}

}

HTMLSpanElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLTableElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	caption { :self |
		<primitive:
		return _self.caption;
		>
	}

	rows { :self |
		<primitive:
		return _self.rows;
		>
	}

	toHtmlTable { :self |
		self
	}

}

+List {

}

+Association {

	toHtmlRow { :self :toString/1 |
		self.keyAndValue.toHtmlRow(toString/1)
	}

}

+Record {

	toHtmlTable { :self :toString/1 |
		self.associations.toHtmlTable(toString/1)
	}

}

HTMLTableCellElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	cellIndex { :self |
		<primitive:
		return _self.cellIndex;
		>
	}

}

HTMLTableColElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLTableRowElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLTableSectionElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

HTMLTemplateElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	content { :self |
		<primitive:
		return _self.content;
		>
	}

}

HTMLTextAreaElement! : [Object, EventTarget, Node, Element, HtmlElement] {

	cols { :self |
		<primitive:
		return _self.cols;
		>
	}

	colsMutate! { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.cols = p2;
		>
	}

	readOnly { :self |
		<primitive:
		return _self.readOnly;
		>
	}

	readOnlyMutate! { :self :aBoolean |
		<primitive:
		return _self.readOnly = _aBoolean;
		>
	}

	rows { :self |
		<primitive:
		return _self.rows;
		>
	}

	rowsMutate! { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.rows = p2;
		>
	}

	selectionEnd { :self |
		<primitive:
		return _self.selectionEnd;
		>
	}

	selectionStart { :self |
		<primitive:
		return _self.selectionStart;
		>
	}

	setRangeText { :self :replacement :startSelection :endSelection :selectMode |
		<primitive:
		return _self.setRangeText(_replacement, _startSelection, _endSelection, _selectMode);
		>
	}

	setSelectionRange { :self :i :j |
		<primitive:
		return _self.setSelectionRange(_i, _j);
		>
	}

	type { :self |
		<primitive:
		return _self.type;
		>
	}

	value { :self |
		<primitive:
		return _self.value;
		>
	}

	valueMutate! { :self :aString |
		<primitive:
		return _self.value = _aString;
		>
	}

}

HTMLUListElement! : [Object, EventTarget, Node, Element, HtmlElement] {

}

ImageBitmap! : [Object] {

	close { :self |
		<primitive:
		return _self.close();
		>
	}

	height { :self |
		<primitive:
		return _self.height;
		>
	}

	width { :self |
		<primitive:
		return _self.width;
		>
	}

}

+[BinaryLargeObject, HTMLImageElement] {

	ImageBitmap { :self |
		<primitive:
		return createImageBitmap(_self);
		>
	}

}

ImageData! : [Object] {

	colourSpace { :self |
		<primitive:
		return _self.colorSpace;
		>
	}

	data { :self |
		<primitive:
		return _self.data;
		>
	}

	height { :self |
		<primitive:
		return _self.height;
		>
	}

	width { :self |
		<primitive:
		return _self.width;
		>
	}

}

KeyboardEvent! : [Object, UiEvent, Event] {

	ctrlKey { :self |
		<primitive:
		return _self.ctrlKey;
		>
	}

	key { :self |
		<primitive:
		return _self.key;
		>
	}

	shiftKey { :self |
		<primitive:
		return _self.shiftKey;
		>
	}

}

MediaSource! : [Object, EventTarget] {

}

MouseEvent! : [Object, UiEvent, Event, MouseEvent] {

}

NamedNodeMap! : [Object] {

	getNamedItem { :self :aString |
		<primitive:
		return _self.getNamedItem(aString);
		>
	}

	item { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.item(p2);
		>
	}

	length { :self |
		<primitive:
		return _self.length;
		>
	}

}

NodeList! : [Object] {

	at { :self :anInteger |
		/* One-indexed */
		self.item(anInteger - 1)
	}

	item { :self :anInteger |
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.item(p2);
		>
	}

	length { :self |
		<primitive:
		return _self.length;
		>
	}

}

OffscreenCanvas! : [Object, EventTarget] {

	getContext { :self :contextType :contextAttributes |
		<primitive:
		return _self.getContext(_contextType, _contextAttributes);
		>
	}

}

OffscreenCanvasRenderingContext2D! : [Object] {

}

+Float {

	OffscreenCanvas { :self :height |
		<primitive:
		return new OffscreenCanvas(_self, _height);
		>
	}

}

Path2D! : [Object] {

}

PointerEvent! : [Object, UiEvent, Event, MouseEvent] {

	altitudeAngle { :self |
		<primitive:
		return _self.altitudeAngle;
		>
	}

	azimuthAngle { :self |
		<primitive:
		return _self.azimuthAngle;
		>
	}

	height { :self |
		<primitive:
		return _self.height;
		>
	}

	isPrimary { :self |
		<primitive:
		return _self.isPrimary;
		>
	}

	pointerId { :self |
		<primitive:
		return _self.pointerId;
		>
	}

	pointerType { :self |
		<primitive:
		return _self.pointerType;
		>
	}

	pressure { :self |
		<primitive:
		return _self.pressure;
		>
	}

	tangentialPressure { :self |
		<primitive:
		return _self.tangentialPressure;
		>
	}

	tiltX { :self |
		<primitive:
		return _self.tiltX;
		>
	}

	tiltY { :self |
		<primitive:
		return _self.tiltY;
		>
	}

	twist { :self |
		<primitive:
		return _self.twist;
		>
	}

	width { :self |
		<primitive:
		return _self.width;
		>
	}

}

Selection! : [Object] {

	anchorNode { :self |
		<primitive:
		return _self.anchorNode;
		>
	}

	anchorOffset { :self |
		/* One-indexed */
		<primitive:
		return _self.anchorOffset + 1;
		>
	}

	collapse { :self :node :offset |
		<primitive:
		return _self.collapse(_node, _offset);
		>
	}

	collapseToEnd { :self |
		<primitive:
		return _self.collapseToEnd();
		>
	}

	collapseToStart { :self |
		<primitive:
		return _self.collapseToStart();
		>
	}

	containsNode { :self :node :partialContainment |
		<primitive:
		return _self.containsNode(_node, _partialContainment);
		>
	}

	direction { :self |
		<primitive:
		return _self.direction;
		>
	}

	focusNode { :self |
		<primitive:
		return _self.focusNode;
		>
	}

	focusOffset { :self |
		<primitive:
		return _self.focusOffset + 1;
		>
	}

	getRangeAt { :self :anInteger |
		/* One-indexed */
		<primitive:
		const p1 = _self;
		const p2 = Number(_anInteger);
		return p1.getRangeAt(p2 - 1.0);
		>
	}

	isCaret { :self |
		self.type = 'Caret'
	}

	isRange { :self |
		self.type = 'Range'
	}

	range { :self |
		(self.rangeCount = 1).if {
			self.getRangeAt(1)
		} {
			self.error('Selection>>range: more than one range')
		}
	}

	rangeCount { :self |
		<primitive:
		return _self.rangeCount;
		>
	}

	removeAllRanges { :self |
		<primitive:
		return _self.removeAllRanges();
		>
	}

	toString { :self |
		<primitive:
		return _self.toString();
		>
	}

	type { :self |
		<primitive:
		return _self.type;
		>
	}

}

Text! : [Object, EventTarget, Node, CharacterData] {

	wholeText { :self |
		<primitive:
		return _self.wholeText;
		>
	}

}

+Window {

	document { :self |
		<primitive:
		return _self.document;
		>
	}

	getComputedStyle { :self :element |
		<primitive:
		return _self.getComputedStyle(_element);
		>
	}

	getSelection { :self |
		<primitive:
		return _self.getSelection();
		>
	}

	innerHeight { :self |
		<primitive:
		return _self.innerHeight;
		>
	}

	innerWidth { :self |
		<primitive:
		return _self.innerWidth;
		>
	}

}

+[HTMLDocument, Window] {

	caretBoundingBox { :self |
		self.elementAtCaret.getBoundingClientRect
	}

	caretIsInTextAreaElement { :self |
		self.selection.range.isInTextAreaElement
	}

	caretIsInTextNode { :self |
		self.selection.range.startContainer.isText
	}

	elementAtCaret { :self |
		let c = self.selection.range.startContainer;
		c.isText.if {
			c.parentElement
		} {
			c.isElement.if {
				c
			} {
				self.error('elementAtCaret: not text or element?')
			}
		}
	}

	insertStringAtCaret { :self :aString |
		self.selection.range.insertNode(
			self.document.createTextNode(
				aString
			)
		)
	}

	paragraphAtCaret { :self |
		let range = self.selection.range;
		range.isInTextAreaElement.if {
			let textArea = range.startContainer.childNodes[range.startOffset];
			textArea.value.paragraphAtIndex(textArea.selectionStart)
		} {
			range.startContainer.isText.if {
				let text = range.startContainer.nodeValue;
				let index = range.startOffset;
				(text.size + 1 = index).ifTrue {
					index := index - 1
				};
				text.includesIndex(index).if {
					text.paragraphAtIndex(index)
				} {
					self.error('paragraphAtCaret: invalid index')
				}
			} {
				self.unimplementedCase('paragraphAtCaret')
			}
		}
	}

	selectedText { :self |
		<primitive:
		return _self.getSelection().toString();
		>
	}

	selectedTextOrParagraphAtCaret { :self |
		let text = self.selectedText;
		text.isEmpty.if {
			self.paragraphAtCaret
		} {
			text
		}
	}

	selectedTextOrWordAtCaret { :self |
		let text = self.selectedText;
		text.isEmpty.if {
			self.wordAtCaret
		} {
			text
		}
	}

	selection { :self |
		<primitive:
		return _self.getSelection();
		>
	}

	wordAtCaret { :self |
		let selection = self.selection;
		let text = selection.focusNode.textContent;
		let index = selection.focusOffset;
		text.wordAtIndex(index)
	}

}

WebGLRenderingContext! : [Object] {

}

XMLDocument! : [Object, EventTarget, Node, Document] {

}
