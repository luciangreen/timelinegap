# timelinegap

Timeline normaliser and largest-gap finder

Sorts a list of years into a timeline without duplicates and finds the longest quiet stretch, the largest gap between consecutive years. Ties go to the earliest gap. The output is `Sorted-gap(From, To)`, or `none` if there is only one year.

Based on: Time Travel, computerhistory

## Usage

```prolog
?- consult('timelinegap.pl').

?- run([2000], Out).
Out = [2000]-none.

?- run([2000,2000], Out).
Out = [2000]-none.

?- run([1990,2000,1995], Out).
Out = [1990,1995,2000]-gap(1990,1995).

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `timelinegap.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
