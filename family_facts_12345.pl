% База фактов Prolog о семье
% Отношения родитель-ребенок
parent(anna, ivan).
parent(anna, maria).
parent(dmitriy, ivan).
parent(dmitriy, maria).
parent(ivan, pavel).
parent(ivan, ekaterina).
parent(maria, alexei).
parent(maria, olga).
parent(pavel, svetlana).
parent(ekaterina, andrei).
parent(alexei, natalia).
parent(olga, viktor).

% Пол
male(ivan).
male(dmitriy).
male(pavel).
male(alexei).
male(andrei).
male(viktor).

female(anna).
female(maria).
female(ekaterina).
female(olga).
female(svetlana).
female(natalia).

% Брак
married(anna, dmitriy).
married(dmitriy, anna).
married(ivan, ekaterina).
married(ekaterina, ivan).
married(maria, alexei).
married(alexei, maria).

% Отношения брат-сестра
sibling(ivan, maria).
sibling(maria, ivan).

% Дедушки и бабушки
grandparent(anna, pavel).
grandparent(anna, ekaterina).
grandparent(anna, alexei).
grandparent(anna, olga).
grandparent(dmitriy, pavel).
grandparent(dmitriy, ekaterina).
grandparent(dmitriy, alexei).
grandparent(dmitriy, olga).