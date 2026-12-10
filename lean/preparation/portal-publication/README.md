# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Conjectural formulas for width-two trace-avoiding binary arrays (OEIS A185761)

## Original statement

    Show that $a(1)=16$ and $a(2)=40$, and that for every $n\ge 3$,
    $$a(n)=a(n-1)+4a(n-2).$$
    Show also that the ordinary generating function is
    $$A(x)=\frac{8x(2+3x)}{1-x-4x^2}.$$
    and that, for every $n\ge 1$, the real closed form is
    $$a(n)=\frac{2^{-n}\bigl((1-\sqrt{17})^n(-13+3\sqrt{17})+(1+\sqrt{17})^n(13+3\sqrt{17})\bigr)}{\sqrt{17}}.$$

## Source or original work

    R. H. Hardin, OEIS A185761 (3 February 2011), with formula conjectures by Colin Barker (22 February 2018). A185761, sequence description, DATA and OFFSET 1,1, and FORMULA. The FORMULA field gives the empirical recurrence and Colin Barker’s 22 February 2018 conjectures for the ordinary generating function and closed form.

## Definitions and assumptions

    For each integer $n\ge 1$, let $a(n)$ count the $(n+1)\times 2$ arrays with entries in $\{0,1\}$ in which any two contiguous $2\times 2$ blocks whose upper-left corners are horizontally or vertically adjacent have distinct traces. The trace is the sum of the two main-diagonal entries as integers. The array positions are fixed and adjacency does not wrap around. At width two there is one column of block origins, so only vertical comparisons occur. Let $A(x)=\sum_{n\ge 1}a(n)x^n$ in $\mathbb{Q}[[x]]$.
