# Caption Fit

**Will a translated headline still fit on your App Store screenshot?** Try two versions at the exact width and type size of your design before exporting another set of screenshots.

[Try Caption Fit in your browser](https://cueseoul.minihippo9.chatgpt.site/caption-fit/check) without an account. Your text and font files stay on your device.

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

[Two lines, three different prices](notes/first-pass/README.md) follows five English drafts from their first layout to the final edit. Try the same words in a wider box and see what happens to the cost per usable headline.

## A second look at five headlines

Sometimes the words fit but the line break splits a phrase. In our habit tracker example, moving one break keeps “habit history” together without changing a word.

[See five sample edits and ask about a $15 review](https://cueseoul.minihippo9.chatgpt.site/caption-fit?src=github)

The optional review covers five English headlines for one published app. We check the wording against your public App Store screenshots and explain each suggested edit. We use AI to help draft the copy. The inquiry form on CueSeoul needs only a reply email. No GitHub account, order or payment is required. The offline checker remains free and never sends your text.

For public discussion, you can still [share interest in a review](https://github.com/jihwankim128/caption-fit/issues/new?template=review-interest.md) or [report a layout problem](https://github.com/jihwankim128/caption-fit/issues/new?template=layout.md). Use made-up text and keep contact details, client material, screenshots and font files out of GitHub issues.

## Running an App Store event in Korean?

“By Sunday” and “within seven days” give different deadlines to someone who starts on Friday. Our [bilingual sample](notes/korean-event.txt) keeps the Sunday cutoff and checks the name and both descriptions against [Apple’s character limits](https://developer.apple.com/app-store/in-app-events/).

[Why a 52-character Korean description takes 126 bytes in Swift](notes/korean-event) shows how a byte check can reject a translation that fits the character budget. Run the example or check your own three lines locally.

[Compare the English and Korean cards](https://cueseoul.minihippo9.chatgpt.site/caption-fit/korean-events?src=github). The sample is free. An optional AI-assisted edit costs $15 USD for one English event brief in Korean, including one revision. You can ask privately with just a reply email.

## Translating a video editor into Korean?

Can viewers turn off the captions after export? [Test three Korean buttons against real MP4 files](notes/video-labels) or [try the interactive preview](https://cueseoul.minihippo9.chatgpt.site/caption-fit/video-labels?src=github). The five-label sample is free to download. An optional AI-assisted review of five controls costs $29 USD.
