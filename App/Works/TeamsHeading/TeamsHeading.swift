import SwiftUI

struct TeamsHeading: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Label("For Teams", systemImage: "person.2")
                .font(.system(size: 13, weight: .medium))
            Text("Raycast Agents\nis designed for\ncollaboration.")
                .font(.system(size: 36, weight: .bold))
                .lineSpacing(-2)
                .accessibilityAddTraits(.isHeader)
        }
        .foregroundStyle(.black).fixedSize()
    }
}

#Preview("Teams · Heading") {
    TeamsHeading()
}
