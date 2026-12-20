# circleDiagram

- _circleDiagram([x₁ x₂ …], p=2π, θ=0)_

Draw the values _x_,
in _(0,p)_,
as points on a circle,
counter-clockwise starting at _θ_,
where zero is the _x_-axis (three o’clock).

The [1 3 5 7](https://en.xen.wiki/w/1-3-5-7_hexany) hexany,
read clockwise from twelve o’clock:

~~~spl svg=A
let r = [1/1 7/6 5/4 35/24 5/3 7/4];
let c = r.ratioToCents;
-c.circleDiagram(1200.0, 0.5.pi)
~~~

![](Help/Image/circleDiagram-A.svg)

The [1 3 5 7](https://en.xen.wiki/w/1-3-5-7_stellated_hexany) stellated Hexany,
read clockwise from twelve o’clock:

~~~spl svg=B
let r = [1/1 35/32 5/4 21/16 3/2 105/64 7/4 15/8];
let c = r.ratioToCents;
-c.circleDiagram(1200.0, 1/2.pi)
~~~

![](Help/Image/circleDiagram-B.svg)

The major scale,
counter-clockwise from three o’clock:

~~~spl svg=C
[0 2 4 5 7 9 11]
.circleDiagram(12, 0)
~~~

![](Help/Image/circleDiagram-C.svg)

The [1-3-5-9](https://en.xen.wiki/w/1-3-5-9_hexany) hexany,
read clockwise from twelve o’clock:

~~~spl svg=D
let r = [1 3 5 9].combinationProductSet(2);
let c = r.ratioToCents;
-c.circleDiagram(1200.0, 0.5.pi)
~~~

![](Help/Image/circleDiagram-D.svg)

The [1 5 7 11](https://en.xen.wiki/w/1-5-7-11_hexany) hexany,
read clockwise from a little after six o’clock:

~~~spl svg=E
let r = [1 5 7 11].combinationProductSet(2);
let c = r.ratioToCents;
-c.circleDiagram(1200.0, -0.525.pi)
~~~

![](Help/Image/circleDiagram-E.svg)

The [1 7 9 11 13](https://en.xen.wiki/w/1-7-9-11-13_dekany) dekany,
read clockwise from a little after six o’clock:

~~~spl svg=F
let r = [1 7 9 11 13].combinationProductSet(2);
let c = r.ratioToCents;
-c.circleDiagram(1200.0, 0.5.pi)
~~~

![](Help/Image/circleDiagram-F.svg)

* * *

See also: chordDiagramPlot, pieChart, spokePlot

Guides: Plotting Functions
