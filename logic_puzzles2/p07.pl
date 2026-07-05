/*
Problem 7 from Bletchley Park "Logic Puzzles 2"

Word Games: Five friends took the word 'alphabet' and challenged
each other to find one four-letter word and one five-letter word
made from the letters in 'alphabet'. They all managed to do this
and there were no duplicates of any word. Can you discover the
two words each person made?

Important: load utils.pl to get the list comparison functions,
i.e., to run this program in GNU Prolog:
    [utils].
    [p07].
    solve(X).

Solution found:
    words(charlie,heal,bleat),
    words(deirdre,able,plate),
    words(ewan,abet,alpha),
    words(fiona,tape,table),
    words(gerald,bale,pleat)
*/

solve(Words) :-

    % Each person's 4 and 5-letter words, filled in by solution
    Words = [
        words(charlie, W1, X1),
        words(deirdre, W2, X2),
        words(ewan,    W3, X3),
        words(fiona,   W4, X4),
        words(gerald,  W5, X5)
    ],

    % The possible values for each variable, four- and five-letter words
    % provoded in problem statement
    permutation([abet, able, bale, heal, tape],      [W1, W2, W3, W4, W5]),
    permutation([alpha, bleat, plate, pleat, table], [X1, X2, X3, X4, X5]),

    % Clue 1: Charlie's five-letter word contained the same letters as Fiona's
    member(words(charlie, _, A1), Words),
    member(words(fiona, _, A2), Words),
    same_chars(A1, A2),     % load utils.pl to get this function

    % Clue 2: Deirdre's four-letter word was made of the same letters as Gerald's
    member(words(deirdre, A3, _), Words),
    member(words(gerald, A4, _), Words),
    same_chars(A3, A4),

    % Clue 3: The person who made the words ABET and ALPHA has a name
    % which starts with an earlier letter than that of the person who
    % made the word BALE, but a later letter of the alphabet than that
    % of the person whose five-letter word was PLATE

    member(words(P1, abet, alpha), Words),  % person who made ABET and ALPHA
    atom_chars(P1, [P1c1 | _]),             % first char of name
    char_code(P1c1, P1code),                % code of first char of name

    member(words(P2, bale, _), Words),      % person who made BALE
    atom_chars(P2, [P2c1 | _]),             % first char of name
    char_code(P2c1, P2code),                % code of first char of name

    member(words(P3, _, plate), Words),     % person who made PLATE
    atom_chars(P3, [P3c1 | _]),             % first char of name
    char_code(P3c1, P3code),                % code of first char of name

    P1code < P2code,
    P1code > P3code,

    % Clue 4: Both of Fiona's words started with the same letter
    member(words(fiona, Z4, Z5), Words),    % fiona's two words
    atom_chars(Z4, [Z4c | _]),              % just the first char
    atom_chars(Z5, [Z5c | _]),
    Z4c == Z5c.                             % same first letter
