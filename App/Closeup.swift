import SwiftUI
import StorybookKit

@main struct CloseupApp: App {
    private var archiveCanvas: some View {
        StorybookCanvas(
            formats: PostFormat.allCases.map {
                .init($0.rawValue, width: $0.width, height: $0.height, scale: $0.scale)
            },
            backgrounds: Finish.allCases.map { finish in
                .init(finish.rawValue) {
                    LinearGradient(colors: [finish.dark, finish.light], startPoint: .topTrailing, endPoint: .bottomLeading)
                        .overlay(Image(decorative: BackgroundTexture.grain, scale: 4).resizable(resizingMode: .tile).opacity(0.055))
                }
            } + [.init("Forest") { ForestBackground() }, .init("Paper") { PaperBackground() }]
        )
    }

    var body: some Scene {
        #if os(macOS)
        WindowGroup("Closeup") {
            MacStudio()
        }
        .defaultSize(width: 980, height: 740)
        Window("Canvas", id: "canvas") {
            archiveCanvas
        }
        .defaultSize(width: 980, height: 740)
        Window("Storybook", id: "storybook") {
            Storybook()
                .frame(minWidth: 640, minHeight: 440)
        }
        .defaultSize(width: 940, height: 700)
        #else
        WindowGroup {
            TabView {
                #if targetEnvironment(macCatalyst)
                MacStudio().tabItem { Label("Studio", systemImage: "viewfinder") }
                #else
                Studio().tabItem { Label("Studio", systemImage: "viewfinder") }
                #endif
                archiveCanvas.tabItem { Label("Canvas", systemImage: "square.on.square") }
                Storybook().tabItem { Label("Storybook", systemImage: "books.vertical") }
            }
            .tint(Color(red: 0.78, green: 0.29, blue: 0.04))
        }
        #endif
    }
}
