% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲，且Y是Z的母亲或父亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系（祖父或祖母）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 辅助谓词：定义性别
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% 祖孙关系查询示例
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- grandparent(tom, jim).  % 应该返回 true
% ?- grandfather(tom, liz).  % 应该返回 true (如果tom是男性)
% ?- grandmother(X, jim).    % 查找jim的祖母