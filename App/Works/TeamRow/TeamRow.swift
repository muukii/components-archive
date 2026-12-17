import SwiftUI

struct TeamRow: View {
    let title: String
    let action: () -> Void
    var isPlaceholder = false
    @ScaledMetric(relativeTo: .footnote) private var typeSize: CGFloat = 13

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Group {
                    if isPlaceholder {
                        RoundedRectangle(cornerRadius: 5, style: .continuous)
                            .fill(.white.opacity(0.36))
                    } else {
                        SproutMark()
                    }
                }
                .frame(width: 15, height: 15)
                .accessibilityHidden(true)
                HStack(spacing: 6) {
                    if isPlaceholder {
                        HStack(spacing: 4) {
                            Capsule().fill(.white.opacity(0.50)).frame(width: 62, height: 8)
                            Capsule().fill(.white.opacity(0.36)).frame(width: 36, height: 8)
                        }
                    } else {
                        Text(title)
                            .font(.system(size: typeSize, weight: .medium))
                            .lineLimit(1)
                    }
                    Image(systemName: "chevron.right")
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundStyle(.white.opacity(0.54))
                        .accessibilityHidden(true)
                }
                .drawingGroup()
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(minHeight: 38)
        }
        .buttonStyle(TeamRowStyle())
        .accessibilityLabel(isPlaceholder ? "Workspace" : title)
    }
}

private struct TeamRowStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        let surface = RoundedRectangle(cornerRadius: 12.5, style: .continuous)
        configuration.label
            .background(.white.opacity(configuration.isPressed ? 0.17 : 0.105), in: surface)
            .overlay(surface.strokeBorder(.white.opacity(0.10), lineWidth: 0.5))
            .frame(minHeight: 44)
            .contentShape(Rectangle())
    }
}

private struct SproutMark: View {
    var body: some View {
        let leaf = UnevenRoundedRectangle(topLeadingRadius: 5, bottomTrailingRadius: 5, style: .circular)
        ZStack(alignment: .topLeading) {
            leaf.fill(Color(red: 0.82, green: 0.96, blue: 0.42))
                .frame(width: 7, height: 7)
            leaf.fill(Color(red: 0.23, green: 0.85, blue: 0.66))
                .frame(width: 7, height: 7)
                .offset(y: 8)
            leaf.fill(Color(red: 0.52, green: 0.94, blue: 0.63))
                .frame(width: 7, height: 11)
                .scaleEffect(x: -1, y: 1)
                .offset(x: 8, y: 4)
        }
        .frame(width: 15, height: 15, alignment: .topLeading)
    }
}

#Preview("Fernwood Studio") {
    TeamRow(title: "Fernwood Studio", action: {})
        .frame(width: 281)
}

#Preview("Workspace · Mock") {
    TeamRow(title: "", action: {}, isPlaceholder: true)
        .frame(width: 281)
}
