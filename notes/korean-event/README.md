# Why a 52-character Korean description takes 126 bytes in Swift

Imagine a release check that asks a translator to cut six characters from this description.

> 매일 새 질문이 하나씩 열려요. 일요일까지 답변 일곱 개를 모두 녹음하면 완주 배지를 받아요.

The [App Store In-App Event](https://developer.apple.com/app-store/in-app-events/) allows 120 characters in the long description. The release check reports 126. Before editing a word, try these four lines in Swift.

```swift
let copy = "매일 새 질문이 하나씩 열려요. 일요일까지 답변 일곱 개를 모두 녹음하면 완주 배지를 받아요."
print(copy.utf8.count)   // 126
print(copy.count)        // 52
print(120 - copy.count)  // 68 characters left in this check
```

This string contains 37 precomposed Hangul syllables, each taking three bytes in UTF-8, plus 15 spaces and punctuation marks at one byte each. That gives us **37 × 3 + 15 = 126 bytes**.

## How the bug gets past the English tests

Our fictional app runs a single Monday-to-Sunday interview challenge. A question opens each day. Recording all seven answers by Sunday earns a badge. Every character in the [English brief](../korean-event.txt) fits in one UTF-8 byte, so a test built entirely from that brief cannot tell the two counters apart.

| Field | Character limit | English characters / bytes | Korean characters / bytes |
| --- | ---: | ---: | ---: |
| Name | 30 | 28 / 28 | 10 / 24 |
| Short description | 50 | 44 / 44 | 28 / **68** |
| Long description | 120 | 95 / 95 | 52 / **126** |

A check like `copy.utf8.count <= limit` flags both Korean descriptions. For an editorial warning about character length, start with `copy.count <= limit`. Keep byte checks for places that specify bytes, such as a storage limit.

## A regression test in two syllables

Swift treats a [Character](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/stringsandcharacters/) as an extended grapheme cluster. Try two ways of encoding the Korean word for an interview.

```swift
import Foundation

let a = "면접"
let b = a.decomposedStringWithCanonicalMapping
assert(a == b)
assert(a.count == 2 && b.count == 2)
assert(a.utf8.count == 6 && b.utf8.count == 18)
```

The second form stores the letters that make up each syllable separately. A byte budget of ten would accept one spelling and reject its equivalent. This pair is a useful test fixture when you change how your release pipeline reads translated text.

## Check a draft on your Mac

From the repository root, run [Check.swift](Check.swift) with Swift installed. The first command prints the measurements above. The second reads three lines in order from a local file.

```sh
swift notes/korean-event/Check.swift
swift notes/korean-event/Check.swift --stdin < draft.txt
```

For a sample `draft.txt`, save just these three lines in UTF-8.

```text
7일간의 모의 면접
일주일 동안 하루에 한 번씩 면접 답변을 녹음해요.
매일 새 질문이 하나씩 열려요. 일요일까지 답변 일곱 개를 모두 녹음하면 완주 배지를 받아요.
```

The script prints lengths without echoing the draft. It counts spaces and punctuation and leaves out the line endings. In file mode, exit code 0 means all three fields are nonblank and within the local character budgets. Code 1 flags a blank or overlong field. Code 2 means the input shape or command needs attention.

Confirm final values in App Store Connect. The script makes no assumptions about how Apple counts complex sequences and cannot check eligibility or presentation on a device.

## Two five-character deadlines

There is one edit the script will happily let through. Replace **일요일까지** (by Sunday) with **7일 안에** (within seven days). Both take five Swift characters including the space. A person who starts on Friday now has a very different idea of when the challenge ends.

[Compare the English and Korean event cards](https://cueseoul.minihippo9.chatgpt.site/caption-fit/korean-events?src=github) and check which deadline the badge depends on.

*Caption Fit used AI to write this example and tested the code locally with Swift 6.0.3 on macOS 15.1. The linked page also offers an optional paid edit.*
