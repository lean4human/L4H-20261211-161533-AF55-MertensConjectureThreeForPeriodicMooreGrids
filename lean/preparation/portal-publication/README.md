# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mertens’s conjecture on stable matchings in periodic grids

## Original statement

    Fix positive integers $d$ and $r$ with $r>1$ or $d>1$. For side lengths $\mathbf m=(m_1,\ldots,m_d)$ with $m_i\ge 2r+1$, take the periodic grid $\prod_{i=1}^d\mathbb Z/m_i\mathbb Z$ with $n=\prod_{i=1}^d m_i$ vertices. Two distinct vertices are neighbors if their cyclic distance in each coordinate is at most $r$. Each vertex independently chooses a uniformly random strict ranking of all its neighbors.
    
    A matching is a set of disjoint neighbor pairs and may leave vertices single. A vertex prefers every neighbor to being single. An unused neighbor pair blocks a matching if both endpoints strictly prefer each other to their current assignments. A matching is stable if it has no blocking pair. Write $P(\mathbf m)$ for the probability that the rankings admit at least one stable matching.
    
    Is it true that for each such pair $(d,r)$ there are real numbers $q,c,C$ and an integer $L\ge 2r+1$ with $0<q<1$ and $c,C>0$ such that every side vector with $\min_{1\le i\le d}m_i\ge L$ satisfies the following bounds?
    
    $$c q^{\,n}\le P(\mathbf m)\le C q^{\,n},\qquad n=\prod_{i=1}^d m_i.$$

## Source or original work

    Stephan Mertens, Random Stable Matchings, 2005. Section Three, subsection Two, Conjecture Three, Equation Fifteen on page seven of the second arXiv version.

## Definitions and assumptions

    Every vertex has $M=(2r+1)^d-1$ neighbors in this side-length range. The sample space consists of the $(M!)^n$ labeled ranking profiles. Each profile that admits a stable matching contributes once to the numerator of $P(\mathbf m)$.
    
    The paper gives a product of cyclic coordinate sets, specifies that the base depends on dimension and range, and uses total vertex count for the exponent. It leaves the joint growth of the side lengths implicit. This registration takes all side lengths to infinity through one common lower threshold and requires the same constants for all shapes that meet it at fixed dimension and range. Figure Seven illustrates square grids in dimension two. Equation Thirteen gives the separate law for one-dimensional range-one grids.
