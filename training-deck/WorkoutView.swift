import SwiftUI
import UIKit

/// The deck. The card only moves on when it is swiped to the right; taps do nothing.
struct WorkoutView: View {
    let config: WorkoutConfig
    let onExit: () -> Void

    @State private var deck = Deck()
    @State private var offset: CGSize = .zero
    @State private var isFlinging = false
    @State private var confirmExit = false
    @State private var startDate = Date()
    @State private var finishDate: Date?
    @State private var completed: [WorkoutTask] = []

    /// Rightward distance (points) after which a release counts as a swipe.
    private let swipeThreshold: CGFloat = 110

    /// 0...1, how far the top card has been dragged to the right.
    private var progress: CGFloat { min(max(offset.width / swipeThreshold, 0), 1) }

    var body: some View {
        ZStack {
            GymBackground()

            if deck.current == nil {
                RecapView(summary: summary, onShuffleAgain: restart, onExit: onExit)
            } else {
                VStack(spacing: 16) {
                    header
                    cardStack
                        .frame(maxHeight: .infinity)
                    prompt
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 8)
            }
        }
        .tint(.white)
        .confirmationDialog("End this workout?", isPresented: $confirmExit, titleVisibility: .visible) {
            Button("End workout", role: .destructive, action: onExit)
            Button("Keep going", role: .cancel) {}
        }
    }

    private var header: some View {
        HStack {
            Button {
                confirmExit = true
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.white.opacity(0.8))
            }
            Spacer()
            Text("\(deck.position) / \(deck.total)")
                .font(.headline.monospacedDigit())
                .foregroundStyle(.white.opacity(0.85))
            Spacer()
            Color.clear.frame(width: 28, height: 28)
        }
    }

    private var cardStack: some View {
        ZStack {
            if let next = deck.next {
                CardView(card: next)
                    .scaleEffect(0.94 + 0.06 * progress)
                    .offset(y: 10 * (1 - progress))
            }

            if let current = deck.current {
                CardView(card: current)
                    .id(current.id)
                    .offset(offset)
                    .rotationEffect(.degrees(Double(offset.width) / 20))
                    .gesture(swipeGesture)
            }
        }
        .padding(.horizontal, 16)
    }

    private var summary: WorkoutSummary {
        WorkoutSummary(duration: (finishDate ?? Date()).timeIntervalSince(startDate), tasks: completed)
    }

    private func restart() {
        deck.shuffle()
        completed = []
        finishDate = nil
        startDate = Date()
    }

    @ViewBuilder
    private var prompt: some View {
        if let current = deck.current {
            let task = config.task(for: current)
            VStack(spacing: 6) {
                Text(task.exercise.name)
                    .font(.title2.bold())
                Text(task.amountText)
                    .font(.title3.weight(.semibold))
                if task.exercise.unit == .seconds {
                    ExerciseTimerView(seconds: task.amount)
                        .id(current.id)
                        .padding(.top, 4)
                }
                Text("Swipe the card right when you're done")
                    .font(.footnote.weight(.semibold))
                    .opacity(0.9)
                    .padding(.top, 4)
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(.black.opacity(0.55), in: RoundedRectangle(cornerRadius: 16))
            .frame(maxWidth: .infinity, minHeight: 150, alignment: .top)
        } else {
            Color.clear.frame(height: 150)
        }
    }

    private var swipeGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                guard !isFlinging else { return }
                let dx = value.translation.width
                // Dragging left is heavily resisted: only a rightward swipe advances.
                offset = CGSize(width: dx > 0 ? dx : dx / 6, height: value.translation.height / 8)
            }
            .onEnded { value in
                guard !isFlinging else { return }
                let dx = value.translation.width
                let flicked = dx > 40 && value.predictedEndTranslation.width > 300
                if dx > swipeThreshold || flicked {
                    flingAway()
                } else {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                        offset = .zero
                    }
                }
            }
    }

    private func flingAway() {
        isFlinging = true
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        withAnimation(.easeOut(duration: 0.25)) {
            offset = CGSize(width: 700, height: offset.height)
        } completion: {
            var transaction = Transaction()
            transaction.disablesAnimations = true
            withTransaction(transaction) {
                if let card = deck.current { completed.append(config.task(for: card)) }
                deck.advance()
                if deck.current == nil { finishDate = Date() }
                offset = .zero
                isFlinging = false
            }
        }
    }
}

#Preview {
    WorkoutView(config: WorkoutConfig(defaults: UserDefaults(suiteName: "preview")!), onExit: {})
}
