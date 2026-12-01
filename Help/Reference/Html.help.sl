# Html

- _Html(s)_

A `Type` holding a Hypertext Markup Language document,
or document fragment.

The `isDocument` and `isFragment` methods tell if the document is complete or fragmentary:

```
>>> let a = Html('<p>Makeda</p>');
>>> (a.isFragment, a.isDocument, a.htmlString)
(true, false, '<p>Makeda</p>')
```

* * *

See also: HtmlElement, contents, isDocument, isFragment, parseHtml

Guides: Text Functions

Categories: Text
