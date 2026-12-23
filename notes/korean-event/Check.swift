// Run with Swift 6. No dependencies or network access.
import Foundation

struct Field {
    let name: String
    let limit: Int
    let english: String
    let korean: String
}

let fields = [
    Field(name: "Name", limit: 30,
          english: "Seven Days of Interview Prep",
          korean: "7일간의 모의 면접"),
    Field(name: "Short", limit: 50,
          english: "Record one practice answer a day for a week.",
          korean: "일주일 동안 하루에 한 번씩 면접 답변을 녹음해요."),
    Field(name: "Long", limit: 120,
          english: "A new question unlocks each day. Record all seven answers by Sunday to earn the Finisher badge.",
          korean: "매일 새 질문이 하나씩 열려요. 일요일까지 답변 일곱 개를 모두 녹음하면 완주 배지를 받아요.")
]

// Only the character budget controls this local check. The byte count is diagnostic.
func report(_ text: String, field: Field) -> Bool {
    let n = text.count
    let bytes = text.utf8.count
    let valid = n <= field.limit && !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    print("\(field.name)   \(n)/\(field.limit) characters   \(bytes) bytes   \(valid ? "OK" : "REVIEW")")
    return valid
}

let options = Array(CommandLine.arguments.dropFirst())
if options.isEmpty {
    for (label, values) in [("English", fields.map(\.english)), ("Korean", fields.map(\.korean))] {
        print(label)
        for (field, text) in zip(fields, values) {
            _ = report(text, field: field)
        }
    }
    let syllables = "면접"
    let jamo = syllables.decomposedStringWithCanonicalMapping
    print("Equal strings: \(syllables == jamo)")
    print("Characters: \(syllables.count) and \(jamo.count)")
    print("UTF-8 bytes: \(syllables.utf8.count) and \(jamo.utf8.count)")
} else if options == ["--stdin"] {
    var ok = true
    for field in fields {
        guard let line = readLine() else {
            print("Missing line for \(field.name). Supply three lines in order.")
            exit(2)
        }
        if !report(line, field: field) { ok = false }
    }
    guard readLine() == nil else {
        print("Expected exactly three lines.")
        exit(2)
    }
    exit(ok ? 0 : 1)
} else {
    print("Usage: swift Check.swift [--stdin]")
    exit(2)
}
