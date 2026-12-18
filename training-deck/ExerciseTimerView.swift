import SwiftUI
import UIKit

/// Countdown for timed exercises. It only starts when the user taps Start.
struct ExerciseTimerView: View {
    let seconds: Int

    @State private var endDate: Date?
    @State private var remaining: Double
    @State private var finished = false

    init(seconds: Int) {
        self.seconds = seconds
        _remaining = State(initialValue: Double(seconds))
    }

    private var isRunning: Bool { endDate != nil }

    private var display: String {
        let total = Int(remaining.rounded(.up))
        return String(format: "%d:%02d", total / 60, total % 60)
    }

    var body: some View {
        VStack(spacing: 10) {
            Text(finished ? "Time!" : display)
                .font(.system(size: 44, weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.white)

            if isRunning || finished {
                Button("Reset", action: reset)
                    .buttonStyle(.bordered)
                    .tint(.white)
            } else {
                Button("Start", action: start)
                    .buttonStyle(.borderedProminent)
                    .tint(.white)
                    .foregroundStyle(.black)
            }
        }
        .task(id: endDate) {
            guard let end = endDate else { return }
            while !Task.isCancelled {
                let left = end.timeIntervalSinceNow
                if left <= 0 {
                    remaining = 0
                    finished = true
                    endDate = nil
                    UINotificationFeedbackGenerator().notificationOccurred(.success)
                    return
                }
                remaining = left
                try? await Task.sleep(for: .milliseconds(100))
            }
        }
    }

    private func start() {
        finished = false
        remaining = Double(seconds)
        endDate = Date().addingTimeInterval(Double(seconds))
    }

    private func reset() {
        endDate = nil
        finished = false
        remaining = Double(seconds)
    }
}

#Preview {
    ZStack {
        Color.green.opacity(0.5).ignoresSafeArea()
        ExerciseTimerView(seconds: 30)
    }
}
