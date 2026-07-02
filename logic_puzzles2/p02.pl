/*

Problem 2 from Bletchley Park "Logic Puzzles 2"

Accidents will Happen ...  especially to the five members of the Clumsey
family, who each broke a household item last week. What did each break, and
when?

1. The bottle of wine was broken the day before the item smashed by Ruth, whose
   accident was the day before John's.

2. The mirror was dropped on Wednesday, which was earlier in the week than
   Lynne's breakage.

3. David isn't the person who sat on the arm of a chair on Monday, causing it
   to collapse and fall to pieces.

4. The vase was broken earlier in the week than the coffee pot.

Items broken: bottle, chair, coffee pot, mirror, vase
Days: monday-friday
People: david, john, lynne, ruth, wesley

Solution table, from page: name, item, day (5 rows)

*/

solve(Accidents) :-

    % Each accident, represented as name, item, day
    Accidents = [
        accident(P1, I1, D1),
        accident(P2, I2, D2),
        accident(P3, I3, D3),
        accident(P4, I4, D4),
        accident(P5, I5, D5)
    ],

    % The possible values for each variable
    permutation([david, john, lynne, ruth, wesley], [P1, P2, P3, P4, P5]),
    permutation([bottle, chair, coffee_pot, mirror, vase], [I1, I2, I3, I4, I5]),
    permutation([1, 2, 3, 4, 5], [D1, D2, D3, D4, D5]),

    % Clue 1a and 1b: The bottle of wine was broken the day before the item 
    % smashed by Ruth, whose accident was the day before John s
    member(accident(_, bottle, D_bottle), Accidents),
    member(accident(ruth, _, D_ruth), Accidents),
    member(accident(john, _, D_john), Accidents),
    D_bottle =:= D_ruth - 1,
    D_ruth =:= D_john - 1,

    % Clue 2: The mirror was dropped on Wednesday, which was earlier in the week
    % than Lynne s breakage
    member(accident(_, mirror, 3), Accidents),
    member(accident(lynne, _, D_lynne), Accidents),
    3 < D_lynne,

    % Clue 3: David is not the person who sat on the arm of a chair on Monday,
    % causing it to collapse and fall to pieces
    member(accident(P_chair, chair, 1), Accidents),
    P_chair \== david,

    % Clue 4: The vase was broken earlier in the week than the coffee pot
    member(accident(_, vase, D_vase), Accidents),
    member(accident(_, coffee_pot, D_pot), Accidents),
    D_vase < D_pot,

    % Stop solving at the first solution found (why are there multiple?)
    !.


