import SwiftUI

enum Suit: CaseIterable {
    case spades, hearts, diamonds, clubs

    var symbol: String {
        switch self {
        case .spades: "♠"
        case .hearts: "♥"
        case .diamonds: "♦"
        case .clubs: "♣"
        }
    }

    var color: Color {
        switch self {
        case .hearts, .diamonds: Color(red: 0.80, green: 0.10, blue: 0.12)
        case .spades, .clubs: Color(red: 0.08, green: 0.08, blue: 0.10)
        }
    }
}

enum Rank: Int, CaseIterable {
    case ace = 1, two, three, four, five, six, seven, eight, nine, ten, jack, queen, king

    var label: String {
        switch self {
        case .ace: "A"
        case .jack: "J"
        case .queen: "Q"
        case .king: "K"
        default: String(rawValue)
        }
    }

    var isFace: Bool { self == .jack || self == .queen || self == .king }
}

struct Card: Identifiable, Equatable {
    let rank: Rank
    let suit: Suit

    var id: String { "\(rank.rawValue)-\(suit.symbol)" }
}
