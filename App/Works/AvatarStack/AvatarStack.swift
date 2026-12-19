import SwiftUI

struct AvatarStack: View {
    var body: some View {
        HStack(spacing: 7) {
            HStack(spacing: -3) {
                ForEach(0..<6) { index in
                    MemberAvatar(index: index)
                        .overlay(Circle().stroke(Color(white: 0.94), lineWidth: 1.5))
                }
            }
            Text("+4").font(.system(size: 9)).foregroundStyle(.black.opacity(0.4))
        }
        .accessibilityElement()
        .accessibilityLabel("10 members")
    }
}

#Preview("Avatar Stack") {
    AvatarStack()
}
