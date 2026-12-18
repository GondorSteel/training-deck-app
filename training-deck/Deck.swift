import Observation

@Observable
final class Deck {
    private(set) var cards: [Card] = []
    private(set) var index = 0

    init() {
        shuffle()
    }

    var current: Card? { index < cards.count ? cards[index] : nil }
    var next: Card? { index + 1 < cards.count ? cards[index + 1] : nil }
    var total: Int { cards.count }

    /// Number of the card currently shown (1-based), capped at the deck size.
    var position: Int { min(index + 1, cards.count) }

    func advance() {
        if index < cards.count { index += 1 }
    }

    func shuffle() {
        cards = Suit.allCases.flatMap { suit in
            Rank.allCases.map { Card(rank: $0, suit: suit) }
        }.shuffled()
        index = 0
    }
}
