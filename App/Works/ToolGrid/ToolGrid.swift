import SwiftUI

struct ToolGrid: View {
    @State private var connected: Set<String> = ["Relay"]
    let columns: Int
    private let rows = 5

    var body: some View {
        let tools = Tool.samples
        VStack(spacing: 0) {
            ForEach(0..<rows, id: \.self) { row in
                HStack(spacing: 0) {
                    ForEach(0..<columns, id: \.self) { column in
                        let tool = tools[row * columns + column]
                        ToolRow(tool: tool, connected: Binding(
                            get: { connected.contains(tool.id) },
                            set: { if $0 { connected.insert(tool.id) } else { connected.remove(tool.id) } }
                        ))
                    }
                }

            }
        }
        .background {
            Canvas { context, size in
                let ink = Color.black.opacity(0.11)
                func rule(_ rect: CGRect, vertical: Bool) {
                    context.fill(Path(rect), with: .linearGradient(
                        Gradient(stops: [.init(color: .clear, location: 0), .init(color: ink, location: 0.12),
                                         .init(color: ink, location: 0.88), .init(color: .clear, location: 1)]),
                        startPoint: .zero, endPoint: vertical ? CGPoint(x: 0, y: size.height) : CGPoint(x: size.width, y: 0)))
                }
                for i in 1..<rows {
                    rule(CGRect(x: 0, y: CGFloat(i * 50), width: size.width, height: 1), vertical: false)
                }
                for i in 1..<columns {
                    rule(CGRect(x: size.width * CGFloat(i) / CGFloat(columns), y: 0, width: 1, height: size.height), vertical: true)
                }
            }
        }
    }
}


#Preview("Tool Grid · Column") {
    ToolGrid(columns: 1).frame(width: 288)
}

#Preview("Tool Grid · All") {
    ToolGrid(columns: 3).frame(width: 894)
}
