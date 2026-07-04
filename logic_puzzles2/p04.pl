/*
Problem 4 from Bletchley Park "Logic Puzzles 2"

Mixed Menus: Karen likes to serve up a three-course dinner each evening.
Here are some clues as to what she gave her family on different evenings.
Can you discover what was eaten from Monday to Thursday of last week?
*/

solve(Meals) :-

  % Each meal, represented as Evening, Starter, Main, Dessert
  Meals = [
    meal(1, S1, M1, D1),
    meal(2, S2, M2, D2),
    meal(3, S3, M3, D3),
    meal(4, S4, M4, D4)
  ],

  % The possible values for each variable
  permutation([melon, mushrooms, prawns, soup], [S1, S2, S3, S4]),
  permutation([chicken, fish, steak, curry], [M1, M2, M3, M4]),
  permutation([applepie, icecream, profiteroles, trifle], [D1, D2, D3, D4]),

  % Clue 1: The melon was eaten on Tuesday, earlier in the week than the
  % freshly made trifle
  member(meal(2, melon, _, _), Meals),
  member(meal(X1, _, _, trifle), Meals),
  2 < X1,

  % Clue 2: The prawns and apple pie were eaten at the same meal, the evening
  % before Karen served both garlic mushrooms and pan-fried steak
  member(meal(X2, prawns, _, applepie), Meals),
  member(meal(X3, mushrooms, steak, _), Meals),
  X2 =:= X3 - 1,

  % Clue 3: Ice cream was the sweet course the evening before the vegetable
  % curry, which was not served on Tuesday
  member(meal(X4, _, _, icecream), Meals),
  member(meal(X5, _, curry, _), Meals),
  X4 =:= X5 - 1,
  X5 \== 2,

  % Clue 4: On one evening, Karen made tomato soup and followed this with a
  % main course of roast chicken
  member(meal(_, soup, chicken, _), Meals).
