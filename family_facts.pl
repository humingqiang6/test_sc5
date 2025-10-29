% База фактов о семье (Family Facts Database)

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(михаил).
male(алексей).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).
female(дарья).

% Родительские отношения
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(анна, андрей).
parent(анна, екатерина).
parent(сергей, михаил).
parent(сергей, алексей).
parent(ольга, михаил).
parent(ольга, алексей).
parent(алексей, дарья).
parent(татьяна, дарья).

% Правила
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- father(X, Y), parent(Y, Z).
grandmother(X, Z) :- mother(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).