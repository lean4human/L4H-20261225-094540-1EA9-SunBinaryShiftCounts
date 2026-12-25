# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The first hundred counts for a fourth power and two squares with a choice of two shifts

## Original statement

    For a positive integer $n$, let $r(n)$ count the ordered quadruples $(x,y,z,w)$ with $x,y,z$ nonnegative integers and $w\in\{0,1\}$ satisfying
    $$n=x^4+y^2+\frac{z^2+11\cdot16^w}{60}.$$
    
    For $1\le n\le100$ the counts in order are as follows.
    
    $(r(1),\ldots,r(10))=(1,2,3,5,6,4,3,3,3,4)$  
    $(r(11),\ldots,r(20))=(3,4,5,3,2,2,4,4,5,9)$  
    $(r(21),\ldots,r(30))=(9,3,3,4,6,5,5,9,7,4)$  
    $(r(31),\ldots,r(40))=(4,6,5,2,4,8,7,3,5,7)$  
    $(r(41),\ldots,r(50))=(7,4,4,4,4,4,6,9,4,3)$  
    $(r(51),\ldots,r(60))=(3,9,9,4,4,5,7,2,4,4)$  
    $(r(61),\ldots,r(70))=(4,2,7,7,4,3,5,12,7,3)$  
    $(r(71),\ldots,r(80))=(1,6,6,4,5,8,3,1,4,5)$  
    $(r(81),\ldots,r(90))=(6,3,8,14,13,6,5,5,6,6)$  
    $(r(91),\ldots,r(100))=(9,8,6,3,4,8,6,6,5,12)$

## Source or original work

    Zhi-Wei Sun gave the counts and the conjectures. JeremyDevs formalized the counting rule. ToshikiShimizu supplied one witness per positive input through ten thousand. Smaran Reddy Damugatla reported a larger computational check of existence.

## Definitions and assumptions

    The fraction must be an integer, so $60\mid z^2+11\cdot16^w$. The source denotes $r(n)$ by $a(n)$.
