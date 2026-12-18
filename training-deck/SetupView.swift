import SwiftUI

/// Shown when the app opens: pick an exercise per suit and a special movement per face card.
struct SetupView: View {
    let config: WorkoutConfig
    let onStart: () -> Void

    private let faceRanks: [Rank] = [.jack, .queen, .king]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(Suit.allCases, id: \.self) { suit in
                        suitRow(suit)
                    }
                } header: {
                    Text("Suits")
                } footer: {
                    Text("The card number is the amount. Aces count as 1. For timed exercises the number is seconds.")
                }

                Section {
                    ForEach(faceRanks, id: \.self) { rank in
                        faceRow(rank)
                    }
                } header: {
                    Text("Face cards")
                } footer: {
                    Text("Each face card has a fixed number of reps.")
                }
            }
            .scrollContentBackground(.hidden)
            .background(GymBackground())
            .navigationTitle("Training Deck")
            .safeAreaInset(edge: .bottom) {
                Button(action: onStart) {
                    Text("Start workout")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding()
                .background(.bar)
            }
        }
    }

    private func suitRow(_ suit: Suit) -> some View {
        HStack {
            Text(suit.symbol)
                .font(.largeTitle)
                .foregroundStyle(suit.isRed ? suit.color : Color.primary)
                .frame(width: 40)
            Text(suit.group.title)
                .font(.headline)
            Spacer()
            Picker("Exercise", selection: Binding(
                get: { config.exercise(for: suit) },
                set: { config.setExercise($0, for: suit) }
            )) {
                ForEach(suit.group.exercises) { exercise in
                    Text(exercise.displayName).tag(exercise)
                }
            }
            .pickerStyle(.menu)
            .labelsHidden()
        }
    }

    private func faceRow(_ rank: Rank) -> some View {
        HStack {
            VStack(alignment: .leading) {
                Text(rank.title)
                    .font(.headline)
                Text("\(rank.faceReps ?? 0) reps")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Picker("Movement", selection: Binding(
                get: { config.movement(for: rank) },
                set: { config.setMovement($0, for: rank) }
            )) {
                ForEach(Catalog.specialMovements) { movement in
                    Text(movement.displayName).tag(movement)
                }
            }
            .pickerStyle(.menu)
            .labelsHidden()
        }
    }
}

#Preview {
    SetupView(config: WorkoutConfig(defaults: UserDefaults(suiteName: "preview")!), onStart: {})
}
