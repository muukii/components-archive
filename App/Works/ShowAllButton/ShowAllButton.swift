import SwiftUI

struct ShowAllButton: View {
    @Binding var expanded: Bool

    var body: some View {
        Button(expanded ? "Show Less" : "Show All") { expanded.toggle() }
            .font(.system(size: 13, weight: .medium))
            .foregroundStyle(.black)
            .buttonStyle(.plain)
            .frame(minHeight: 44)
    }
}

#Preview("Show All") {
    @Previewable @State var expanded = false
    ShowAllButton(expanded: $expanded)
}
