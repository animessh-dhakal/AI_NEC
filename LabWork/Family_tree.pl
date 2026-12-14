
% Family Facts

male(robert).
female(linda).
male(john).
male(david).
female(susan).
female(mary).
female(helen).
male(peter).
female(alice).
male(bob).
male(charlie).
female(diana).
male(edward).

parent(robert, john).
parent(linda, john).
parent(robert, david).
parent(linda, david).
parent(robert, susan).
parent(linda, susan).

parent(john, alice).
parent(mary, alice).
parent(john, bob).
parent(mary, bob).

parent(david, charlie).
parent(helen, charlie).
parent(david, diana).
parent(helen, diana).

parent(susan, edward).
parent(peter, edward).

married(john, mary).
married(david, helen).
married(susan, peter).

% Basic Rules

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(X, Y) :-
    male(X),
    sibling(X, Y).

sister(X, Y) :-
    female(X),
    sibling(X, Y).

spouse(X, Y) :-
    married(X, Y).

spouse(X, Y) :-
    married(Y, X).

% Uncle

uncle(X, Y) :-
    male(X),
    parent(P, Y),
    sibling(X, P).

% Aunt

aunt(X, Y) :-
    female(X),
    parent(P, Y),
    sibling(X, P).

% Nephew

nephew(X, Y) :-
    male(X),
    parent(P, X),
    sibling(P, Y).

% Niece

niece(X, Y) :-
    female(X),
    parent(P, X),
    sibling(P, Y).

% Cousin

cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% Brother-in-law

brother_in_law(X, Y) :-
    spouse(Y, S),
    brother(X, S).

brother_in_law(X, Y) :-
    brother(B, Y),
    spouse(X, B).

% Sister-in-law

sister_in_law(X, Y) :-
    spouse(Y, S),
    sister(X, S).

sister_in_law(X, Y) :-
    sister(B, Y),
    spouse(X, B).

% Grandparent

grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

