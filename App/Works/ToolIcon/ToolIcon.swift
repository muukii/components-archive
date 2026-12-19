import SwiftUI

struct Tool: Identifiable {
    let id: String
    let symbol: String
    let color: Color

    init(_ name: String, _ symbol: String, _ color: Color) {
        id = name
        self.symbol = symbol
        self.color = color
    }

    static let samples = [
        Tool("Rayline", "rays", .red), Tool("Relay", "bubble.left.and.bubble.right.fill", .teal),
        Tool("Orbit", "circle.hexagongrid.fill", .green),
        Tool("Branch", "arrow.triangle.branch", .black), Tool("Phase", "circle.lefthalf.filled", .black),
        Tool("Notes", "doc.text.fill", .gray),
        Tool("Summit", "mountain.2.fill", .purple), Tool("Atlas", "location.north.fill", .blue),
        Tool("Vertex", "triangle.fill", .black),
        Tool("Flash", "bolt.fill", .mint), Tool("Ledger", "creditcard.fill", .indigo),
        Tool("Signal", "chart.bar.fill", .black),
        Tool("Cloudline", "cloud.fill", .orange), Tool("Beacon", "antenna.radiowaves.left.and.right", .purple),
        Tool("Spark", "asterisk", .orange)
    ]
}


struct ToolIcon: View {
    let tool: Tool

    var body: some View {
        Image(systemName: tool.symbol)
            .font(.system(size: 12, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: 22, height: 22)
            .background(tool.color.gradient, in: RoundedRectangle(cornerRadius: 6, style: .continuous))
            .accessibilityLabel(tool.id)
    }
}

#Preview("Tool Icon") {
    ToolIcon(tool: Tool.samples[1])
}
