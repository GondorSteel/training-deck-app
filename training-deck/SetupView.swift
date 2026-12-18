import SwiftUI

/// Shown when the app opens: pick an exercise per suit and a special movement per face card.
struct SetupView: View {
    let config: WorkoutConfig
    let onStart: () -> Void

    /// Black and red suits alternate in the list.
    private static let suitOrder: [Suit] = [.spades, .hearts, .clubs, .diamonds]

    private let faceRanks: [Rank] = [.jack, .queen, .king]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(Self.suitOrder, id: \.self) { suit in
                        suitRow(suit)
                    }
                } header: {
                    sectionHeader("Suits")
                }

                Section {
                    ForEach(faceRanks, id: \.self) { rank in
                        faceRow(rank)
                    }
                } header: {
                    sectionHeader("Face cards")
                }
            }
            .scrollContentBackground(.hidden)
            .background(GymBackground(overlayOpacity: 0.7))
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

    /// Headers sit on a dark pill so the rubber flecks don't cut through the text.
    private func sectionHeader(_ text: String) -> some View {
        Text(text)
            .font(.subheadline.weight(.heavy))
            .textCase(nil)
            .foregroundStyle(.white)
            .readableOnTexture()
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
            .tint(.white)
        }
    }

    private func faceRow(_ rank: Rank) -> some View {
        HStack {
            VStack(alignment: .leading) {
                Text(rank.title)
                    .font(.headline)
                Text("\(rank.faceReps ?? 0) reps")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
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
            .tint(.white)
        }
    }
}

#Preview {
    SetupView(config: WorkoutConfig(defaults: UserDefaults(suiteName: "preview")!), onStart: {})
}
