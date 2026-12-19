import SwiftUI

struct ProjectRow: View {
    let title: String
    let number: String
    let time: String
    var member = 0

    var body: some View {
        HStack(spacing: 9) {
            MemberAvatar(index: member)
            Text(title).font(.system(size: 10, weight: .medium))
            Spacer()
            HStack(spacing: 3) {
                Image(systemName: "arrow.triangle.branch").font(.system(size: 8))
                Text("#" + number)
            }.opacity(0.4)
            HStack(spacing: 5) {
                Circle().fill(.blue).frame(width: 4, height: 4)
                Text(time).opacity(0.4)
            }
        }
        .font(.system(size: 9.5)).foregroundStyle(.black)
        .frame(height: 27)
    }
}

#Preview("Project · Row") {
    ProjectRow(title: "Polish the signup form", number: "13696", time: "3m").frame(width: 288)
}
