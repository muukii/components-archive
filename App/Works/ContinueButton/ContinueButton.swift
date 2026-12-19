import SwiftUI

struct ContinueButton: View {
    var title = "Continue"
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 7) {
                Text(title).font(.system(size: 13, weight: .medium))
                Image(systemName: "return")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.black.opacity(0.6))
                    .frame(width: 17, height: 17)
                    .overlay(RoundedRectangle(cornerRadius: 5, style: .continuous)
                        .strokeBorder(.black.opacity(0.2), lineWidth: 1))
                    .accessibilityHidden(true)
            }
            .fixedSize()
            .padding(.horizontal, 24)
            .frame(minWidth: 128, minHeight: 40)
        }
        .buttonStyle(OnboardingButtonStyle())
        .keyboardShortcut(.defaultAction)
    }
}

#Preview("Continue") {
    ContinueButton(action: {})
}

#Preview("Start Using Agents") {
    ContinueButton(title: "Start Using Agents", action: {})
}
