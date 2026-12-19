import SwiftUI

struct SharedArtifacts: View {
    @State private var selection = 1
    private let files: [(String, String, ArtifactRow.Kind)] = [
        ("Signups by week", "signups-report.html", .code),
        ("Launch plan", "launch-plan.md", .document),
        ("Product shot", "retro-computer.png", .computer),
        ("3D animation", "glass-sphere.mp4", .sphere),
        ("Brand voice skill", "SKILL.md", .document),
        ("Release notes", "notes.md", .document),
        ("Overview", "index.html", .code),
        ("Team brief", "brief.md", .document)
    ]

    var body: some View {
        CollaborationCard(title: "Shared Artifacts", symbol: "cube", earlyAccess: false) {
            VStack(alignment: .leading, spacing: 1) {
                HStack(spacing: 5) {
                    Text("Outputs")
                    Text(files.count, format: .number).opacity(0.65)
                }
                .font(.system(size: 10, weight: .medium))
                .opacity(0.6).padding(.leading, 6).padding(.bottom, 8)
                ForEach(files.indices.prefix(6), id: \.self) { index in
                    let file = files[index]
                    Button { selection = index } label: {
                        ArtifactRow(title: file.0, filename: file.1, kind: file.2, selected: selection == index)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(selection == index ? .isSelected : [])
                }
            }
            .padding(.horizontal, 10).padding(.top, 11)
        }
        .frame(width: 291, height: 264)
    }
}

#Preview("Shared Artifacts") {
    SharedArtifacts()
}
