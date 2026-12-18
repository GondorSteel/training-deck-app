import Foundation
import Observation

/// What the user has to do for a given card.
struct WorkoutTask {
    let exercise: Exercise
    let amount: Int

    var amountText: String {
        let base: String
        switch exercise.unit {
        case .reps: base = amount == 1 ? "1 rep" : "\(amount) reps"
        case .seconds: base = "\(amount) seconds"
        }
        if let note = exercise.note { return "\(base) \(note)" }
        return base
    }
}

/// The user's exercise choices for each suit and face card, saved in UserDefaults.
@Observable
final class WorkoutConfig {
    private(set) var suitChoices: [Suit: String] = [:]
    private(set) var faceChoices: [Rank: String] = [:]

    @ObservationIgnored private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        for suit in Suit.allCases {
            if let id = defaults.string(forKey: Self.suitKey(suit)) { suitChoices[suit] = id }
        }
        for rank in [Rank.jack, .queen, .king] {
            if let id = defaults.string(forKey: Self.faceKey(rank)) { faceChoices[rank] = id }
        }
    }

    func exercise(for suit: Suit) -> Exercise {
        suitChoices[suit].flatMap(Catalog.exercise(id:)) ?? Catalog.defaultExercise(for: suit)
    }

    func setExercise(_ exercise: Exercise, for suit: Suit) {
        suitChoices[suit] = exercise.id
        defaults.set(exercise.id, forKey: Self.suitKey(suit))
    }

    func movement(for rank: Rank) -> Exercise {
        faceChoices[rank].flatMap(Catalog.exercise(id:)) ?? Catalog.defaultSpecialMovement
    }

    func setMovement(_ movement: Exercise, for rank: Rank) {
        faceChoices[rank] = movement.id
        defaults.set(movement.id, forKey: Self.faceKey(rank))
    }

    /// Number cards use the suit's exercise with the number as amount, aces count as 1,
    /// and face cards use their special movement with a fixed number of reps.
    func task(for card: Card) -> WorkoutTask {
        if let reps = card.rank.faceReps {
            return WorkoutTask(exercise: movement(for: card.rank), amount: reps)
        }
        return WorkoutTask(exercise: exercise(for: card.suit), amount: card.rank.rawValue)
    }

    private static func suitKey(_ suit: Suit) -> String { "suit.\(suit.key)" }
    private static func faceKey(_ rank: Rank) -> String { "face.\(rank.key)" }
}
