import SwiftUI

/// Root view: the setup screen first, then the workout once the user starts.
struct ContentView: View {
    @State private var config = WorkoutConfig()
    @State private var isTraining = false

    var body: some View {
        Group {
            if isTraining {
                WorkoutView(config: config, onExit: { isTraining = false })
            } else {
                SetupView(config: config, onStart: { isTraining = true })
            }
        }
        // The gym floor is dark, so use light text and controls everywhere.
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
