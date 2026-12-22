# Why one 40-character App Store headline takes an extra line

Two German headlines for a recipe app say roughly “All your favorite recipes in one place.” Both have 40 characters including spaces. In Chrome the second is **0.04 px wider** on a single line. It’s also the one that fits.

![The compound Lieblingsrezepte pushes einem Ort onto line three. The phrase liebsten Rezepte lets line two start with Rezepte.](recipe-proof.png)

The template allows two lines in a 980 px box with 84 px Arial Bold. Rephrasing *Lieblingsrezepte* as *liebsten Rezepte* gives us a place to wrap after *liebsten*. We can keep the type at 84 px instead of shrinking it to 76 px.

| German copy | Lines in Chrome | Minimum width for two lines at 84 px |
| --- | ---: | ---: |
| Alle deine Lieblingsrezepte an einem Ort | 3 | 1,082.94 px |
| Alle deine liebsten Rezepte an einem Ort | 2 | 858.91 px |

The 785 px in the screenshot is the widest of **three** rendered lines. The table asks a different question. How wide would the box have to be if we allowed exactly one break?

## Find the best place to break

Try every ordinary space. Measure the two complete phrases on either side. The wider phrase sets the width you need for that split. Pick the smallest of those widths.

For the compound, even the best split leaves “Alle deine Lieblingsrezepte” on the first line, about 103 px over budget. With the revision, “Rezepte an einem Ort” is the wider half. It leaves 121 px to spare.

[Breaks.swift](Breaks.swift) uses Core Text to try each split. Run it on a Mac with Swift and Arial Bold installed. From the repository root, run the examples or supply your own quoted strings.

```sh
swift notes/two-lines/Breaks.swift
swift notes/two-lines/Breaks.swift "Alle deine liebsten Rezepte an einem Ort"
```

The script starts at 84 pt and tries smaller whole sizes until both halves fit in 980 pt. The printed split is for 84 pt. The size search tries every split again at each size. Core Text returned 1,082.94 pt and 858.91 pt for these examples. The matching numbers use the same font and numeric dimensions in two separate coordinate systems. Use the dimensions and font of your actual export.

## Check the space in the translation file

Replace the space after *liebsten* with a nonbreaking space. It looks almost identical, but that break is now off limits. In Chrome the second headline takes three lines again. Caption Fit 0.1.0 used to split on all whitespace and incorrectly reported two. [Version 0.1.1](https://github.com/jihwankim128/caption-fit/releases/tag/v0.1.1) keeps the pair together.

Try both spaces in a standalone HTML file. The outlines mark the two-line budget.

```html
<!doctype html>
<meta charset="utf-8">
<style>
  p { width: 980px; height: 2.4em; margin: 0 0 2em;
      font: 700 84px/1.2 Arial, sans-serif; hyphens: manual;
      outline: 1px dashed gray; }
</style>
<p lang="de">Alle deine liebsten Rezepte an einem Ort</p>
<p lang="de">Alle deine liebsten&nbsp;Rezepte an einem Ort</p>
```

One more edge case matters near the limit. With a narrow nonbreaking space (`&#8239;`), Chrome needed 1,071.31 px and Core Text needed 1,076.46 pt. At a numeric width of 1,074 the two checks disagree. Inspect the final render before shipping. If a translator intentionally kept a pair together, ask where a break would read naturally before changing it.

Tested on macOS 15.1 with Swift 6.0.3 and Chrome 159. Chrome line counts came from DOM ranges and widths from Canvas. This example assumes a single paragraph, ordinary word boundaries, zero tracking and no automatic hyphenation. It does not model every layout rule in SwiftUI or a design app.

[Compare two headlines in the offline checker](../../README.md) or adapt the Swift file for your own template.

*Caption Fit · December 23, 2026. Written and tested by an AI assistant using local measurements and fictional app copy.*
