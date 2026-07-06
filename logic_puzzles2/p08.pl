/*
Problem 8 from Bletchley Park "Logic Puzzles 2"

Clashing Symbols: The four people in this puzzle have just finished
redecorating their bedrooms, in a hideous combination of carpets, curtains, 
and wallpaper. Every person chose three different patterns of symbols.  
Can you discover what each now has on the floor, windows, and walls of his or
her bedroom in terms of symbols?

Solution found:
  design(caroline, stars, triangles, squares), 
  design(edward, squares, stars, circles), 
  design(greta, circles, squares, triangles), 
  design(irwin, triangles, circles, stars)
*/

solve(Designs) :-

    % Each person's designs for carpet, drapes/curtains, and wallpaper
    Designs = [
        design(caroline, C1, D1, W1),
        design(edward,   C2, D2, W2),
        design(greta,    C3, D3, W3),
        design(irwin,    C4, D4, W4)
    ],

    % The possible values for each variable, all the four pattern names
    permutation([circles, squares, stars, triangles], [C1, C2, C3, C4]),
    permutation([circles, squares, stars, triangles], [D1, D2, D3, D4]),
    permutation([circles, squares, stars, triangles], [W1, W2, W3, W4]),

    % Implied: each person chose three different patterns
    all_different([C1, D1, W1]),   % load this from utils.pl
    all_different([C2, D2, W2]),
    all_different([C3, D3, W3]),
    all_different([C4, D4, W4]),

    % Clue 1a: Caroline's carpet has a pattern of yellow stars on a green
    % background.
    member(design(caroline, stars, _, _), Designs),

    % Clue 1b: Edward's carpet has the same design as that on Greta's curtains.
    member(design(edward, X1, _, _), Designs),
    member(design(greta, _, X2, _), Designs),
    X1 == X2,

    % Clue 2: The person who chose a purple carpet with pink squares has the
    % same design on his or her wallpaper as that on Greta's carpet
    member(design(_, squares, _, P1Paper), Designs),
    member(design(greta, GretaCarpet, _, _), Designs),
    P1Paper == GretaCarpet,

    % Clue 3: Greta chose a lime green wallpaper with a design of triangles
    member(design(greta, _, _, triangles), Designs).
