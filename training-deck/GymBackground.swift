import SwiftUI

/// Full-screen rubber gym floor, tiled, with a dark overlay so white text stays readable.
struct GymBackground: View {
    var overlayOpacity: Double = 0.45

    var body: some View {
        Image("GymFloor")
            .resizable(resizingMode: .tile)
            .overlay(Color.black.opacity(overlayOpacity))
            .ignoresSafeArea()
    }
}

extension View {
    /// Translucent dark pill behind small text that sits directly on the gym texture.
    func readableOnTexture() -> some View {
        self
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(.black.opacity(0.55), in: RoundedRectangle(cornerRadius: 8))
    }
}
