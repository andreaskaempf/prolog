% Towers of Hanoi
% https://www.tutorialspoint.com/prolog/prolog_towers_of_hanoi_problem.htm
%
% To run in gprolog or SWI Prolog:
% [hanoi].
% demo.

move(1,X,Y,_) :-
   write('Move top disk from '), 
   write(X), 
   write(' to '), 
   write(Y), 
   nl.

move(N,X,Y,Z) :-
   N>1,
   M is N-1,
   move(M,X,Z,Y),
   move(1,X,Y,_),
   move(M,Z,Y,X).

demo :- 
    move(4,source,target,auxiliary).
