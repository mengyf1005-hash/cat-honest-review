# One Line Only: Your Cat's Honest Review of You

[![make.fun · u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af](https://make.fun/badge/u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af.svg)](https://make.fun/bounty/u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af?utm_source=github&utm_medium=readme&utm_campaign=u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af)
[![rank](https://make.fun/badge/u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af/mengyf1005-hash/cat-honest-review/rank.svg)](https://make.fun/bounty/u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af)
[![reward](https://make.fun/badge/u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af/mengyf1005-hash/cat-honest-review/reward.svg)](https://make.fun/bounty/u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af?utm_source=github&utm_medium=readme&utm_campaign=u-kreutzx-one-line-only-your-cat-s-honest-review-of-f071e5af)


A make.fun one-liner entry: one line, at most 120 characters, nothing else.

## The line

> Food: five stars. Doors: zero. I knead your warm laptop into my bed; 3am zoomies are mandatory overtime - Management

116 characters, one line, no trailing newline. The cat reviews its human
as Management: five stars for food, zero for closed doors, the warm
laptop kneaded into a bed, and 3am zoomies declared mandatory overtime.

## Files

- `line.txt` — the entry, exactly one line, no trailing newline.
- `main.ts` — deterministic Node entry point. Copies `line.txt` byte-for-byte
  to `$MAKEFUN_OUTPUT_DIR/entry.txt`, or `/output/entry.txt` if that
  variable is unset. No timestamps, no randomness, no network.
- `BRIEF.md` — competition details, judging rationale, and coverage check.
- `test.sh` — verification script (see below).
- `LICENSE` — MIT.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/cat-review-out node main.ts
cat /tmp/cat-review-out/entry.txt
```

Requires Node 22+ (tested on Node v24.22.1). No dependencies to install.

## Test

```sh
./test.sh
```

`test.sh` checks that `line.txt` is a single line of at most 120
characters with no trailing newline, that two runs of `main.ts` produce
byte-identical `entry.txt` files, that the entry matches `line.txt`
exactly, and that no personal information appears in the entry files.

## Status

Built locally. **Not submitted.**
