import SwiftUI

struct ComposeButton: View {
    var body: some View {
        Image(systemName: "square.and.pencil")
            .font(.system(size: 23, weight: .medium))
            .foregroundStyle(.black)
            .frame(width: 56, height: 56)
            .background(.white, in: Circle())
            .shadow(color: .black.opacity(0.16), radius: 8, y: 4)
    }
}

#Preview("Compose") {
    ComposeButton()
}
