% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины (Females)
female(anna).
female(beth).
female(claire).
female(diana).
female(elena).

% Родители (Parents)
parent(alex, bob).     % alex - родитель bob
parent(anna, bob).     % anna - родитель bob
parent(alex, claire).  % alex - родитель claire
parent(anna, claire).  % anna - родитель claire
parent(bob, david).    % bob - родитель david
parent(beth, david).   % beth - родитель david
parent(bob, elena).    % bob - родитель elena
parent(beth, elena).   % beth - родитель elena

% Браки (Marriages)
married(alex, anna).
married(bob, beth).

% Правила (Rules)
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

grandfather(Grandfather, Grandchild) :-
    male(Grandfather),
    grandparent(Grandfather, Grandchild).

grandmother(Grandmother, Grandchild) :-
    female(Grandmother),
    grandparent(Grandmother, Grandchild).

sibling(X, Y) :-
    parent(Parent, X),
    parent(Parent, Y),
    X \= Y.

brother(Brother, Sibling) :-
    male(Brother),
    sibling(Brother, Sibling).

sister(Sister, Sibling) :-
    female(Sister),
    sibling(Sister, Sibling).

% Дядя/тетя (Uncle/Aunt)
uncle(Uncle, Person) :-
    male(Uncle),
    parent(Parent, Person),
    sibling(Uncle, Parent).

aunt(Aunt, Person) :-
    female(Aunt),
    parent(Parent, Person),
    sibling(Aunt, Parent).