# kurenniemiNotation

- _kurenniemiNotation([p₁ p₂ …; …])_

Answer a `LineDrawing` showing the pitch list _p_ using Kurenniemi’s notation.

Staff and ledger lines are drawn in logarithmic space,
and pitches are drawn at precisely their pitch,
relative to C1 (the pitch three octaves below middle C).

> This system of notation does not use any accidentals. […] Observe
> that the spaces between staff lines are unequal. In the narrow space
> there is room for two pitch levels, in the large for
> three. (Kurenniemi 2015, p. 5)

Draw the twelve pitches of the `divisors` set of sixty.
The pitches in the drawing are _C1 C2 C3_, _G2 G3 G4_, _E3 E4 E5_ and _B4 B5 B6_.
Note that _G3_ is midway between the _F3_ and _A3_ lines,
there is space below for _F#3_ and space above for _G#3_:

~~~spl svg=A
[
	60.divisors
].kurenniemiNotation
~~~

![](Help/Image/kurenniemiNotation-A.svg)

The divisor lattice of thirty:

~~~spl svg=B
[
	30.divisors
].kurenniemiNotation
~~~

![](Help/Image/kurenniemiNotation-B.svg)

The divisor lattices of 60, 120, 180 and 300:

~~~spl svg=C
[60 120 180 300]
.divisors
.kurenniemiNotation
~~~

![](Help/Image/kurenniemiNotation-C.svg)

The divisor lattices of 30, 60, 90 and 150:

~~~spl svg=D
[30 60 90 150]
.divisors
.kurenniemiNotation
~~~

![](Help/Image/kurenniemiNotation-D.svg)

The divisor lattices of all five-smooth numbers from 30 to 60:

~~~spl svg=E
30:60.select { :n |
 	n.isSmoothNumber(5)
}.divisors
.kurenniemiNotation
~~~

![](Help/Image/kurenniemiNotation-E.svg)

The approximate pitches of a set of Gamelan instruments from Yogyakarta,
the instruments are, in sequence,
_Kempul_ (Slendro=1),
_Gender Barung_ (Slendro=1+5+5+3=14),
_Bonang Barung_ (Slendro=4+5+1=10, Pelog=7+7=14),
_Saron Demung_ (Slendro=1+5=6),
_Saron Barung_ (Slendro=5),
_Saron Panerus_ (Slendro=5+1=6):

~~~spl svg=F
let a = [
	77.7
	;
	117.5;
	136.0 156.0 178.5 206.0 236.0;
	273.5 313.5 360.0 412.5	474.5;
	548.2 631.0 724.0
	;
	321.0 362.5 413.4 475.0;
	548.0 632.0 725.0 832.0 954.0;
	1098.0
	;
	285.5 333.0 354.2 413.4 444.0 476.6 526.0;
	600.8 652.0 708.6 832.5 894.0 954.3 1059.5
	;
	236.0;
	273.0 313.4 359.5 413.0 473.0
	;
	546.4 630.0 723.0 829.0 950.4
	;
	1100.0 1270.0 1457.0 1670.0 1919.0;
	2210.0
];
let b = (60 - 36).midiCps;
(a / b).kurenniemiNotation
~~~

![](Help/Image/kurenniemiNotation-F.svg)

The approximate pitches of a set of Gamelan instruments from Yogyakarta:

~~~spl svg=G
Url(
	'json/Suhirdjan.json',
	'https://rohandrape.net/uc/sp-id/'
).fetchJson.then { :a |
	let b = a.column(5);
	let c = (60 - 36).midiCps;
	(b / c).kurenniemiNotation
}
~~~

![](Help/Image/kurenniemiNotation-G.svg)

* * *

See also: LineDrawing, divisors

Guides: Tuning Functions

Further Reading: Kurenniemi 2015
