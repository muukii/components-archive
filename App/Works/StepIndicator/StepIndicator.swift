import SwiftUI

struct StepIndicator: View {
    @Binding var step: Int
    let count: Int
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<count, id: \.self) { index in
                Capsule().fill(.black.opacity(step == index ? 1 : 0.10))
                    .frame(width: step == index ? 52 : 14, height: 4)
            }
        }
        .animation(reduceMotion ? nil : .snappy, value: step)
        .frame(height: 44)
        .contentShape(Rectangle())
        .onTapGesture { step = (step + 1) % count }
        .accessibilityElement()
        .accessibilityLabel("Step")
        .accessibilityValue("\(step + 1) of \(count)")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: step = min(count - 1, step + 1)
            case .decrement: step = max(0, step - 1)
            @unknown default: break
            }
        }
    }
}

#Preview("Step Indicator") {
    @Previewable @State var step = 2
    StepIndicator(step: $step, count: 7)
}

#Preview("Step Indicator · Last") {
    @Previewable @State var step = 6
    StepIndicator(step: $step, count: 7)
}
