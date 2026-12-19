import SwiftUI

struct ThreadBubble: View {
    let message: String
    var mention: String?

    var body: some View {
        HStack(spacing: 4) {
            if let mention {
                HStack(spacing: 3) {
                    MemberAvatar(index: 1, size: 11)
                    Text(mention).font(.system(size: 10))
                }
                .padding(.horizontal, 3).frame(height: 16)
                .background(.black.opacity(0.09), in: RoundedRectangle(cornerRadius: 4, style: .continuous))
            }
            Text(message).font(.system(size: 12))
        }
        .foregroundStyle(.black.opacity(0.87))
        .padding(.horizontal, 10).padding(.vertical, 8)
        .frame(minHeight: 32)
        .background(mention == nil ? Color.black.opacity(0.05) : Color.blue.opacity(0.14),
                    in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

#Preview("Thread · Mention") {
    ThreadBubble(message: "can you take over from here?", mention: "Alex A")
}

#Preview("Thread · Reply") {
    ThreadBubble(message: "Let’s round the buttons a bit.")
}
