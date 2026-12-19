import SwiftUI

struct CollaborationCard<Content: View>: View {
    let title: String
    let symbol: String
    var earlyAccess = true
    @ViewBuilder let content: () -> Content

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 12, style: .continuous)
        ZStack(alignment: .bottomLeading) {
            shape.fill(LinearGradient(colors: [Color(white: 0.945), Color(white: 0.91)],
                                      startPoint: .top, endPoint: .bottom))
            content()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .mask(LinearGradient(stops: [
                    .init(color: .black, location: 0.74),
                    .init(color: .clear, location: 0.89)
                ], startPoint: .top, endPoint: .bottom))
            HStack(spacing: 8) {
                Image(systemName: symbol).frame(width: 16).accessibilityHidden(true)
                Text(title)
                if earlyAccess { EarlyAccessBadge() }
            }
            .font(.system(size: 15, weight: .medium))
            .fixedSize()
            .padding(16)
        }
        .foregroundStyle(.black)
        .clipShape(shape)
        .overlay(shape.strokeBorder(.black.opacity(0.10), lineWidth: 1))
    }
}
