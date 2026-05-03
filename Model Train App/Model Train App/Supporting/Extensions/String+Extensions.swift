// String+Extensions.swift
// Useful String helpers used across the app.

import Foundation

extension String {

    // MARK: - Validation

    /// True if the string has at least one non-whitespace character.
    var isNotBlank: Bool { !trimmingCharacters(in: .whitespaces).isEmpty }

    /// True if the string is nil or blank (convenience for optional strings).
    var isBlank: Bool { !isNotBlank }

    // MARK: - Formatting

    /// Trims leading and trailing whitespace and newlines.
    var trimmed: String { trimmingCharacters(in: .whitespacesAndNewlines) }

    /// Capitalises only the first letter, leaving the rest unchanged.
    var sentenceCase: String {
        guard let first = first else { return self }
        return first.uppercased() + dropFirst()
    }

    // MARK: - Truncation

    /// Returns the string truncated to `length` characters, appending `trailing` if cut.
    func truncated(to length: Int, trailing: String = "…") -> String {
        count > length ? String(prefix(length)) + trailing : self
    }

    // MARK: - Word Count

    var wordCount: Int {
        components(separatedBy: .whitespacesAndNewlines)
            .filter(\.isNotBlank)
            .count
    }
}
