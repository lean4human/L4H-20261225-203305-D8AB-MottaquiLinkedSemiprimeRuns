# Are there infinitely many linked triples of consecutive semiprimes?

## Original statement

A semiprime is a product of two primes, which may coincide. For a positive integer $r$, let $R(r)$ mean that $r^2$, $r^2+1$ and $r^2+2$ are all semiprimes. Call $r$ a starting prime if it is prime, $R(r)$ holds and there is a positive integer $s$ with $3s=r^2+2$ and $R(s)$. Call $s$ its successor.

Are there infinitely many starting primes?

## Source or original work

Mottaqui Karim posed the question using Zak Seidov’s sequence. sturdy4days recorded the statement. gblacher2 and SantaDemolisher gave two reductions. YevhenDiachenko0 and absane checked a bounded case. lennyRug proved the irreducibility results used in the second reduction.

## Definitions and assumptions

No upper bound is imposed on $r$ or $s$. The question is unconditional.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Mottaqui Karim on linked runs of three consecutive semiprimes

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A398/A398403.seq

Paper 6b2e98a8fe0c2a492dda8e1f / 5 / root

SHA-256: 13936c3298c1a31684cc542bcb2786dea0129b692af32ed2502309dcf3736081

Mottaqui Karim, OEIS A398403, revision twelve, lines five and six, the two linked runs, and line eleven, first sentence, the infinitude conjecture.

%N A398403 Primes r such that r and (r^2+2)/3 are both terms of A179502.
%C A398403 For each term r, s = (r^2+2)/3 is itself a term of A179502, so both r^2, r^2+1, r^2+2 and s^2, s^2+1, s^2+2 form runs of three consecutive semiprimes.
%C A398403 For r in A179502, let p = (r^2+1)/2. Then p is never a term of A179502, i.e., p^2, p^2+1, p^2+2 are never three consecutive semiprimes. Proof: for p to be a term, q = (p^2+2)/3 would have to be prime. We show q is always the product of two integers greater than 1. Expanding p^2+2 = ((r^2+1)/2)^2 + 2 gives 4*(p^2+2) = r^4+2r^2+9 = (r^2+3)^2 - (2r)^2 = ((r+1)^2+2)*((r-1)^2+2). Since r is odd, (r+1)^2+2 and (r-1)^2+2 are each 2 times an odd number, so A = ((r+1)^2+2)/2 and B = ((r-1)^2+2)/2 are integers. Dividing both sides by 4 = 2*2 gives p^2+2 = A*B, so q = A*B/3. Since 3 does not divide r, it divides exactly one of r-1 and r+1; call the other one m. Then m^2 == 1 (mod 3), so m^2+2 == 0 (mod 3), which puts the factor 3 into exactly one of A and B. For r >= 5, A >= 19 and B >= 9, so after dividing that factor by 3, both factors of q are still greater than 1. Hence q is not prime and p is not a term of A179502.
%C A398403 In contrast, s^2+1 = ((r^2+2)/3)^2 + 1 and s^2+2 = ((r^2+2)/3)^2 + 2. Expanding gives 9*(s^2+1) = r^4+4r^2+13 and 9*(s^2+2) = r^4+4r^2+22. Both are irreducible polynomials in r, so no such factorization rules out s. The terms of this sequence show that s can indeed be a term of A179502.
%C A398403 Terms r such that s is also a term of this sequence (chains of three square sandwiches) begin 449014681, 7470588989, 8105477599, 8888912701. These are the only ones below 10^10, and none of them extends to a chain of four.
%C A398403 Number of terms < 10^k for k = 4..10: 3, 3, 7, 36, 122, 592, 3339.
%C A398403 Conjecture: this sequence is infinite. This would follow from Schinzel's Hypothesis H.
