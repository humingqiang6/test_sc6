% База фактов Prolog о семье
% Отношения родитель-ребенок
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, ekaterina).
parent(maria, alexei).
parent(ivan, olga).
parent(ivan, dmitri).
parent(ekaterina, svetlana).
parent(ekaterina, vladimir).
parent(alexei, natalia).
parent(olga, boris).
parent(dmitri, tatyana).

% Пол
male(petr).
male(ivan).
male(alexei).
male(vladimir).
male(boris).
male(dmitri).

female(anna).
female(maria).
female(ekaterina).
female(olga).
female(natalia).
female(tatyana).

% Брак
married(anna, petr).
married(maria, alexei).
married(ivan, svetlana).

% Предикаты для определения отношений
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).