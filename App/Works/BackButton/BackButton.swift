import SwiftUI

struct BackButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "chevron.left")
                .font(.system(size: 12, weight: .bold))
                .frame(width: 40, height: 40)
        }
        .buttonStyle(OnboardingButtonStyle())
        .accessibilityLabel("Back")
    }
}

#Preview("Back") {
    BackButton(action: {})
}
