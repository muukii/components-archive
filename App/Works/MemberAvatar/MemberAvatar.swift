import SwiftUI

struct MemberAvatar: View {
    let index: Int
    var size: CGFloat = 15
    private let palette: [Color] = [.gray, .cyan, .orange, .indigo, .pink, .mint]

    var body: some View {
        ZStack {
            Circle().fill(palette[index % palette.count].gradient)
            Image(systemName: "person.fill")
                .font(.system(size: size * 0.78))
                .offset(y: size * 0.14)
                .foregroundStyle(.black.opacity(0.68))
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }
}

#Preview("Member Avatar") {
    MemberAvatar(index: 1)
}
