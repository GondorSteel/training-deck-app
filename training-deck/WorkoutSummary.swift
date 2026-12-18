import Foundation

/// What was done in a finished workout: total time and a per-exercise tally.
struct WorkoutSummary {
    struct Entry: Identifiable {
        let exercise: Exercise
        /// Number of cards that used this exercise.
        let cards: Int
        /// Sum of reps, or of seconds for timed exercises.
        let total: Int

        var id: String { exercise.id }

        var totalText: String {
            switch exercise.unit {
            case .reps:
                let base = "\(total) reps"
                return exercise.note.map { "\(base) \($0)" } ?? base
            case .seconds:
                return WorkoutSummary.clock(TimeInterval(total))
            }
        }
    }

    let duration: TimeInterval
    let entries: [Entry]

    var cardCount: Int { entries.reduce(0) { $0 + $1.cards } }
    var durationText: String { Self.clock(duration) }

    init(duration: TimeInterval, tasks: [WorkoutTask]) {
        self.duration = duration
        var order: [String] = []
        var grouped: [String: (exercise: Exercise, cards: Int, total: Int)] = [:]
        for task in tasks {
            let id = task.exercise.id
            if grouped[id] == nil { order.append(id) }
            let old = grouped[id] ?? (task.exercise, 0, 0)
            grouped[id] = (task.exercise, old.cards + 1, old.total + task.amount)
        }
        entries = order.compactMap { grouped[$0] }.map {
            Entry(exercise: $0.exercise, cards: $0.cards, total: $0.total)
        }
    }

    /// Plain-text version for sharing.
    var shareText: String {
        var lines = ["Training Deck workout done 💪",
                     "\(cardCount) cards in \(durationText)", ""]
        for entry in entries {
            lines.append("• \(entry.exercise.name): \(entry.totalText)")
        }
        return lines.joined(separator: "\n")
    }

    /// Formats seconds as m:ss, or h:mm:ss from one hour up.
    static func clock(_ interval: TimeInterval) -> String {
        let total = max(0, Int(interval.rounded()))
        let h = total / 3600, m = (total % 3600) / 60, s = total % 60
        return h > 0 ? String(format: "%d:%02d:%02d", h, m, s) : String(format: "%d:%02d", m, s)
    }
}
