// Collection+Extensions.swift
// Safe subscript and grouping helpers for collections.

import Foundation

extension Collection {

    // MARK: - Safe Subscript

    /// Returns the element at `index` if it exists, or nil if out of bounds.
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }

    /// True if the collection is not empty.
    var isNotEmpty: Bool { !isEmpty }
}

extension Array {

    // MARK: - Chunking

    /// Splits the array into sub-arrays of at most `size` elements.
    func chunked(into size: Int) -> [[Element]] {
        guard size > 0 else { return [] }
        return stride(from: 0, to: count, by: size).map {
            Array(self[$0 ..< Swift.min($0 + size, count)])
        }
    }
}

extension Array where Element: Identifiable {

    // MARK: - ID-Based Lookup

    /// Returns the first element whose id matches.
    func element(withID id: Element.ID) -> Element? {
        first { $0.id == id }
    }
}
