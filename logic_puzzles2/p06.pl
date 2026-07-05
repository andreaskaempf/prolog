/*
Problem 6 from Bletchley Park "Logic Puzzles 2"

Saintly Attitudes: A famous artist has produced paintings of five saints,
all of whom devoted their lives to working with people who needed help.
Each saint is painted in a different attitude, so use the clues below in
order to get a better picture of the portraits.
*/

solve(Saints) :-

  % Each saint, represented as Name, Attitude, Helped
  Saints = [
    saint(adam, A1, H1),
    saint(agatha, A2, H2),
    saint(ambrose, A3, H3),
    saint(arthur, A4, H4),
    saint(august, A5, H5)
  ],

  % The possible values for each variable
  permutation([crying, eating, praying, sleeping, singing], [A1, A2, A3, A4, A5]),
  permutation([blind, homeless, orphaned, poor, suicidal], [H1, H2, H3, H4, H5]),

  % Clue 1: St Adam (who devoted his life to helping the blind) is not depicted
  % either crying or singing
  member(saint(adam, _, blind), Saints),
  \+ member(saint(adam, crying, _), Saints),
  \+ member(saint(adam, singing, _), Saints),

  % Clue 2: The saint depicted eating was renowned for helping orphaned children
  member(saint(_, eating, orphaned), Saints),

  % Clue 3: St Agatha has been painted in an attitude of prayer, and her work was
  % not with the suicidal or poor
  member(saint(agatha, praying, _), Saints),
  \+ member(saint(agatha, _, suicidal), Saints),
  \+ member(saint(agatha, _, poor), Saints),

  % Clue 4: Neither St Arther nor St August is pictured crying
  \+ member(saint(arthur, crying, _), Saints),
  \+ member(saint(august, crying, _), Saints),

  % Clue 5: The saint who worked with the poor is neither St Ambrose nor St Arthur
  \+ member(saint(ambrose, _, poor), Saints),
  \+ member(saint(arthur, _, poor), Saints).
