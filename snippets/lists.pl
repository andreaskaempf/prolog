mylength2([], 0).
mylength2([H, T], N) :- mylength2(T, N1), N is N1 + 1.

