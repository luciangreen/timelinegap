% Machine-checked lemmas for timelinegap: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(sorted_unique).
lemma_name(gap_is_consecutive).
lemma_name(gap_is_maximal).
lemma_name(earliest_on_tie).

lemma(sorted_unique, Ys, S-_) :- sort(Ys, S2), S2 == S.
lemma(gap_is_consecutive, _, S-G) :- ( G = gap(A, B) -> append(_, [A, B|_], S) ; true ).
lemma(gap_is_maximal, _, S-G) :- ( G = gap(A, B) -> forall(append(_, [X, Y|_], S), Y - X =< B - A) ; true ).
lemma(earliest_on_tie, _, S-G) :- ( G = gap(A, B) -> forall((append(_, [X, Y|_], S), X < A), Y - X < B - A) ; true ).
