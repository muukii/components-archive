import SwiftUI

struct OnboardingButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        let shape = Capsule(style: .continuous)
        configuration.label
            .foregroundStyle(.black)
            .background {
                shape.fill(.white.opacity(configuration.isPressed ? 0.10 : 0.30))
                    .overlay(shape.strokeBorder(.white.opacity(0.85), lineWidth: 1))
                    .overlay(shape.stroke(.black.opacity(0.20), lineWidth: 0.5))
            }
            .frame(minWidth: 44, minHeight: 44)
            .contentShape(Rectangle())
    }
}
