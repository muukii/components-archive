import SwiftUI

struct AddButton: View {
    let action: () -> Void
    @ScaledMetric(relativeTo: .caption) private var typeSize: CGFloat = 12

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                ZStack {
                    Capsule().frame(width: 11, height: 1.5)
                    Capsule().frame(width: 1.5, height: 11)
                }
                .accessibilityHidden(true)
                Text("Add")
                    .font(.system(size: typeSize, weight: .semibold))
                    .drawingGroup()
            }
            .fixedSize()
            .offset(x: 0.5, y: 0.5)
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .frame(minWidth: 67.5, minHeight: 29)
        }
        .buttonStyle(AddButtonStyle())
    }
}

private struct AddButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        let surface = Capsule(style: .continuous)
        let gold = Color(red: 239/255, green: 183/255, blue: 67/255)
        let edge = Color(red: 237/255, green: 169/255, blue: 0)
        configuration.label
            .background {
                surface.fill(configuration.isPressed ? edge : gold)
                    .shadow(color: .black.opacity(0.10), radius: 4, y: configuration.isPressed ? 1 : 3)
            }
            .overlay(surface.strokeBorder(edge, lineWidth: 1))
            .frame(minHeight: 44)
            .contentShape(Rectangle())
    }
}

#Preview("Add") {
    AddButton(action: {})
}
