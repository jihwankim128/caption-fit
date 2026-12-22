# Caption Fit

**Will a translated headline still fit on your App Store screenshot?** Try two versions at the exact width and type size of your design before exporting another set of screenshots.

[Download Caption Fit for offline use](https://github.com/jihwankim128/caption-fit/releases/latest/download/caption-fit.html)

Open the downloaded HTML file in a browser. It runs locally without an account or network connection. To inspect it first, read [index.html](index.html).

## Try a two-line headline

Choose **Deutsch** and leave the text box at 980 px with 84 px type. The original wraps to four lines in our Arial Bold test. The shorter version fits in two.

| Original | Revision |
| --- | --- |
| Wie viele kostenlose Nutzer kann ein zahlender Kunde finanzieren? | Wie viele Gratisnutzer<br>pro Abo? |

Switch to English or Korean, or paste your own copy. Set the width of the text area inside your screenshot, excluding its side margins. Load your actual font file if the typeface matters. The red line shows where the copy goes over. Change the wording or try the suggested size.

The checker uses browser text measurements, wraps at ordinary spaces and tabs and respects manual line breaks. Version 0.1.1 keeps words joined by nonbreaking spaces together. It keeps hyphenated words on one line. It estimates width and line count. Fallback fonts, letter spacing, line height and your design tool’s layout rules can change the final result. Check the exported image on a device too. The tool does not translate text or read screenshots.

[Why one 40-character headline takes an extra line](notes/two-lines/README.md) compares a German recipe app headline in Chrome and Swift. The example includes a script you can run on a Mac.

## Would a second pair of eyes help?

We’re testing interest in a **$15 review of five screenshot headlines in one language**. The proposed review covers line breaks and tighter wording using your existing translation. The offline checker stays free.

[Share interest in the review](https://github.com/jihwankim128/caption-fit/issues/new?template=review-interest.md) or [report a layout problem](https://github.com/jihwankim128/caption-fit/issues/new?template=layout.md). Both forms are public. Use made-up text and omit contact details, client material, screenshots and font files. Submitting interest places no order and incurs no charge.
