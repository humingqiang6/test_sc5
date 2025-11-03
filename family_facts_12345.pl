% Family facts in Prolog
% Gender facts
male(john).
male(mike).
male(david).
male(rob).
female(lisa).
female(mary).
female(jane).
female(susan).

% Parent-child relationships
parent(john, mike).
parent(john, lisa).
parent(mary, mike).
parent(mary, lisa).
parent(mike, david).
parent(mike, jane).
parent(susan, david).
parent(susan, jane).
parent(david, rob).

% Derived relationships
father(F, C) :- parent(F, C), male(F).
mother(M, C) :- parent(M, C), female(M).
grandparent(G, C) :- parent(G, X), parent(X, C).
grandfather(G, C) :- grandparent(G, C), male(G).
grandmother(G, C) :- grandparent(G, C), female(G).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).