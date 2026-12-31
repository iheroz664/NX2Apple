import SwiftUI

enum TouchLayoutGeometrySnapshot {
    enum HingeStatus: Equatable {
        case closed
        case partiallyOpen
        case open
        case unknown
    }
}

struct TouchLayoutGeometryProbe: View {
    var onChange: (TouchLayoutGeometrySnapshot) -> Void

    var body: some View {
        Color.clear
    }
}
