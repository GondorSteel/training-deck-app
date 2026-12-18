import SwiftUI

/// Full-screen rubber gym floor, tiled, with a dark overlay so white text stays readable.
struct GymBackground: View {
    var body: some View {
        Image("GymFloor")
            .resizable(resizingMode: .tile)
            .overlay(Color.black.opacity(0.45))
            .ignoresSafeArea()
    }
}
