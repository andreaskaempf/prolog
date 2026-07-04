/*
Problem 5 from Bletchley Park "Logic Puzzles 2"

Four young men went camping together from Friday to Monday,
and it was decided that they should take turns to choose an
activity for each day of their long weekend away. What is
each man's full name, and what activity did he suggest and
on what day?

Solution:
activity(1,phil,dean,fishing),
activity(2,joe,edwards,cycling),
activity(3,bob,burton,climbing),
activity(4,simon,cook,swimming)
*/

solve(Activities) :-

  % Each activity, represented as Day, First name, Last name, Activity
  % Note day 1 = Friday, 2 = Saturday, 3 = Sunday, 4 = Monday
  Activities = [
    activity(1, F1, L1, A1),
    activity(2, F2, L2, A2),
    activity(3, F3, L3, A3),
    activity(4, F4, L4, A4)
  ],

  % The possible values for each variable
  permutation([bob, joe, phil, simon], [F1, F2, F3, F4]),
  permutation([burton, cook, dean, edwards], [L1, L2, L3, L4]),
  permutation([climbing, cycling, fishing, swimming], [A1, A2, A3, A4]),

  % Clue 1: Phil Dean's chosen activity was enjoyed earlier than
  % the cycling
  member(activity(X1, phil, dean, _), Activities),
  member(activity(X2, _, _, cycling), Activities),
  X1 < X2,

  % Clue 2: The man surnamed Burton isn't Joe, whose chosen activity
  % took place before the swimming day suggested by the man surnamed Cook
  \+ member(activity(_, joe, burton, _), Activities),
  member(activity(X3, joe, _, _), Activities),
  member(activity(X4, _, cook, swimming), Activities),
  X3 < X4,

  % Clue 3: Bob suggested that the four should spend Sunday climbing a
  % nearby mountain -- so they did!
  member(activity(3, bob, _, climbing), Activities).

