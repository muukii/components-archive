import SwiftUI
import StorybookKit

#if os(macOS) || targetEnvironment(macCatalyst)
struct MacStudio: View {
    #if os(macOS)
    @Environment(\.openWindow) private var openWindow
    #endif
    @State private var format: PostFormat = .instagram
    @State private var finish: Finish = .amber
    @State private var zoom = 3.92
    @State private var sidebar = false
    @State private var document: StorybookPNG?
    @State private var saving = false
    @State private var failure: String?

    private var shot: ChatShot {
        ChatShot(format: format, finish: finish, zoom: zoom, sidebar: $sidebar)
    }

    var body: some View {
        HStack(spacing: 0) {
            GeometryReader { proxy in
                let scale = min(proxy.size.width / format.width, proxy.size.height / format.height)
                ChatShot(format: format, finish: finish, zoom: zoom, sidebar: $sidebar, previewFit: scale)
                    .scaleEffect(scale)
                    .frame(width: proxy.size.width, height: proxy.size.height)
            }
            .padding(32)
            .background(.background.secondary)
            Divider()
            VStack(alignment: .leading, spacing: 20) {
                Text("Composition").font(.headline)
                Picker("Format", selection: $format) {
                    ForEach(PostFormat.allCases, id: \.self) { Text($0.rawValue) }
                }
                VStack(alignment: .leading, spacing: 8) {
                    Text("Finish")
                    Picker("Finish", selection: $finish) {
                        ForEach(Finish.allCases, id: \.self) { Text($0.rawValue) }
                    }.labelsHidden().pickerStyle(.segmented)
                }
                VStack(spacing: 8) {
                    HStack {
                        Text("Zoom")
                        Spacer()
                        Text(String(format: "%.2f×", zoom)).monospacedDigit()
                    }
                    Slider(value: $zoom, in: 1...4.4) { Text("Zoom") }.labelsHidden()
                }
                Toggle("Sidebar", isOn: $sidebar).toggleStyle(.switch)
                Spacer()
                Divider()
                Text("PNG · \(format.dimensions) px").foregroundStyle(.secondary)
                Button {
                    do {
                        document = try StorybookPNG(rendering: shot, scale: format.scale)
                        saving = true
                    } catch { failure = error.localizedDescription }
                } label: {
                    Label("Export PNG…", systemImage: "square.and.arrow.down")
                        .frame(maxWidth: .infinity)
                }
                .controlSize(.large)
                .buttonStyle(.borderedProminent)
                .keyboardShortcut("e", modifiers: .command)
            }
            .padding(20)
            .frame(width: 272)
        }
        #if os(macOS)
        .frame(minWidth: 720, minHeight: 480)
        .toolbar {
            Button { openWindow(id: "canvas") } label: {
                Label("Canvas", systemImage: "square.on.square")
            }.keyboardShortcut("k", modifiers: [.command, .shift])
            .help("Open Canvas")
            Button { openWindow(id: "storybook") } label: {
                Label("Storybook", systemImage: "books.vertical")
            }.keyboardShortcut("b", modifiers: [.command, .shift])
        }
        #endif
        #if DEBUG && targetEnvironment(macCatalyst)
        .task {
            guard CommandLine.arguments.contains("-renderShots") else { return }
            do {
                for format in PostFormat.allCases {
                    var view = shot
                    view.format = format
                    let image = try StorybookPNG(rendering: view, scale: format.scale)
                    let output = URL.temporaryDirectory.appending(path: "Closeup-\(format.dimensions).png")
                    try image.data.write(to: output, options: .atomic)
                }
            } catch { failure = error.localizedDescription }
        }
        #endif
        .fileExporter(isPresented: $saving, document: document, contentType: .png,
                      defaultFilename: "\(format == .instagram ? "Instagram" : "Dribbble")-\(finish.rawValue)") { result in
            if case .failure(let error) = result { failure = error.localizedDescription }
        }
        .alert("Export failed", isPresented: Binding(get: { failure != nil }, set: { if !$0 { failure = nil } })) {
            Button("OK") {}
        } message: { Text(failure ?? "") }
    }
}
#endif
