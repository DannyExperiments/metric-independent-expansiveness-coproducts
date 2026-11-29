# Q3635 / #108 — mathematical referee report

**Disposition.** Pass. High confidence in the finite-coproduct theorem and the stated metric consequences.

```text
x ∈ X -- orbit translate --> gx ∈ X -- distance > ε --> closed invariant Y containing gy
                             f(x) = d(x,Y)
```

Fix any compatible coproduct metric, with no assumed separation between summands. The distance to the other closed summand is positive pointwise and 1-Lipschitz. On the first summand, the modified metric is the sup distance between (f(x), f(x)e(x)), where the bounded distance-coordinate map e is isometric. The normalized second coordinate gives a continuous inverse on the image since its first coordinate is positive. Coordinatewise nonnegativity gives the needed bound by max(f(x),f(y)), so two points whose entire orbits stay below the expansive constant cannot be distinct. One exceptional point is handled at its identity iterate. This directly separates all mixed pairs under a uniform constant. Within-summand constants for the same ambient metric are then sufficient. Invariance is needed for the existence of each restricted action and for gy to lie in Y. The proof works with arbitrary acting groups under the source's same-group coproduct.

The compactness assumptions are absent from every step. The increasing open-cover equivalence holds because at a point outside U_n the sum defining f is at most 2^(−n), and at each point the cover supplies a positive summand. The infinite coproduct counterstatement uses countably many distinct nonempty invariant summands with f constant tending to zero on them. The affine-action examples are valid as continuous actions for discrete groups. The Hilbert-space example uses an uncountable discrete group and should be read with that scope. A one-point result concerns metrizable extensions carrying an actual action and needs no compactification theorem. [Ferrari, Question 7.0.4](https://www.cmat.edu.uy/biblioteca/monografias-y-tesis/tesis-doctorado/tesis-final.pdf/@@download/file/Tesis%20Final.pdf#page=97)
