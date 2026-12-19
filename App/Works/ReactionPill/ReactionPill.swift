import SwiftUI

struct ReactionPill: View {
    @State private var reacted = false

    var body: some View {
        Button { reacted.toggle() } label: {
            HStack(spacing: 4) {
                Text("👌").font(.system(size: 12))
                Text(reacted ? "2" : "1").font(.system(size: 10)).foregroundStyle(.black.opacity(0.6))
            }
            .padding(.horizontal, 7).frame(height: 19)
            .background(reacted ? Color.blue.opacity(0.16) : Color.black.opacity(0.05), in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(reacted ? "Remove reaction" : "React")
        .accessibilityValue(reacted ? "2" : "1")
    }
}

#Preview("Reaction Pill") {
    ReactionPill()
}
