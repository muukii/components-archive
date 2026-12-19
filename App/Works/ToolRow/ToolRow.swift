import SwiftUI

struct ToolRow: View {
    let tool: Tool
    @Binding var connected: Bool

    var body: some View {
        HStack(spacing: 16) {
            ToolIcon(tool: tool)
                .accessibilityHidden(true)
            Text(tool.id)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.black)
                .drawingGroup()
            Spacer(minLength: 0)
            ConnectionButton(tool: tool.id, connected: $connected)
        }
        .padding(.horizontal, 12)
        .frame(height: 50)
    }
}

private struct RowDemo: View {
    @State var connected: Bool

    var body: some View {
        ToolRow(tool: Tool.samples[1], connected: $connected)
            .frame(width: 288)
    }
}

#Preview("Tool Row · Add") {
    RowDemo(connected: false)
}

#Preview("Tool Row · Connected") {
    RowDemo(connected: true)
}
