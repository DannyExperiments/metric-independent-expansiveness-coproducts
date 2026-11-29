# Q3635: metric-independent expansiveness under finite coproducts

**Exact source.** Luis Alberto Rosa Ferrari, *Some Interactions Between Expansive Dynamics and Mathematical Logic*, Universidad de la República dissertation (2025), Question 7.0.4, printed p. 96, PDF p. 97: “Is metric independence preserved under finite coproducts?” [Departmental PDF](https://www.cmat.edu.uy/biblioteca/monografias-y-tesis/tesis-doctorado/tesis-final.pdf/@@download/file/Tesis%20Final.pdf#page=97). Definition 6.1.1 gives the notion: the action is expansive for every compatible metric. We abbreviate it by MIE. For metric d, expansivity means that some c>0 works for every distinct pair x,y: there exists g with d(gx,gy)>c.

**Answer:** yes, for arbitrary metrizable summands. No local compactness, countability, or σ-compactness assumption is needed.

## A uniform orbit lemma

Suppose G acts MIE on a metrizable space X. For any continuous f:X→(0,∞), there is ε>0 such that each orbit meets {f>ε}. The empty space case is vacuous. Otherwise choose a compatible metric d₀≤1 and map

    e(x) = (d₀(x,z)) indexed by z∈X,
    F(x) = (f(x), f(x)e(x)) in ℝ ⊕∞ ℓ∞(X).

The first map is an isometric embedding: the triangle inequality gives the upper bound for the sup difference of distance coordinates, and the coordinate z=x gives equality. The second map is continuous and injective; its first coordinate recovers f(x)>0, and dividing the second by the first recovers e(x) continuously in the sup norm. Thus D(x,y)=‖F(x)−F(y)‖∞ is a compatible metric. Since each coordinate in the image is nonnegative and at most f(x), we have D(x,y)≤max(f(x),f(y)).

Choose an expansive constant c>0 for D. The set A={x:f(gx)≤c for all g∈G} has at most one element: two distinct members would have D-distance at most c at every common translate. If A is empty take ε=c. If A={a} take ε=min(c,f(a)/2). Every point outside A has a translate of f-value >c, and the identity translate of a has f-value >ε. This proves the uniform assertion, including the possible singleton case.

## Finite coproducts

Fix any compatible metric d on X⊔Y, where X,Y are nonempty invariant summands carrying MIE actions of G. The restrictions of d to the summands give expansive constants for within-summand pairs. Define f(x)=inf{d(x,y):y∈Y} on X. It is 1-Lipschitz and strictly positive at each point because Y is closed. The lemma gives ε>0 independent of x; for each x choose g with d(gx,Y)>ε. For any y∈Y, gy∈Y, hence d(gx,gy)≥d(gx,Y)>ε. The smaller of ε and the two within-summand constants separates all distinct pairs. Because d was arbitrary, the coproduct is MIE. Induction proves the result for every finite family; empty summands can be removed.

## Consequences and scope

- More generally the mixed-pair argument works for disjoint invariant subsets A,B of any metrizable ambient action if B is closed, nonempty, and the restriction on A is MIE. No assertion is needed about the action on B for cross separation.
- Any metrizable extension of an MIE action by one invariant point is MIE: use the preceding separation with B a singleton and the original MIE property within A. This is a metric statement, not a claim about cover expansivity or arbitrary one-point compactifications.
- The orbit lemma is equivalent to saying each increasing countable open cover (U_n) of X has one member meeting every orbit. Given the lemma, define f=Σ_{n≥1}2^(−n) min(1,d₀(x,X∖U_n)), with the truncated distance to the empty set defined as 1. Uniform convergence gives continuity and openness of the cover gives strict positivity. Outside U_n the first n terms vanish, so f≤2^(−n). Choose n with 2^(−n)≤ε. The converse applies the cover {f>1/n}.
- An infinite coproduct with infinitely many nonempty summands is never MIE. Assign f constant 1/n on the nth of countably many distinct nonempty summands and 1 on the remainder. It is continuous but violates the orbit lemma since each summand is invariant. Thus finite is sharp.
- The local compactness restriction is genuinely narrower. On ℚ with its usual topology, the countable group of increasing rational affine maps with discrete group topology acts continuously and takes every ordered pair x<y to 0<1, proving MIE for every compatible metric. For a space outside both assumptions, the discrete group of invertible bounded affine maps acts transitively on distinct ordered pairs of an infinite-dimensional separable real Hilbert space (translation, rotation and uniform scaling suffice). The resulting action is MIE; that space is not locally compact and is not σ-compact, since each compact set has empty interior and the space is Baire.

## Source and overlap audit, November 29, 2026

The departmental dissertation PDF states the exact question. The university's institutional repository also indexes the same question. [Artigue–Ferrari, *Metric-Independent Expansiveness*, arXiv:2603.20978v1](https://arxiv.org/abs/2603.20978) was the latest related author version located; no separate journal version was found. [Proposition 3.6 and Corollary 3.7](https://arxiv.org/html/2603.20978v1#S3.SS2) give the coproduct theorem for cocompactly expansive actions and the MIE theorem only for locally compact σ-compact metrizable spaces. Their Theorem 4.2 proves the equivalence on those spaces, and its first implication uses the related argument that two orbits cannot both remain arbitrarily close to a fixed compactification point. Theorem 4.8 gives an implication from cocompact expansivity to MIE in general, not the reverse. Thus Proposition 3.6 combined with either theorem as stated does not give the arbitrary-metrizable result.

The needed new step is to construct a compatible metric that reflects an arbitrary positive continuous function, without a compactification assumption. The orbit argument then adapts the idea from Theorem 4.2. The standard distance-coordinate embedding alone says nothing about expansivity or uniform orbit thresholds. Likewise ordinary expansivity for one chosen coproduct metric does not establish expansivity for every compatible metric. Searches using the exact thesis wording, metric (in)dependence, coproduct/disjoint union and arbitrary or non-locally compact spaces did not locate an earlier exact general statement or an applicable broader theorem. This is not a claim of exhaustive priority or of an answer to the distinct Question 7.0.5.
