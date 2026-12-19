import SwiftUI

struct EarlyAccessBadge: View {
    var body: some View {
        Text("Early Access")
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(.black.opacity(0.58))
            .padding(.horizontal, 8)
            .frame(height: 16)
            .background(.black.opacity(0.10), in: Capsule())
            .fixedSize()
    }
}

#Preview("Early Access · Badge") {
    EarlyAccessBadge()
}
