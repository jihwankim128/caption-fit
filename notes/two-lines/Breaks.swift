// Run on macOS with: swift Breaks.swift
// Optional arguments replace the examples. Quote each headline separately.
// This example tries one manual break at an ordinary space in a single line of copy.
import Foundation
import CoreText

let examples = [
    "Alle deine Lieblingsrezepte an einem Ort",
    "Alle deine liebsten Rezepte an einem Ort"
]
let width = 980.0
let startSize = 84
let face = "Arial-BoldMT"

struct Split {
    let top: String
    let bottom: String
    let requiredWidth: Double
}

func bestBreak(_ copy: String, size: Int) -> Split? {
    let font = CTFontCreateWithName(face as CFString, CGFloat(size), nil)
    guard CTFontCopyPostScriptName(font) as String == face else {
        FileHandle.standardError.write(Data("Requested font unavailable.\n".utf8))
        exit(2)
    }

    func measure(_ text: Substring) -> Double {
        let run = NSAttributedString(
            string: String(text),
            attributes: [NSAttributedString.Key(kCTFontAttributeName as String): font]
        )
        let line = CTLineCreateWithAttributedString(run)
        return CTLineGetTypographicBounds(line, nil, nil, nil)
    }

    var best: Split?
    for space in copy.indices where copy[space] == " " {
        let top = copy[..<space]
        let bottom = copy[copy.index(after: space)...]
        let needed = max(measure(top), measure(bottom))
        if needed < (best?.requiredWidth ?? .infinity) {
            best = Split(top: String(top), bottom: String(bottom), requiredWidth: needed)
        }
    }
    return best
}

let input = Array(CommandLine.arguments.dropFirst())
for copy in input.isEmpty ? examples : input {
    let allowedSpaces: Set<Character> = [" ", "\u{00A0}", "\u{202F}"]
    guard copy.first?.isWhitespace == false, copy.last?.isWhitespace == false,
          !copy.contains("  "),
          copy.allSatisfy({ !$0.isWhitespace || allowedSpaces.contains($0) }),
          let split = bestBreak(copy, size: startSize) else {
        FileHandle.standardError.write(Data("Use at least two words with single spaces.\n".utf8))
        exit(2)
    }
    let largest = (1...startSize).reversed().first {
        guard let option = bestBreak(copy, size: $0) else { return false }
        return option.requiredWidth <= width
    }
    print("\(copy.count) characters at \(startSize) pt")
    print(split.top)
    print(split.bottom)
    print(String(format: "Minimum two-line width: %.2f pt", split.requiredWidth))
    print("Largest fitting size across all splits: \(largest.map { "\($0) pt" } ?? "none")\n")
}
