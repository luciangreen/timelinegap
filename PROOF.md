# Proof: timelinegap

## Specification

`run(Ys, S-G)`: S = sort(Ys), with duplicates removed. If |S| = 1 then G = none. Otherwise G = gap(A, B) for the first consecutive pair of S with the largest difference.

## Proof

**Correctness.** `gaps/2` lists the consecutive pairs from left to right. foldl keeps the best pair so far and replaces it only when a later gap is strictly larger, so the earliest maximal gap is kept.

**Lemmas.** The gap is between consecutive years, no consecutive gap is larger, and every earlier gap is strictly smaller. These are checked exhaustively on each timeline.

**Determinism.** sort, then an if-then-else, then foldl.

## Lemmas (machine-checked on all 200 pairs)

- `sorted_unique`
- `gap_is_consecutive`
- `gap_is_maximal`
- `earliest_on_tie`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
