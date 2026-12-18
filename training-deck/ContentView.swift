import SwiftUI
import UIKit

struct ContentView: View {
    @State private var deck = Deck()
    @State private var offset: CGSize = .zero
    @State private var rotation: Double = 0
    @State private var opacity: Double = 1
    @State private var isSwiping = false

    var body: some View {
        ZStack {
            Color(red: 0.05, green: 0.35, blue: 0.20)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Text(deck.current == nil ? "Deck finished" : "\(deck.position) / \(deck.total)")
                    .font(.headline.monospacedDigit())
                    .foregroundStyle(.white.opacity(0.85))

                ZStack {
                    if let next = deck.next {
                        CardView(card: next)
                            .scaleEffect(isSwiping ? 1 : 0.94)
                            .offset(y: isSwiping ? 0 : 10)
                    }

                    if let current = deck.current {
                        CardView(card: current)
                            .id(current.id)
                            .offset(offset)
                            .rotationEffect(.degrees(rotation))
                            .opacity(opacity)
                            .onTapGesture { swipeAway() }
                    } else {
                        Button("Shuffle again") { reshuffle() }
                            .buttonStyle(.borderedProminent)
                            .tint(.white)
                            .foregroundStyle(.black)
                            .controlSize(.large)
                    }
                }
                .padding(.horizontal, 32)
            }
        }
    }

    private func swipeAway() {
        guard !isSwiping else { return }
        isSwiping = true
        UIImpactFeedbackGenerator(style: .light).impactOccurred()

        let direction: CGFloat = Bool.random() ? 1 : -1
        withAnimation(.easeIn(duration: 0.3)) {
            offset = CGSize(width: direction * 500, height: CGFloat.random(in: -60...20))
            rotation = Double(direction) * Double.random(in: 12...25)
            opacity = 0
        } completion: {
            var t = Transaction()
            t.disablesAnimations = true
            withTransaction(t) {
                deck.advance()
                offset = .zero
                rotation = 0
                opacity = 1
                isSwiping = false
            }
        }
    }

    private func reshuffle() {
        deck.shuffle()
    }
}

#Preview {
    ContentView()
}
