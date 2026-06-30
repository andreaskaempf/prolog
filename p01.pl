/* 
Where do they live?
Problem 1 from Bletchley Park "Logic Puzzles 2"

Four couples each live in one of the houses on the map below:

1 | 2
3 | 4

Can you match each man to his wife and their (jointly shared)
surname, as well as discover where each couple lives?

1. Maggie and her husband live directly west of Mr and Mrs Smith
2. Ruth and her husband live directly south of Frank and his wife
3. Eddie and his wife live in a house with a higher number than
   that which belongs to Mr and Mrs Farmer
4. David Clark and his wife live further north than Norma and
   her husband


*/

% not required: use_module(library(lists)).

% to solve, run query: solve(Houses).
solve(Houses) :-

    % Represent each house by structure house(Number, Husband, Wife, Surname),
    % solution will assign these so all constraints are satisfied
    Houses = [
        house(1, H1, W1, S1),
        house(2, H2, W2, S2),
        house(3, H3, W3, S3),
        house(4, H4, W4, S4)
    ],

    % The possible values for each variable, note that some names are not given
    % so made up (matching solution in book)
    permutation([david, frank, eddie, charles], [H1,H2,H3,H4]),  % added charles
    permutation([maggie, ruth, norma, pam], [W1,W2,W3,W4]),      % added pam
    permutation([smith, farmer, clark, appleby], [S1,S2,S3,S4]), % added appleby

    % Clue 1: Maggie lives directly west of the Smiths.
    % West neighbours are (1,2) and (3,4).
    (W1 = maggie, S2 = smith ; W3 = maggie, S4 = smith),

    % Clue 2: Ruth lives directly south of Frank.
    (H1 = frank, W3 = ruth ; H2 = frank, W4 = ruth),

    % Clue 3: Eddie's house number is greater than Farmer's.
    member(house(EN,eddie,_,_), Houses),
    member(house(FN,_,_,farmer), Houses),
    EN > FN,

    % Clue 4: David Clark lives north of Norma.
    member(house(DN,david,_,clark), Houses),
    member(house(NN,_,norma,_), Houses),
    north_of(DN,NN).

% Establish which houses are directly north of each other
north_of(1,3).
north_of(2,4).
