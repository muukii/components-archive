import SwiftUI

struct ToolHeading: View {
    var body: some View {
        VStack(spacing: 12) {
            ConnectorMark().accessibilityHidden(true)
            Text("Connect your tools")
                .font(.system(size: 32, weight: .bold))
                .accessibilityAddTraits(.isHeader)
            Text("Connect to your favourite tools via MCP and let Agents work in them.")
                .font(.system(size: 13, weight: .medium))
                .opacity(0.60)
        }
        .foregroundStyle(.black)
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
    }
}

#Preview("Tool Heading") {
    ToolHeading().frame(width: 448)
}
