//
//  Tasks.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/4/26.
//
// Primary data model representing a single task in the app.
// Uses SwiftData for local persistence.

import Foundation
import SwiftData

// MARK: - Task Model

@Model
final class Task {

    // MARK: Stored Properties
    var id: UUID
    var title: String
    var notes: String
    var isCompleted: Bool
    var priority: Priority
    var dueDate: Date?
    var createdAt: Date
    var updatedAt: Date

    // MARK: Relationships
    var project: Project?

    // MARK: Init
    init(
        title: String,
        notes: String = "",
        priority: Priority = .medium,
        dueDate: Date? = nil
    ) {
        self.id          = UUID()
        self.title       = title
        self.notes       = notes
        self.isCompleted = false
        self.priority    = priority
        self.dueDate     = dueDate
        self.createdAt   = Date()
        self.updatedAt   = Date()
    }
}

// MARK: - Priority

extension Task {
    enum Priority: Int, Codable, CaseIterable, Identifiable {
        case low    = 0
        case medium = 1
        case high   = 2

        var id: Int { rawValue }

        var label: String {
            switch self {
            case .low:    return "Low"
            case .medium: return "Medium"
            case .high:   return "High"
            }
        }

        var systemImage: String {
            switch self {
            case .low:    return "arrow.down.circle"
            case .medium: return "minus.circle"
            case .high:   return "arrow.up.circle.fill"
            }
        }
    }
}

// MARK: - Computed Properties

extension Task {

    /// True if a due date exists and is before right now.
    var isOverdue: Bool {
        guard let due = dueDate else { return false }
        return !isCompleted && due < Date()
    }

    /// True if due date is today (regardless of time).
    var isDueToday: Bool {
        guard let due = dueDate else { return false }
        return Calendar.current.isDateInToday(due)
    }

    /// Marks the task complete and updates the timestamp.
    func complete() {
        isCompleted = true
        updatedAt   = Date()
    }

    /// Resets the task to incomplete and updates the timestamp.
    func reopen() {
        isCompleted = false
        updatedAt   = Date()
    }
}

// MARK: - Sample Data (Previews & Tests)

extension Task {
    static var preview: Task {
        Task(title: "Design app icon", priority: .high, dueDate: Date())
    }

    static var previews: [Task] {
        [
            Task(title: "Write unit tests",      priority: .high),
            Task(title: "Review pull request",   priority: .medium, dueDate: Date()),
            Task(title: "Update README",          priority: .low),
            Task(title: "Fix login bug",          priority: .high),
            Task(title: "Schedule team meeting",  priority: .medium),
        ]
    }
}

