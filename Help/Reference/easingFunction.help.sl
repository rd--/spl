# easingFunction

- _easingFunction(s)_

Select an easing function by name.
Answers a one argument `Function`,
the parameter of which is in _(0, 1)_.
Easing functions specify the rate of change of a parameter over time.
From equations by Robert Penner.

Quadratic:

~~~spl svg=A
[
	'InQuadratic'.easingFunction,
	'OutQuadratic'.easingFunction,
	'InOutQuadratic'.easingFunction,
	'OutInQuadratic'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-A.svg)

Cubic:

~~~spl svg=B
[
	'InCubic'.easingFunction,
	'OutCubic'.easingFunction,
	'InOutCubic'.easingFunction,
	'OutInCubic'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-B.svg)

Quartic:

~~~spl svg=C
[
	'InQuartic'.easingFunction,
	'OutQuartic'.easingFunction,
	'InOutQuartic'.easingFunction,
	'OutInQuartic'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-C.svg)

Quintic:

~~~spl svg=D
[
	'InQuintic'.easingFunction,
	'OutQuintic'.easingFunction,
	'InOutQuintic'.easingFunction,
	'OutInQuintic'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-D.svg)

Sine:

~~~spl svg=E
[
	'InSine'.easingFunction,
	'OutSine'.easingFunction,
	'InOutSine'.easingFunction,
	'OutInSine'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-E.svg)

Exponential:

~~~spl svg=F
[
	'InExponential'.easingFunction,
	'OutExponential'.easingFunction,
	'InOutExponential'.easingFunction,
	'OutInExponential'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-F.svg)

Circular:

~~~spl svg=G
[
	'InCircular'.easingFunction,
	'OutCircular'.easingFunction,
	'InOutCircular'.easingFunction,
	'OutInCircular'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-G.svg)

Bounce:

~~~spl svg=H
[
	'InBounce'.easingFunction,
	'OutBounce'.easingFunction,
	'InOutBounce'.easingFunction,
	'OutInBounce'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-H.svg)

Back:

~~~spl svg=I
[
	'InBack'.easingFunction,
	'OutBack'.easingFunction,
	'InOutBack'.easingFunction,
	'OutInBack'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-I.svg)

Elastic:

~~~spl svg=J
[
	'InElastic'.easingFunction,
	'OutElastic'.easingFunction,
	'InOutElastic'.easingFunction,
	'OutInElastic'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-J.svg)

ArcTan:

~~~spl svg=K
[
	'InArcTan'.easingFunction,
	'OutArcTan'.easingFunction,
	'InOutArcTan'.easingFunction
].unitFunctionPlot
~~~

![](Help/Image/easingFunction-K.svg)

* * *

See also: cubicBezierFunctionAt, hermiteInterpolation, smoothstep

Guides: Interpolation Functions
