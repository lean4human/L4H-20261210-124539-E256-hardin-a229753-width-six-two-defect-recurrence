# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The width-six recurrence for Hardin’s two-defect king arrays (OEIS A229753)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times6$ arrays with entries in $\{0,1,2,3\}$ that have exactly two defects. A defect is a pair of equal entries in horizontally, vertically, diagonally or antidiagonally adjacent cells. Each such pair is counted once. Reading the array from left to right within each row and from top to bottom, the distinct colours must first appear in the order $0,1,2,3$, up to the last colour used.
    
    Prove that for every integer $n\ge 12$,
    $$
    \begin{aligned}
    a(n)={}&9a(n-1)-33a(n-2)+63a(n-3) \\
         &{}-66a(n-4)+36a(n-5)-8a(n-6).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A229753 (entry credited 28 September 2013), bibkey hardin2013a229753. The first FORMULA line gives the empirical recurrence. NAME and OFFSET define the counting sequence.

## Definitions and assumptions

    The array has free boundaries. Cell positions are kept fixed, and fewer than four colours are allowed. The recurrence is an identity in $\mathbb{Z}$.
