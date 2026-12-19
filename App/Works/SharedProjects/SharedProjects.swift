import SwiftUI

struct SharedProjects: View {
    var body: some View {
        CollaborationCard(title: "Shared Projects", symbol: "folder") {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 6) {
                    Text("App Launch").font(.system(size: 14, weight: .bold))
                    Text("1,159").fontWeight(.medium)
                    Text("PRs shipped").opacity(0.6)
                    Image(systemName: "chevron.down").font(.system(size: 6)).opacity(0.6)
                    Spacer()
                    AvatarStack()
                }
                .font(.system(size: 10))
                ActivityGrid().padding(.vertical, 11)
                HStack(spacing: 5) {
                    Text("In progress")
                    Text("57").opacity(0.7)
                }
                .font(.system(size: 9.5)).opacity(0.42).padding(.bottom, 5)
                ProjectRow(title: "Polish the signup form", number: "13696", time: "3m", member: 2)
                ProjectRow(title: "Add passkey support", number: "13695", time: "4m", member: 1)
                ProjectRow(title: "Speed up the pricing page", number: "13689", time: "23m")
                ProjectRow(title: "Improve onboarding", number: "13684", time: "31m", member: 4)
            }
            .frame(width: 440).padding(.top, 20).frame(maxWidth: .infinity)
        }
        .frame(width: 594, height: 284)
    }
}

#Preview("Shared Projects") {
    SharedProjects()
}
