import SwiftUI

enum PostFormat: String, CaseIterable {
    case instagram = "Instagram 3:4"
    case dribbble = "Dribbble 4:3"

    var width: CGFloat { self == .instagram ? 360 : 400 }
    var height: CGFloat { self == .instagram ? 480 : 300 }
    var scale: CGFloat { self == .instagram ? 3 : 4 }
    var dimensions: String { "\(Int(width * scale)) × \(Int(height * scale))" }
}
