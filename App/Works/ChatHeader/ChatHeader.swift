import SwiftUI

#if canImport(UIKit)
import UIKit

/// The same UIKit hierarchy is used on screen and for offscreen Core Animation rendering.
final class ChatHeaderView: UIView {
    private let menu = UIButton(type: .custom)
    private let separator = CALayer()
    private let labels = ["Chat", "/", "Messages"].map { title in
        let label = UILabel()
        label.text = title
        label.font = .systemFont(ofSize: 19, weight: .medium)
        label.textColor = .white.withAlphaComponent(0.91)
        return label
    }
    var toggle: () -> Void = {}

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        menu.accessibilityLabel = "Toggle sidebar"
        menu.addAction(UIAction { [weak self] _ in self?.toggle() }, for: .touchUpInside)
        for y in [16, 24] {
            for x in [16, 24] {
                let dot = CALayer()
                dot.frame = CGRect(x: x, y: y, width: 4, height: 4)
                dot.cornerRadius = 2
                dot.backgroundColor = UIColor.white.withAlphaComponent(0.91).cgColor
                menu.layer.addSublayer(dot)
            }
        }
        addSubview(menu)
        labels[1].alpha = 0.46
        labels[2].alpha = 0.73
        labels.forEach { addSubview($0) }
        separator.backgroundColor = UIColor.white.withAlphaComponent(0.14).cgColor
        layer.addSublayer(separator)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        menu.frame = CGRect(x: 8, y: 10, width: 44, height: 44)
        var x: CGFloat = 60
        for label in labels {
            let width = ceil(label.intrinsicContentSize.width)
            label.frame = CGRect(x: x, y: 0, width: width, height: 64)
            x += width + 8
        }
        separator.frame = CGRect(x: 0, y: 64, width: bounds.width, height: 0.6)
        updateResolution()
    }

    var pixelsPerPoint: CGFloat = 1 {
        didSet { updateResolution() }
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updateResolution()
    }

    private func updateResolution() {
        for label in labels where label.contentScaleFactor != pixelsPerPoint {
            label.contentScaleFactor = pixelsPerPoint
            label.setNeedsDisplay()
        }
    }

    func snapshot(scale: CGFloat) -> UIImage {
        pixelsPerPoint = scale
        layoutIfNeeded()
        let format = UIGraphicsImageRendererFormat()
        format.scale = scale
        format.opaque = false
        return UIGraphicsImageRenderer(size: bounds.size, format: format).image { context in
            layer.render(in: context.cgContext)
        }
    }
}

private struct LiveHeader: UIViewRepresentable {
    var pixelsPerPoint: CGFloat
    var toggle: () -> Void

    func makeUIView(context: Context) -> ChatHeaderView { ChatHeaderView(frame: .zero) }
    func updateUIView(_ view: ChatHeaderView, context: Context) {
        view.pixelsPerPoint = pixelsPerPoint
        view.toggle = toggle
    }
}

struct ChatHeader: View {
    @Environment(\.displayScale) private var displayScale
    let width: CGFloat
    let magnification: CGFloat
    let previewFit: CGFloat?
    let exportScale: CGFloat
    let toggle: () -> Void

    var body: some View {
        Group {
            if let previewFit {
                LiveHeader(pixelsPerPoint: ceil(displayScale * magnification * previewFit), toggle: toggle)
            } else {
                // SwiftUI ImageRenderer cannot capture UIViewRepresentable directly.
                let view = ChatHeaderView(frame: CGRect(x: 0, y: 0, width: width, height: 64.6))
                Image(uiImage: view.snapshot(scale: magnification * exportScale))
                    .resizable().interpolation(.high)
            }
        }
        .frame(width: width, height: 64.6)
    }
}
#endif

struct ChatShot: View {
    var format: PostFormat
    var finish: Finish
    var zoom: CGFloat
    @Binding var sidebar: Bool
    var previewFit: CGFloat?

    var body: some View {
        ZStack(alignment: .topLeading) {
            RadialGradient(colors: [finish.light, finish.dark], center: UnitPoint(x: -0.18, y: format == .instagram ? 1.25 : 1.76), startRadius: 0, endRadius: 850)
            Image(decorative: BackgroundTexture.grain, scale: 4).resizable(resizingMode: .tile).opacity(0.055)
                .allowsHitTesting(false)
            HStack(alignment: .top, spacing: 8) {
                if sidebar {
                    VStack(alignment: .trailing, spacing: 0) {
                        Button { sidebar = false } label: {
                            Image(systemName: "xmark").frame(width: 56, height: 64)
                        }
                        .accessibilityLabel("Close sidebar")
                        Divider()
                        Spacer()
                    }
                    .foregroundStyle(.black.opacity(0.32))
                    .frame(width: 130, height: 340)
                    .background(.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .shadow(color: .black.opacity(0.17), radius: 10, y: 5)
                }
                VStack(alignment: .leading, spacing: 0) {
                    #if canImport(UIKit)
                    ChatHeader(
                        width: 420,
                        magnification: zoom * format.width / 400,
                        previewFit: previewFit,
                        exportScale: format.scale,
                        toggle: { sidebar.toggle() }
                    )
                    #else
                    HStack(spacing: 8) {
                        Button { sidebar.toggle() } label: {
                            Grid(horizontalSpacing: 4, verticalSpacing: 4) {
                                ForEach(0..<2) { _ in
                                    GridRow { Circle().frame(width: 4,height: 4); Circle().frame(width: 4,height: 4) }
                                }
                            }.frame(width: 44, height: 44).contentShape(Rectangle())
                        }.accessibilityLabel("Toggle sidebar")
                        headerTitle
                    }
                    .font(.system(size: 19, weight: .medium))
                    .foregroundStyle(.white.opacity(0.91))
                    .frame(height: 64)
                    .padding(.horizontal, 8)
                    Rectangle().fill(.white.opacity(0.14)).frame(height: 0.6)
                    #endif
                    Spacer()
                }
                .frame(width: 420, height: 340, alignment: .topLeading)
                .background(LinearGradient(colors: [.white.opacity(0.15), .white.opacity(0.025)], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).strokeBorder(.white.opacity(0.26), lineWidth: 0.6))
                .compositingGroup().shadow(color: .black.opacity(0.12), radius: 12, y: 6)
            }
            .buttonStyle(.plain)
            .offset(x: sidebar ? -100 : 0, y: 0)
            .frame(width: format.width, height: format.height,alignment: .topLeading)
            .scaleEffect(zoom * format.width / 400, anchor: .topLeading)
            .offset(x: 32, y: format == .instagram ? 120 : 36)
        }
        .frame(width: format.width, height: format.height)
        .clipped()
        .environment(\.colorScheme, .light)
    }

    #if os(macOS)

    // Cache only the static title. The zoom slider and window resize never re-render it.
    // 16 pixels per point covers a 4.4× zoom on a 2× display at up to 1.8× fit.
    private static let titleImage: CGImage? = {
        let renderer = ImageRenderer(content: titleText.fixedSize())
        renderer.scale = 16
        return renderer.cgImage
    }()

    private static var titleText: some View {
        HStack(spacing: 8) {
            Text("Chat")
            Text("/").opacity(0.46)
            Text("Messages").opacity(0.73)
        }
        .font(.system(size: 19, weight: .medium))
        .foregroundStyle(.white.opacity(0.91))
    }

    @ViewBuilder private var headerTitle: some View {
        if previewFit != nil, let image = Self.titleImage {
            Self.titleText.hidden()
                .overlay {
                    Image(decorative: image, scale: 16)
                        .resizable().interpolation(.high)
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Chat / Messages")
        } else {
            Self.titleText.drawingGroup()
        }
    }
    #endif
}

#Preview("Chat header") {
    Group {
        #if canImport(UIKit)
        ChatHeader(width: 236, magnification: 1, previewFit: nil, exportScale: 4, toggle: {})
        #else
        HStack(spacing: 16) {
            Image(systemName: "circle.grid.2x2.fill")
            Text("Chat").fontWeight(.medium)
            Text("/").opacity(0.4)
            Text("Messages").opacity(0.7)
        }
        .font(.system(size: 18))
        .padding(20)
        .foregroundStyle(.white)
        #endif
    }
    .background(.white.opacity(0.17), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).strokeBorder(.white.opacity(0.35)))
}

#Preview("Amber · Chat") { Studio(preview: true) }
#Preview("Dusk · Detail") { Studio(finish: .dusk, zoom: 4, preview: true) }
#Preview("Chat · Overview") { Studio(format: .dribbble, zoom: 1, sidebar: true, preview: true) }
