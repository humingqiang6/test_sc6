% База фактов о семье (Family Facts Database)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(олег).
male(михаил).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родители (parent/2: parent(X, Y) означает X - родитель Y)
parent(иван, пётр).
parent(иван, екатерина).
parent(мария, пётр).
parent(мария, екатерина).
parent(пётр, ольга).
parent(пётр, михаил).
parent(анна, ольга).
parent(анна, михаил).
parent(олег, андрей).
parent(татьяна, андрей).

% Супруги
spouse(иван, мария).
spouse(мария, иван).
spouse(пётр, анна).
spouse(анна, пётр).
spouse(олег, татьяна).
spouse(татьяна, олег).

% Правила

% Ребенок - это тот, у кого есть родитель
child(X, Y) :- parent(Y, X).

% Брат - это мужчина, имеющий общего родителя
brother(X, Y) :- male(X), parent(Z, X), parent(Z, Y), X \= Y.

% Сестра - это женщина, имеющая общего родителя
sister(X, Y) :- female(X), parent(Z, X), parent(Z, Y), X \= Y.

% Дедушка - это отец родителя
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка - это мать родителя
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Дядя - это брат родителя
uncle(X, Z) :- male(X), parent(Y, Z), brother(X, Y).

% Тётя - это сестра родителя или жена дяди
aunt(X, Z) :- female(X), parent(Y, Z), sister(X, Y).
aunt(X, Z) :- female(X), uncle(Y, Z), spouse(X, Y).