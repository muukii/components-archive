import SwiftUI

struct SharedThreads: View {
    private func author(_ name: String, index: Int) -> some View {
        HStack(spacing: 5) {
            MemberAvatar(index: index, size: 12)
            Text(name).font(.system(size: 10, weight: .medium)).opacity(0.60)
        }
    }

    var body: some View {
        CollaborationCard(title: "Shared Threads", symbol: "bubble.left") {
            VStack(alignment: .leading, spacing: 4) {
                VStack(alignment: .trailing, spacing: 3) {
                    author("Thomas", index: 0)
                    ThreadBubble(message: "can you take over from here?", mention: "Alex A")
                    ReactionPill()
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                author("Alex A", index: 1).padding(.top, 4)
                ThreadBubble(message: "Let’s round the buttons a bit.")
                Text("I’ll increase the radius from 6 to 8 px.").padding(.top, 12)
                Text("Editing files").opacity(0.48).padding(.top, 12)
            }
            .font(.system(size: 12))
            .padding(18)
        }
        .frame(width: 291, height: 264)
    }
}

#Preview("Shared Threads") {
    SharedThreads()
}
