import SwiftUI

struct EarlyAccessButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("Apply for Early Access")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(.black)
                .frame(width: 208, height: 40)
                .background(.black.opacity(0.10), in: Capsule())
                .frame(height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview("Early Access · Button") {
    EarlyAccessButton(action: {})
}
