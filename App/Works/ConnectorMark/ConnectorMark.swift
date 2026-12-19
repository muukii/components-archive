import SwiftUI

struct ConnectorMark: View {
    var body: some View {
        let tile = RoundedRectangle(cornerRadius: 15, style: .continuous)
        tile.fill(LinearGradient(colors: [Color(red: 0.19, green: 0.23, blue: 0.29),
                                          Color(red: 0.09, green: 0.13, blue: 0.20)],
                                 startPoint: .top, endPoint: .bottom))
            .overlay(tile.strokeBorder(.white.opacity(0.14), lineWidth: 1))
            .overlay {
                Path { path in
                    path.move(to: CGPoint(x: 0, y: 12))
                    path.addLine(to: CGPoint(x: 22, y: 12))
                    path.addArc(center: CGPoint(x: 22, y: 18), radius: 6, startAngle: .degrees(-90), endAngle: .degrees(90), clockwise: false)
                    path.addLine(to: CGPoint(x: 6, y: 24))
                    path.move(to: CGPoint(x: 22, y: 18))
                    path.addLine(to: CGPoint(x: 6, y: 18))
                    path.addArc(center: CGPoint(x: 6, y: 24), radius: 6, startAngle: .degrees(-90), endAngle: .degrees(-270), clockwise: true)
                    path.addLine(to: CGPoint(x: 22, y: 30))
                    path.move(to: CGPoint(x: 16, y: 24))
                    path.addLine(to: CGPoint(x: 22, y: 24))
                    path.addArc(center: CGPoint(x: 22, y: 30), radius: 6, startAngle: .degrees(-90), endAngle: .degrees(90), clockwise: false)
                    path.addLine(to: CGPoint(x: 0, y: 36))
                    path.addLine(to: CGPoint(x: 0, y: 41))
                }
                .stroke(.white, style: StrokeStyle(lineWidth: 2.6, lineCap: .round, lineJoin: .round))
                .frame(width: 28, height: 48)
                .rotationEffect(.degrees(-45))
            }
            .frame(width: 56, height: 56)
            .accessibilityLabel("Connector")
    }
}

#Preview("Connector Mark") {
    ConnectorMark()
}
