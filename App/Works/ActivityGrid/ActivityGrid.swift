import SwiftUI

struct ActivityGrid: View {
    private let months = ["Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov"]

    var body: some View {
        VStack(spacing: 4) {
            HStack(spacing: 0) {
                ForEach(months, id: \.self) { month in
                    Text(month).frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .font(.system(size: 7)).foregroundStyle(.black.opacity(0.4))
            Canvas { context, size in
                let pitch = size.width / 43
                for column in 0..<43 {
                    let distance = [6, 10, 19, 23, 32, 40].map { abs($0 - column) }.min() ?? 0
                    for row in 0..<7 {
                        let noise = (column * 7 + row * 13 + column * row) % 5
                        let level = max(0, 4 - distance - abs(row - 2) - noise / 3)
                        let opacity = [noise < 2 ? 0.04 : 0.19, 0.19, 0.38, 0.60, 0.87][level]
                        let cell = CGRect(x: CGFloat(column) * pitch, y: CGFloat(row) * pitch,
                                          width: pitch * 0.78, height: pitch * 0.78)
                        context.fill(Path(roundedRect: cell, cornerRadius: pitch * 0.2, style: .continuous),
                                     with: .color(.black.opacity(opacity)))
                    }
                }
            }
            .aspectRatio(43.0 / 7, contentMode: .fit)
        }
        .accessibilityElement()
        .accessibilityLabel("Weekly activity from February to November")
    }
}

#Preview("Project · Activity Grid") {
    ActivityGrid().frame(width: 440)
}
