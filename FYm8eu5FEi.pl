% Prolog predicate to check if a number is even
is_even(Number) :-
    integer(Number),
    Number mod 2 =:= 0.

% Alternative implementation using recursion (for positive numbers)
% is_even(0).
% is_even(N) :-
%     N > 0,
%     N mod 2 =:= 0.