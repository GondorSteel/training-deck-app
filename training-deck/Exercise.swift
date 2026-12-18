import Foundation

enum ExerciseUnit: Hashable {
    case reps
    case seconds
}

struct Exercise: Identifiable, Hashable {
    let id: String
    let name: String
    var unit: ExerciseUnit = .reps
    /// Extra counting hint shown with the amount, for example "per leg".
    var note: String? = nil

    /// Name as shown in pickers, with a hint for timed or one-sided exercises.
    var displayName: String {
        var hints: [String] = []
        if unit == .seconds { hints.append("timed") }
        if let note { hints.append(note) }
        return hints.isEmpty ? name : "\(name) (\(hints.joined(separator: ", ")))"
    }
}

enum ExerciseGroup: CaseIterable {
    case pull, push, legs, core

    var title: String {
        switch self {
        case .pull: "Pull"
        case .push: "Push"
        case .legs: "Legs"
        case .core: "Core"
        }
    }

    var exercises: [Exercise] {
        switch self {
        case .pull: [
            Exercise(id: "pull-ups", name: "Pull-ups"),
            Exercise(id: "ring-rows", name: "Ring rows"),
            Exercise(id: "chin-ups", name: "Chin-ups"),
            Exercise(id: "inverted-rows", name: "Inverted rows"),
            Exercise(id: "scapular-pull-ups", name: "Scapular pull-ups"),
        ]
        case .push: [
            Exercise(id: "push-ups", name: "Push-ups"),
            Exercise(id: "diamond-push-ups", name: "Diamond push-ups"),
            Exercise(id: "pike-push-ups", name: "Pike push-ups"),
            Exercise(id: "dips", name: "Dips"),
            Exercise(id: "handstand-hold", name: "Handstand hold", unit: .seconds),
        ]
        case .legs: [
            Exercise(id: "box-jumps", name: "Box jumps"),
            Exercise(id: "air-squats", name: "Air squats"),
            Exercise(id: "lunges", name: "Lunges", note: "per leg"),
            Exercise(id: "step-ups", name: "Step-ups", note: "per leg"),
            Exercise(id: "calf-raises", name: "Calf raises"),
            Exercise(id: "glute-bridges", name: "Glute bridges"),
            Exercise(id: "wall-sit", name: "Wall sit", unit: .seconds),
        ]
        case .core: [
            Exercise(id: "sit-ups", name: "Sit-ups"),
            Exercise(id: "leg-raises", name: "Leg raises"),
            Exercise(id: "hanging-knee-raises", name: "Hanging knee raises"),
            Exercise(id: "plank", name: "Plank", unit: .seconds),
            Exercise(id: "russian-twists", name: "Russian twists"),
            Exercise(id: "flutter-kicks", name: "Flutter kicks"),
        ]
        }
    }
}

enum Catalog {
    static let specialMovements: [Exercise] = [
        Exercise(id: "burpees", name: "Burpees"),
        Exercise(id: "squat-jumps", name: "Squat jumps"),
        Exercise(id: "mountain-climbers", name: "Mountain climbers", note: "per leg"),
        Exercise(id: "v-ups", name: "V-ups"),
        Exercise(id: "plank-jacks", name: "Plank jacks"),
        Exercise(id: "jumping-lunges", name: "Jumping lunges", note: "per leg"),
    ]

    static func exercise(id: String) -> Exercise? {
        let all = ExerciseGroup.allCases.flatMap(\.exercises) + specialMovements
        return all.first { $0.id == id }
    }

    static func defaultExercise(for suit: Suit) -> Exercise {
        switch suit {
        case .spades: exercise(id: "pull-ups")!
        case .hearts: exercise(id: "push-ups")!
        case .diamonds: exercise(id: "box-jumps")!
        case .clubs: exercise(id: "sit-ups")!
        }
    }

    static let defaultSpecialMovement = exercise(id: "burpees")!
}

extension Suit {
    var group: ExerciseGroup {
        switch self {
        case .spades: .pull
        case .hearts: .push
        case .diamonds: .legs
        case .clubs: .core
        }
    }

    var key: String {
        switch self {
        case .spades: "spades"
        case .hearts: "hearts"
        case .diamonds: "diamonds"
        case .clubs: "clubs"
        }
    }

    var isRed: Bool { self == .hearts || self == .diamonds }
}

extension Rank {
    var title: String {
        switch self {
        case .jack: "Jack"
        case .queen: "Queen"
        case .king: "King"
        case .ace: "Ace"
        default: label
        }
    }

    /// Fixed number of reps for face cards.
    var faceReps: Int? {
        switch self {
        case .jack: 10
        case .queen: 11
        case .king: 12
        default: nil
        }
    }

    var key: String { String(rawValue) }
}
