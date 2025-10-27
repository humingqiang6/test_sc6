% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, david).
parent(tom, sarah).
parent(lisa, ann).
parent(david, bob).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义男性
male(john).
male(tom).
male(david).
male(bob).

% 定义女性
female(mary).
female(lisa).
female(sarah).
female(ann).

% 通用的祖父母关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 曾祖父母关系（如果需要更远的关系）
greatgrandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).