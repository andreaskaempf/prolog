% Utility functions for Bletchley Park Logic Puzzles solutions

% Determine if two lists are the same, i.e., have the same elements,
% in the same order
lists_same([], []).
lists_same([H1 | T1], [H2 | T2]) :-
  H1 == H2,
  lists_same(T1, T2).

% Determine two symbol names contain the same letters, possibly 
% in a different order
same_chars(S1, S2) :-
  atom_chars(S1, C1),
  sort(C1, C1s),
  atom_chars(S2, C2),
  sort(C2, C2s),
  lists_same(C1s, C2s).

% Determine if all members of a list are different, i.e., no duplicates
all_different([]).
all_different([H | T]) :-
    \+ member(H, T),
    all_different(T).
