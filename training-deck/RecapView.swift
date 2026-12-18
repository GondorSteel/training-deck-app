import SwiftUI

/// Shown when the deck is finished: total time, what was done, and a share button.
struct RecapView: View {
    let summary: WorkoutSummary
    let onShuffleAgain: () -> Void
    let onExit: () -> Void

    @State private var listHeight: CGFloat = 0

    var body: some View {
        VStack(spacing: 20) {
            Spacer(minLength: 0)

            VStack(spacing: 4) {
                Text("Workout complete")
                    .font(.title2.weight(.heavy))
                Text(summary.durationText)
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .monospacedDigit()
                Text("\(summary.cardCount) cards")
                    .font(.headline)
            }
            .foregroundStyle(.white)

            // Fits its content; scrolls only when the list is taller than the available space.
            ScrollView {
                entryList
                    .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { listHeight = $0 }
            }
            .scrollBounceBehavior(.basedOnSize)
            .frame(height: min(listHeight, 380))
            .background(.black.opacity(0.55), in: RoundedRectangle(cornerRadius: 16))

            VStack(spacing: 12) {
                ShareLink(item: summary.shareText) {
                    Label("Share", systemImage: "square.and.arrow.up")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.white)
                .foregroundStyle(.black)
                .controlSize(.large)

                Button(action: onShuffleAgain) {
                    Text("Shuffle again").frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.white)
                .controlSize(.large)

                Button(action: onExit) {
                    Text("Back to setup").frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.white)
                .controlSize(.large)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
    }

    private var entryList: some View {
        VStack(spacing: 0) {
            ForEach(Array(summary.entries.enumerated()), id: \.element.id) { index, entry in
                if index > 0 { Divider().overlay(.white.opacity(0.2)) }
                row(entry)
            }
        }
        .padding(.horizontal, 16)
    }

    private func row(_ entry: WorkoutSummary.Entry) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(entry.exercise.name)
                    .font(.headline)
                Text(entry.cards == 1 ? "1 card" : "\(entry.cards) cards")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white.opacity(0.85))
            }
            Spacer()
            Text(entry.totalText)
                .font(.headline.monospacedDigit())
        }
        .foregroundStyle(.white)
        .padding(.vertical, 12)
    }
}

#Preview {
    ZStack {
        GymBackground()
        RecapView(
            summary: WorkoutSummary(duration: 1425, tasks: [
                WorkoutTask(exercise: Exercise(id: "push-ups", name: "Push-ups"), amount: 9),
                WorkoutTask(exercise: Exercise(id: "push-ups", name: "Push-ups"), amount: 4),
                WorkoutTask(exercise: Exercise(id: "plank", name: "Plank", unit: .seconds), amount: 30),
            ]),
            onShuffleAgain: {}, onExit: {})
    }
}
