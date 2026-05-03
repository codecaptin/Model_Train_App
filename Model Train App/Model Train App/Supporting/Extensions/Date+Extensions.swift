// Date+Extensions.swift
// Date helpers for formatting and calendar logic used across the app.

import Foundation

extension Date {

    // MARK: - Relative Labels

    /// Returns a human-friendly relative string: "Today", "Tomorrow", "Yesterday",
    /// or a formatted date string for anything further away.
    var relativeLabel: String {
        let cal = Calendar.current
        if cal.isDateInToday(self)     { return "Today" }
        if cal.isDateInTomorrow(self)  { return "Tomorrow" }
        if cal.isDateInYesterday(self) { return "Yesterday" }
        return formatted(.dateTime.month(.abbreviated).day().year())
    }

    /// Short time string, e.g. "3:45 PM".
    var shortTime: String {
        formatted(.dateTime.hour().minute())
    }

    /// Date and time together, e.g. "Apr 29, 3:45 PM".
    var shortDateTime: String {
        formatted(.dateTime.month(.abbreviated).day().hour().minute())
    }

    // MARK: - Calendar Helpers

    var isToday:     Bool { Calendar.current.isDateInToday(self) }
    var isTomorrow:  Bool { Calendar.current.isDateInTomorrow(self) }
    var isYesterday: Bool { Calendar.current.isDateInYesterday(self) }
    var isPast:      Bool { self < Date() }
    var isFuture:    Bool { self > Date() }

    /// Start of the current day (midnight).
    var startOfDay: Date { Calendar.current.startOfDay(for: self) }

    /// Number of days from today to this date (negative = past).
    var daysFromToday: Int {
        Calendar.current.dateComponents([.day], from: Date().startOfDay, to: startOfDay).day ?? 0
    }

    // MARK: - Construction Helpers

    /// Returns a date offset by the given number of days from today.
    static func daysFromNow(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: days, to: Date()) ?? Date()
    }
}
