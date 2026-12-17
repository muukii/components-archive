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
    var accent: Color { self == .amber ? Color(red: 0.97, green: 0.32, blue: 0.065) : .indigo }
}

struct VoiceNote: View {
    var finish: Finish
    @Binding var playing: Bool
    @Binding var progress: Double

    var body: some View {
        HStack(spacing: 14) {
            Button { playing.toggle() } label: {
                Image(systemName: playing ? "pause.fill" : "play.fill")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(finish.accent.gradient, in: Circle())
                    .overlay(Circle().strokeBorder(.white.opacity(0.27), lineWidth: 1))
                    .shadow(color: finish.accent.opacity(0.28), radius: 4, y: 3)
            }
            .accessibilityLabel(playing ? "Pause" : "Play")
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 2) {
                    ForEach(0..<36, id: \.self) { i in
                        Capsule()
                            .fill(Double(i) < progress * 36 ? finish.accent : .black.opacity(0.17))
                            .frame(width: 2.5, height: amplitude(i))
                    }
                }
                .frame(height: 28)
                .contentShape(Rectangle())
                .gesture(DragGesture(minimumDistance: 0).onChanged {
                    progress = min(1, max(0, $0.location.x / 160))
                })
                .accessibilityElement()
                .accessibilityLabel("Position")
                .accessibilityValue("\(Int(progress * 24)) seconds")
                .accessibilityAdjustableAction { direction in
                    progress = min(1, max(0, progress + (direction == .increment ? 1 : -1) / 24.0))
                }
                Text(String(format: "0:%02d  /  0:24", Int(progress * 24)))
                    .font(.system(size: 11, weight: .medium, design: .rounded).monospacedDigit())
                    .foregroundStyle(.black.opacity(0.52))
            }
        }
        .buttonStyle(.plain)
        .padding(14)
        .background(.white.opacity(0.94), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).strokeBorder(.white, lineWidth: 0.7))
        .compositingGroup().shadow(color: finish.dark.opacity(0.24), radius: 11, y: 6)
    }

    private func amplitude(_ i: Int) -> CGFloat {
        [5,9,16,12,22,28,15,19,10,6,8,15,24,19,11,17,13,6,4,8,12,21,27,18,23,13,8,5,9,14,17,10,13,7,5,3][i]
    }
}

struct Shot: View {
    var finish: Finish
    var zoom: CGFloat
    @Binding var playing: Bool
    @Binding var progress: Double
    @Binding var sidebar: Bool

    var body: some View {
        ZStack(alignment: .topLeading) {
            RadialGradient(colors: [finish.light, finish.dark], center: UnitPoint(x: 0.08, y: 1.12), startRadius: 0, endRadius: 470)
            Image(uiImage: Self.grain).resizable(resizingMode: .tile).opacity(0.055)
                .allowsHitTesting(false)
            HStack(alignment: .top, spacing: 9) {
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
                    .background(.white, in: RoundedRectangle(cornerRadius: 23, style: .continuous))
                    .shadow(color: .black.opacity(0.17), radius: 10, y: 5)
                }
                VStack(alignment: .leading, spacing: 0) {
                    HStack(spacing: 14) {
                        Button { sidebar.toggle() } label: {
                            Grid(horizontalSpacing: 4, verticalSpacing: 4) {
                                ForEach(0..<2) { _ in
                                    GridRow { Circle().frame(width: 4,height: 4); Circle().frame(width: 4,height: 4) }
                                }
                            }.frame(width: 28,height: 44)
                        }.accessibilityLabel("Toggle sidebar")
                        Text("Chat")
                        Text("/").opacity(0.46)
                        Text("Voice notes").opacity(0.73)
                    }
                    .font(.system(size: 19, weight: .medium))
                    .foregroundStyle(.white.opacity(0.91))
                    .frame(height: 64)
                    .padding(.horizontal, 18)
                    Rectangle().fill(.white.opacity(0.14)).frame(height: 0.6)
                    VoiceNote(finish: finish, playing: $playing, progress: $progress)
                        .padding(24)
                    Spacer()
                }
                .frame(width: 420, height: 340, alignment: .topLeading)
                .background(LinearGradient(colors: [.white.opacity(0.15), .white.opacity(0.025)], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 23, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 23, style: .continuous).strokeBorder(.white.opacity(0.26), lineWidth: 0.8))
                .compositingGroup().shadow(color: .black.opacity(0.12), radius: 12, y: 6)
            }
            .buttonStyle(.plain)
            .offset(x: sidebar ? -73 : 22, y: 64)
            .frame(width: 400,height: 300,alignment: .topLeading)
            .scaleEffect(zoom, anchor: UnitPoint(x: 0.29, y: 0.46))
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
    @State var zoom: CGFloat = 1
    @State var playing = true
    @State var progress = 0.54
    @State var sidebar = true
    @State private var url: URL?
    @State private var failed = false
    var preview = false

    var shot: Shot {
        Shot(finish: finish, zoom: zoom, playing: $playing, progress: $progress, sidebar: $sidebar)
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
                            Slider(value: $zoom, in: 1...2.4)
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
                .onChange(of: [zoom, CGFloat(progress), playing ? 1 : 0, sidebar ? 1 : 0, finish == .amber ? 1 : 0]) { url = nil }
                #if DEBUG
                .task {
                    if CommandLine.arguments.contains("-renderShots") {
                        _ = try? export()
                        _ = try? export(.dusk, 1.52)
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

#Preview("Amber · Voice note") { Studio(preview: true) }
#Preview("Dusk · Detail") { Studio(finish: .dusk, zoom: 1.52, playing: false, preview: true) }
#Preview("Voice note") {
    @Previewable @State var playing = false
    @Previewable @State var progress = 0.54
    VoiceNote(finish: .amber, playing: $playing, progress: $progress)
}
