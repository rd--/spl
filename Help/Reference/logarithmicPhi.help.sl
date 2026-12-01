# logarithmicPhi

- _logarithmicPhi(n)_

Answer _n_ times logarithmic phi.

```
>>> 1.0.logarithmicPhi
2.0 ^ 1.0.goldenRatio

>>> 1/2.logarithmicPhi
2.0 ^ (1.0.goldenRatio - 1.0)
```

Logarithmic phi, octave-reduced, is 741.6¢:

```
>>> 1.0.logarithmicPhi
>>> .ratioToCents - 1200.0
741.6
```

φ,
when considered as a tuning ratio,
is sometimes called _acoustic phi_,
and is equal to approximately 833.1¢:

```
>>> 1.0.goldenRatio
>>> .ratioToCents
833.09
```

See also φ to the power of φ,
equal to 1348¢:

```
>>> let phi = 1.0.goldenRatio;
>>> (phi ^ phi).ratioToCents
1347.97
```

See also the φ-th root of φ,
equal to 514.9¢:

```
>>> let phi = 1.0.goldenRatio;
>>> (phi ^ (1.0 / phi)).ratioToCents
514.878
```

* * *

See also: goldenRatio

Guides: Tuning Functions

References:
_Xenharmonic_
[1](https://en.xen.wiki/w/Logarithmic_phi)
[2](https://en.xen.wiki/w/Acoustic_phi)
[3](https://en.xen.wiki/w/Phith_root_of_phi)

Further Reading: Aiylam 2016
