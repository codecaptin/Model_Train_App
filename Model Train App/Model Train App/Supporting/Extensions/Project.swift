// Project.swift
// A named container for grouping related tasks.
// Optional — delete this file if your app doesn't need projects.

import Foundation
import SwiftData

// MARK: - Project Model

@Model
final class Project {

    // MARK: Stored Properties
    var id: UUID
    var name: String
    var colorHex: String       // Stored as hex string, e.g. "#FF6B6B"
    var icon: String           // SF Symbol name, e.g. "folder.fill"
    var createdAt: Date
    var updatedAt: Date

    // MARK: Relationships
    @Relationship(deleteRule: .cascade, inverse: \Task.project)
    var tasks: [Task]

    // MARK: Init
    init(
        name: String,
        colorHex: String = "#007AFF",
        icon: String = "folder.fill"
    ) {
        self.id        = UUID()
        self.name      = name
        self.colorHex  = colorHex
        self.icon      = icon
        self.createdAt = Date()
        self.updatedAt = Date()
        self.tasks     = []
    }
}

// MARK: - Computed Properties

extension Project {
    var totalCount: Int     { tasks.count }
    var completedCount: Int { tasks.filter(\.isCompleted).count }
    var pendingCount: Int   { tasks.filter { !$0.isCompleted }.count }

    /// Progress as a value from 0.0 to 1.0.
    var progress: Double {
        guard totalCount > 0 else { return 0 }
        return Double(completedCount) / Double(totalCount)
    }
}

// MARK: - Sample Data

extension Project {
    static var preview: Project {
        let p = Project(name: "My App", colorHex: "#007AFF", icon: "app.fill")
        Task.previews.forEach { p.tasks.append($0) }
        return p
    }
}
