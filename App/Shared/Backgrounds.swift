import SwiftUI

enum Finish: String, CaseIterable {
    case amber = "Amber", dusk = "Dusk"
    var light: Color { self == .amber ? Color(red: 1, green: 0.69, blue: 0.22) : Color(red: 0.51, green: 0.66, blue: 1) }
    var dark: Color { self == .amber ? Color(red: 0.25, green: 0.10, blue: 0.025) : Color(red: 0.06, green: 0.045, blue: 0.22) }
}

struct ForestBackground: View {
    var body: some View {
        LinearGradient(
            colors: [Color(red: 0.071, green: 0.157, blue: 0.12),
                     Color(red: 0.078, green: 0.173, blue: 0.13)],
            startPoint: .topTrailing, endPoint: .bottomLeading
        )
    }
}

enum BackgroundTexture {
    static let grain: CGImage = {
        var seed: UInt64 = 42
        let bytes = (0..<65536).map { _ -> UInt8 in
            seed = seed &* 6364136223846793005 &+ 1
            return UInt8(seed >> 56)
        }
        let source = CGDataProvider(data: Data(bytes) as CFData)!
        return CGImage(width: 256, height: 256, bitsPerComponent: 8,
            bitsPerPixel: 8, bytesPerRow: 256, space: CGColorSpaceCreateDeviceGray(),
            bitmapInfo: [], provider: source, decode: nil, shouldInterpolate: false, intent: .defaultIntent)!
    }()
}

struct PaperBackground: View {
    var body: some View {
        GeometryReader { proxy in
            RadialGradient(colors: [Color(white: 0.99), Color(white: 0.92)],
                           center: .center, startRadius: 0, endRadius: max(proxy.size.width, proxy.size.height) * 0.42)
                .overlay(Image(decorative: BackgroundTexture.grain, scale: 2)
                    .resizable(resizingMode: .tile).opacity(0.024))
        }
    }
}
