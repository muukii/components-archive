import SwiftUI
import StorybookKit

@main struct CloseupApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Studio().tabItem { Label("Studio", systemImage: "viewfinder") }
                Storybook().tabItem { Label("Storybook", systemImage: "books.vertical") }
            }
            .tint(Color(red: 0.78, green: 0.29, blue: 0.04))
        }
    }
}

enum Finish: String, CaseIterable {
    case amber = "Amber", dusk = "Dusk"
    var light: Color { self == .amber ? Color(red: 1, green: 0.69, blue: 0.22) : Color(red: 0.51, green: 0.66, blue: 1) }
    var dark: Color { self == .amber ? Color(red: 0.25, green: 0.10, blue: 0.025) : Color(red: 0.06, green: 0.045, blue: 0.22) }
}

struct Shot: View {
    var finish: Finish
    var zoom: CGFloat
    @Binding var sidebar: Bool

    var body: some View {
        ZStack(alignment: .topLeading) {
            RadialGradient(colors: [finish.light, finish.dark], center: UnitPoint(x: -0.18, y: 1.76), startRadius: 0, endRadius: 850)
            Image(uiImage: Self.grain).resizable(resizingMode: .tile).opacity(0.055)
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
                    HStack(spacing: 8) {
                        Button { sidebar.toggle() } label: {
                            Grid(horizontalSpacing: 4, verticalSpacing: 4) {
                                ForEach(0..<2) { _ in
                                    GridRow { Circle().frame(width: 4,height: 4); Circle().frame(width: 4,height: 4) }
                                }
                            }.frame(width: 44, height: 44).contentShape(Rectangle())
                        }.accessibilityLabel("Toggle sidebar")
                        Text("Chat")
                        Text("/").opacity(0.46)
                        Text("Messages").opacity(0.73)
                    }
                    .font(.system(size: 19, weight: .medium))
                    .foregroundStyle(.white.opacity(0.91))
                    .frame(height: 64)
                    .padding(.horizontal, 8)
                    Rectangle().fill(.white.opacity(0.14)).frame(height: 0.6)
                    Spacer()
                }
                .frame(width: 420, height: 340, alignment: .topLeading)
                .background(LinearGradient(colors: [.white.opacity(0.15), .white.opacity(0.025)], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).strokeBorder(.white.opacity(0.26), lineWidth: 0.6))
                .compositingGroup().shadow(color: .black.opacity(0.12), radius: 12, y: 6)
            }
            .buttonStyle(.plain)
            .offset(x: sidebar ? -100 : 0, y: 0)
            .frame(width: 400,height: 300,alignment: .topLeading)
            .scaleEffect(zoom, anchor: .topLeading)
            .offset(x: 32, y: 36)
        }
        .frame(width: 400, height: 300)
        .clipped()
        .environment(\.colorScheme, .light)
    }

    static let grain: UIImage = {
        var seed: UInt64 = 42
        let bytes = (0..<65536).map { _ -> UInt8 in
            seed = seed &* 6364136223846793005 &+ 1
            return UInt8(seed >> 56)
        }
        let source = CGDataProvider(data: Data(bytes) as CFData)!
        return UIImage(cgImage: CGImage(width: 256, height: 256, bitsPerComponent: 8,
            bitsPerPixel: 8, bytesPerRow: 256, space: CGColorSpaceCreateDeviceGray(),
            bitmapInfo: [], provider: source, decode: nil, shouldInterpolate: false, intent: .defaultIntent)!, scale: 4, orientation: .up)
    }()
}

struct Studio: View {
    @State var finish: Finish = .amber
    @State var zoom: CGFloat = 3.92
    @State var sidebar = false
    @State private var url: URL?
    @State private var failed = false
    var preview = false

    var shot: Shot {
        Shot(finish: finish, zoom: zoom, sidebar: $sidebar)
    }
    var canvas: some View {
        GeometryReader { proxy in
            shot.scaleEffect(proxy.size.width / 400, anchor: .topLeading)
        }.aspectRatio(4/3, contentMode: .fit)
    }

    var body: some View {
        if preview { canvas }
        else {
            NavigationStack {
                ScrollView {
                    VStack(spacing: 24) {
                        canvas.clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        Picker("Finish", selection: $finish) {
                            ForEach(Finish.allCases, id: \.self) { Text($0.rawValue) }
                        }.pickerStyle(.segmented)
                        HStack {
                            Image(systemName: "plus.magnifyingglass")
                            Slider(value: $zoom, in: 1...4.4)
                            Text(String(format: "%.2f×", zoom)).monospacedDigit()
                        }
                        Toggle("Sidebar", isOn: $sidebar)
                        Button("Export PNG · 1600 × 1200") {
                            do { url = try export() } catch { failed = true }
                        }.buttonStyle(.borderedProminent)
                        if let url {
                            ShareLink(item: url) { Label("Share PNG", systemImage: "square.and.arrow.up") }
                        }
                    }.padding(20)
                }
                .navigationTitle("Closeup")
                .alert("Export failed", isPresented: $failed) { Button("OK") {} }
                .onChange(of: [zoom, sidebar ? 1 : 0, finish == .amber ? 1 : 0]) { url = nil }
                #if DEBUG
                .task {
                    if CommandLine.arguments.contains("-renderShots") {
                        _ = try? export()
                        _ = try? export(.dusk, 4.0)
                    }
                }
                #endif
            }
        }
    }

    @MainActor func export(_ palette: Finish? = nil, _ scale: CGFloat? = nil) throws -> URL {
        var view = shot
        view.finish = palette ?? finish
        view.zoom = scale ?? zoom
        let renderer = ImageRenderer(content: view)
        renderer.scale = 4
        guard let data = renderer.uiImage?.pngData() else { throw CocoaError(.fileWriteUnknown) }
        let file = URL.temporaryDirectory.appending(path: "\(view.finish.rawValue)-\(UUID()).png")
        try data.write(to: file, options: .atomic)
        return file
    }
}

#Preview("Amber · Chat") { Studio(preview: true) }
#Preview("Dusk · Detail") { Studio(finish: .dusk, zoom: 4, preview: true) }
#Preview("Chat · Overview") { Studio(zoom: 1, sidebar: true, preview: true) }
