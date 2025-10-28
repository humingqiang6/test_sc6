% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mike, ann).
parent(mike, jim).

% 定义祖先关系的规则
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义祖孙关系的规则（祖父或祖母与孙子或孙女的关系）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).

% 通用的祖孙关系（祖先关系且代差至少为2）
% 这里定义general_ancestor来表示至少隔两代的祖先关系
general_ancestor(X, Y) :- grandparent(X, Y).
general_ancestor(X, Y) :- greatgrandparent(X, Y).
general_ancestor(X, Y) :- 
    parent(X, Z), 
    general_ancestor(Z, Y).