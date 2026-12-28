# expandTabs

- _expandTabs(s, k=8)_

Answer the tab expanded form of the string _s_ where tab stops are every _k_ columns.

```
>>> '01\t012\t0123\t01234'
>>> .expandTabs(8)
'01      012     0123    01234'

>>> '01\t012\t0123\t01234'
>>> .expandTabs(4)
'01  012 0123    01234'
```

Multiple line strings:

```
>> '01\t012\n0123\t01234'
>> .expandTabs(6)
01    012
0123  01234

>> 'a\tb\tc\td\nabcdefgh\ti\n\tabcd'
>> .expandTabs(4)
a   b   c   d
abcdefgh    i
    abcde
```

* * *

See also: isCarriageReturn, isLineFeed, isTab

Guides: String Functions

References:
_Python_
[1](https://docs.python.org/3/builtins/stdtypes.html#str.expandtabs)
