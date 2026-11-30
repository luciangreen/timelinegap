%% timelinegap - Timeline normaliser and largest-gap finder
%% Based on: Time Travel, computerhistory
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Years, Sorted-Gap) :-
    sort(Years, Sorted),
    (   Sorted = [_] -> Gap = none
    ;   gaps(Sorted, Gs), max_gap(Gs, Gap)
    ).

gaps([_], []).
gaps([A, B|T], [gap(A, B)|G]) :- gaps([B|T], G).

max_gap([G|Gs], Best) :- foldl(better, Gs, G, Best).
better(gap(A, B), gap(A0, B0), Best) :- ( B - A > B0 - A0 -> Best = gap(A, B) ; Best = gap(A0, B0) ).
