# Two lines, three different prices

“Export your habit history as a CSV” fits on two lines. Would you ship the break on the left?

| Automatic wrap | After review |
| --- | --- |
| Export your habit<br>history as a CSV | Export your<br>habit history as a CSV |

The words stayed the same. An editor moved one break to keep “habit history” together. A text comparison that ignores whitespace would miss that work.

## Five drafts for a fictional habit tracker

We took five English screenshot headlines and set them in a 980 px box at 84 px Arial Bold. Three spilled onto a third line and needed shorter copy. The export message needed the break above. One headline was ready for this layout as written.

Suppose each draft cost six cents and all five were used after review. The same 30 cents would give you three answers.

| What counts as success | Count | Generation spend per success |
| --- | ---: | ---: |
| Included in the final set, even after edits | 5 | $0.06 |
| Original fit within two lines | 2 | $0.15 |
| Original needed no copy or layout changes | 1 | $0.30 |

These are alternative ways of dividing the same hypothetical spend. They exclude editing time. The middle row measures line count. The last row depends on our editorial judgment. We made up the app and have no customer acceptance data for it.

## Change just the width

At 1,040 px the repeat-days headline fits too. The cost per two-line fit falls to **$0.10** with identical copy. Comparing model runs across the two widths could make a template change look like a model improvement.

| Draft | 980 px | 1,040 px |
| --- | --- | --- |
| Repeat days | Pick the days of the<br>week you want to repeat<br>a habit | Pick the days of the week<br>you want to repeat a habit |

When reviewing drafts, save the first layout result with its width and font before editing. At review, record whether the wording changed, a break moved or a claim needed fixing. Keep those decisions separate from the final save. A claim correction and a layout fix can happen on the same draft. Leave an unchecked claim unknown.

## Reproduce the counts

[Five measured examples](examples.json) include the automatic lines at both widths and the recommended edits at 980 px. We used the wrapping function in [Caption Fit](../../index.html) with @napi-rs/canvas 0.1.100 and Arial Bold on macOS. Font substitutions can change where the lines break.

Run from the repository root with Node.js. The script checks the recorded lines and calculates the amounts. To remeasure, paste an input into [the checker](https://cueseoul.minihippo9.chatgpt.site/caption-fit/check) with the same font, size and width.

```sh
node notes/first-pass/count.mjs
```

AI helped draft the examples and run the comparisons.
