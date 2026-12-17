import SwiftUI

struct OnlineBadge: View {
    var body: some View {
        HStack(spacing: 8) {
            Circle().fill(.mint).frame(width: 8, height: 8)
            Text("Online").font(.system(size: 14, weight: .medium))
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16).padding(.vertical, 10)
        .background(.black.opacity(0.55), in: Capsule())
    }
}

#Preview("Online") {
    OnlineBadge()
}
