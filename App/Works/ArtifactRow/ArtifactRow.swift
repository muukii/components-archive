import SwiftUI

struct ArtifactRow: View {
    enum Kind { case code, document, computer, sphere }
    let title: String
    let filename: String
    let kind: Kind
    var selected = false

    var body: some View {
        HStack(spacing: 7) {
            ZStack {
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .fill(.black.opacity(0.05))
                switch kind {
                case .sphere:
                    Circle().fill(RadialGradient(colors: [.white, .indigo, Color(red: 0.15, green: 0.08, blue: 0.29), .white],
                                                 center: UnitPoint(x: 0.32, y: 0.25), startRadius: 0, endRadius: 16))
                        .frame(width: 20, height: 20).shadow(color: .black.opacity(0.32), radius: 1, y: 2)
                case .computer:
                    Image(systemName: "macpro.gen1.fill").font(.system(size: 19))
                case .code, .document:
                    Image(systemName: kind == .code ? "chevron.left.forwardslash.chevron.right" : "doc")
                        .font(.system(size: 11, weight: .semibold)).opacity(0.6)
                }
            }
            .frame(width: 26, height: 26)
            .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.system(size: 11, weight: .medium))
                Text(filename).font(.system(size: 9.5)).opacity(0.4)
            }
            Spacer()
            if selected {
                Image(systemName: "ellipsis").font(.system(size: 8)).opacity(0.6)
            }
        }
        .foregroundStyle(.black)
        .padding(.horizontal, 6)
        .frame(height: 35)
        .background(.black.opacity(selected ? 0.05 : 0), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

#Preview("Artifact · Selected") {
    ArtifactRow(title: "Launch plan", filename: "launch-plan.md", kind: .document, selected: true)
        .frame(width: 271)
}

#Preview("Artifact · Sphere") {
    ArtifactRow(title: "3D animation", filename: "glass-sphere.mp4", kind: .sphere)
        .frame(width: 271)
}
