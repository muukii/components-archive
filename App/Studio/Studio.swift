import SwiftUI
import StorybookKit

struct Studio: View {
    @State var format: PostFormat = .instagram
    @State var finish: Finish = .amber
    @State var zoom: CGFloat = 3.92
    @State var sidebar = false
    @State private var url: URL?
    @State private var failed = false
    var preview = false

    var shot: ChatShot {
        ChatShot(format: format, finish: finish, zoom: zoom, sidebar: $sidebar)
    }
    var canvas: some View {
        GeometryReader { proxy in
            let fit = proxy.size.width / format.width
            ChatShot(format: format, finish: finish, zoom: zoom, sidebar: $sidebar, previewFit: preview ? nil : fit)
                .scaleEffect(fit, anchor: .topLeading)
        }.aspectRatio(format.width / format.height, contentMode: .fit)
    }

    var body: some View {
        #if os(macOS)
        canvas
        #else
        if preview { canvas }
        else {
            NavigationStack {
                ScrollView {
                    VStack(spacing: 24) {
                        Picker("Format", selection: $format) {
                            ForEach(PostFormat.allCases, id: \.self) { Text($0.rawValue) }
                        }.pickerStyle(.segmented)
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
                        Button("Export PNG · \(format.dimensions)") {
                            do { url = try export() } catch { failed = true }
                        }.buttonStyle(.borderedProminent)
                        if let url {
                            ShareLink(item: url) { Label("Share PNG", systemImage: "square.and.arrow.up") }
                        }
                    }.padding(20)
                }
                .navigationTitle("Closeup")
                .alert("Export failed", isPresented: $failed) { Button("OK") {} }
                .onChange(of: format) { url = nil }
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
        #endif
    }

    @MainActor func export(_ palette: Finish? = nil, _ scale: CGFloat? = nil) throws -> URL {
        var view = shot
        view.finish = palette ?? finish
        view.zoom = scale ?? zoom
        let data = try StorybookPNG(rendering: view, scale: format.scale).data
        let file = URL.temporaryDirectory.appending(path: "\(view.finish.rawValue)-\(UUID()).png")
        try data.write(to: file, options: .atomic)
        return file
    }
}
