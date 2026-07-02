# Abigail, Oliver, Rosa, and Blake all attend the same summer camp, where they
# can cook, kayak, rock climb, and zip-line. Each child has a different
# favorite activity.
#
# Abigail’s favorite activity isn’t rock climbing.
# Oliver is afraid of heights.
# Rosa can’t do her favorite activity without a harness.
# Blake likes to keep his feet on the ground at all times.
#
# Can you figure out who likes what?
# 
# Answer: Abigail likes to zip-line,­Oliver likes to kayak, Rosa likes to rock
# climb, and Blake likes to cook.
#
# Source: https://www.rd.com/article/logic-puzzles/

# Activities: cook, kayak, climb, and zipline

requires_harness(climb).
requires_harness(zipline).

heights(climb).
noheights(A) :- \+ heights(A).


likes(abigail, climbing) :- fail.
likes(oliver, A) :- no
