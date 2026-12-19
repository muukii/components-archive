import SwiftUI

struct ConnectionButton: View {
    let tool: String
    @Binding var connected: Bool

    var body: some View {
        Button {
            connected.toggle()
        } label: {
            HStack(spacing: 6) {
                if connected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 8, weight: .bold))
                }
                Text(connected ? "Connected" : "Add")
                    .font(.system(size: connected ? 11 : 13, weight: .medium))
            }
            .fixedSize()
            .drawingGroup()
            .foregroundStyle(.black.opacity(connected ? 0.60 : 1))
            .padding(.horizontal, connected ? 9 : 12)
            .frame(height: 24)
        }
        .buttonStyle(ConnectionStyle(connected: connected))
        .accessibilityLabel(connected ? "Disconnect \(tool)" : "Add \(tool)")
        .accessibilityValue(connected ? "Connected" : "Not connected")
    }
}

private struct ConnectionStyle: ButtonStyle {
    let connected: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(.black.opacity(configuration.isPressed ? 0.16 : connected ? 0.05 : 0.10),
                        in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            .frame(minHeight: 44)
            .contentShape(Rectangle())
    }
}


private struct ConnectionDemo: View {
    @State var connected: Bool

    var body: some View {
        ConnectionButton(tool: "Relay", connected: $connected)
    }
}

#Preview("Connection · Add") {
    ConnectionDemo(connected: false)
}

#Preview("Connection · Connected") {
    ConnectionDemo(connected: true)
}
