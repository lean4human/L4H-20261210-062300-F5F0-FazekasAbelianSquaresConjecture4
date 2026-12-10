# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The lower bound and equality case for abelian squares (Fazekas et al., Conjecture 4)

## Original statement

    Let $\theta(w)$ denote the number of distinct abelian-square factors of a finite word $w$ over $\{a,b\}$. The conjecture asserts that for every such word, with $n=|w|$, one has $\theta(w)\ge \lfloor n/4\rfloor$, and if $\theta(w)=\lfloor n/4\rfloor$, then every abelian-square factor of $w$ is trivial.

## Source or original work

    Szilárd Zsolt Fazekas, Adam Mammoliti, Robert Mercaş, and Jamie Simpson, Binary Words Containing Few Abelian Squares, arXiv:2604.23188v1 (25 April 2026), DOI 10.48550/arXiv.2604.23188. §1, Conjecture 4, p. 1 (definitions of binary words, abelian squares, and trivial squares also in §1).

## Definitions and assumptions

    A factor is a contiguous subword. An abelian square is a word $uv$ whose halves $u$ and $v$ have the same positive length and the same numbers of letters $a$ and $b$. It is trivial if it is $a^{2m}$ or $b^{2m}$ for a positive integer $m$. Each distinct factor is counted once, even if it occurs at several positions.
