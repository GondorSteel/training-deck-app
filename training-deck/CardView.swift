import SwiftUI

/// Draws a playing card face. Aspect ratio is fixed at 5:7; size comes from the parent.
struct CardView: View {
    let card: Card

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            ZStack {
                RoundedRectangle(cornerRadius: w * 0.07)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 4)
                // Paper texture: semi-transparent, multiplied over the white card base.
                // The suits and ranks are drawn on top, so they stay crisp.
                Image("CardPaper")
                    .resizable(resizingMode: .tile)
                    .blendMode(.multiply)
                    .opacity(0.85)
                    .clipShape(RoundedRectangle(cornerRadius: w * 0.07))
                RoundedRectangle(cornerRadius: w * 0.07)
                    .strokeBorder(Color.black.opacity(0.15), lineWidth: 1)

                // Centre artwork
                artwork(width: w, height: geo.size.height)

                // Corner indices
                corner(width: w)
                    .position(x: w * 0.12, y: w * 0.19)
                corner(width: w)
                    .rotationEffect(.degrees(180))
                    .position(x: w * 0.88, y: geo.size.height - w * 0.19)
            }
        }
        .aspectRatio(5.0 / 7.0, contentMode: .fit)
        .foregroundStyle(card.suit.color)
    }

    private func corner(width w: CGFloat) -> some View {
        VStack(spacing: 0) {
            Text(card.rank.label)
                .font(.system(size: w * 0.14, weight: .bold, design: .serif))
            Text(card.suit.symbol)
                .font(.system(size: w * 0.12))
        }
    }

    @ViewBuilder
    private func artwork(width w: CGFloat, height h: CGFloat) -> some View {
        if card.rank.isFace {
            faceArt(width: w, height: h)
        } else if card.rank == .ace {
            Text(card.suit.symbol)
                .font(.system(size: w * 0.55))
        } else {
            pips(width: w, height: h)
        }
    }

    private func faceArt(width w: CGFloat, height h: CGFloat) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: w * 0.03)
                .strokeBorder(card.suit.color.opacity(0.6), lineWidth: 2)
                .background(
                    RoundedRectangle(cornerRadius: w * 0.03)
                        .fill(card.suit.color.opacity(0.07))
                )
            VStack(spacing: w * 0.02) {
                Text(card.suit.symbol)
                    .font(.system(size: w * 0.16))
                Text(card.rank.label)
                    .font(.system(size: w * 0.42, weight: .bold, design: .serif))
                Text(card.suit.symbol)
                    .font(.system(size: w * 0.16))
                    .rotationEffect(.degrees(180))
            }
        }
        .frame(width: w * 0.56, height: h * 0.68)
    }

    private func pips(width w: CGFloat, height h: CGFloat) -> some View {
        let area = CGSize(width: w * 0.36, height: h * 0.64)
        let pipSize = w * 0.17
        return ZStack {
            ForEach(Array(Self.pipLayout(for: card.rank).enumerated()), id: \.offset) { _, p in
                Text(card.suit.symbol)
                    .font(.system(size: pipSize))
                    .rotationEffect(.degrees(p.y > 0.5 ? 180 : 0))
                    .position(x: p.x * area.width, y: p.y * area.height)
            }
        }
        .frame(width: area.width, height: area.height)
    }

    /// Normalised (0...1) pip positions inside the pip area, following the classic card layout.
    static func pipLayout(for rank: Rank) -> [CGPoint] {
        let l = 0.0, c = 0.5, r = 1.0
        func pt(_ x: Double, _ y: Double) -> CGPoint { CGPoint(x: x, y: y) }
        switch rank {
        case .two: return [pt(c, 0), pt(c, 1)]
        case .three: return [pt(c, 0), pt(c, 0.5), pt(c, 1)]
        case .four: return [pt(l, 0), pt(r, 0), pt(l, 1), pt(r, 1)]
        case .five: return [pt(l, 0), pt(r, 0), pt(c, 0.5), pt(l, 1), pt(r, 1)]
        case .six: return [pt(l, 0), pt(r, 0), pt(l, 0.5), pt(r, 0.5), pt(l, 1), pt(r, 1)]
        case .seven:
            return [pt(l, 0), pt(r, 0), pt(c, 0.25), pt(l, 0.5), pt(r, 0.5), pt(l, 1), pt(r, 1)]
        case .eight:
            return [pt(l, 0), pt(r, 0), pt(c, 0.25), pt(l, 0.5), pt(r, 0.5),
                    pt(c, 0.75), pt(l, 1), pt(r, 1)]
        case .nine:
            return [pt(l, 0), pt(r, 0), pt(l, 1.0 / 3), pt(r, 1.0 / 3), pt(c, 0.5),
                    pt(l, 2.0 / 3), pt(r, 2.0 / 3), pt(l, 1), pt(r, 1)]
        case .ten:
            return [pt(l, 0), pt(r, 0), pt(c, 1.0 / 6), pt(l, 1.0 / 3), pt(r, 1.0 / 3),
                    pt(l, 2.0 / 3), pt(r, 2.0 / 3), pt(c, 5.0 / 6), pt(l, 1), pt(r, 1)]
        default: return []
        }
    }
}

#Preview("All ranks") {
    ScrollView {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 12) {
            ForEach(Rank.allCases, id: \.self) { rank in
                CardView(card: Card(rank: rank, suit: Suit.allCases[rank.rawValue % 4]))
            }
        }
        .padding()
    }
    .background(Color.green.opacity(0.4))
}
