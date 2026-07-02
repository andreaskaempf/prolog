/*
Logic Puzzles 2, problem 3: Choir Malpractice

Choirmaster Colin Colhoun is not at all pleased: last night at rehearsals for
the latest production of the Moosebone Amateur Operatic Society, each of his
five leading female singers hit a flat note, then had to retire from the stage
due to a problem brought about by this. What note did each woman wrongly sing,
nd what was her subsequent problem?
*/

solve(Singers) :-

    % Each singer, represented as singer name, note, problem
    Singers = [
        singer(S1, N1, P1),
        singer(S2, N2, P2),
        singer(S3, N3, P3),
        singer(S4, N4, P4),
        singer(S5, N5, P5)
    ],

    % The possible values for each variable
    permutation([coral, diana, erin, flora, gloria], [S1, S2, S3, S4, S5]),
    permutation([b, c, d, e, f], [N1, N2, N3, N4, N5]),
    permutation([forgot_words, giggled, hiccupped, lost_voice, sneezed], [P1, P2, P3, P4, P5]),

    % 1. No woman has a name which starts with the same letter as that of the
    % note she wrongly sang
    \+ member(singer(coral, c, _), Singers),
    \+ member(singer(diana, d, _), Singers),
    \+ member(singer(erin, e, _), Singers),
    \+ member(singer(flora, f, _), Singers),
    \+ member(singer(gloria, g, _), Singers),

    % 2. The woman who produced an E flat and then lost her voice isn't Coral; nor
    % was Coral the one who experienced a bout of the giggles.
    member(singer(Sa, e, lost_voice), Singers),
    Sa \== coral,
    member(singer(Sb, _, giggled), Singers),
    Sb \== coral,

    % 3. Erin forgot the words she was supposed to sing shortly before another woman
    % (who sang B flat) suffered an uncontrollable fit of sneezing.
    member(singer(erin, _, forgot_words), Singers),
    member(singer(_, b, sneezed), Singers),

    % 4. Gloria sang C flat. Flora had no trouble with singing either the notes D or E.
    member(singer(gloria, c, _), Singers),
    \+ member(singer(flora, d, _), Singers),
    \+ member(singer(flora, e, _), Singers),

    % 5. The woman who had a problem with D didn't forget her words.
    \+ member(singer(_, d, forgot_words), Singers),

    % Only show the first solution (other solutions may have the same rows but in different order)
    !.

