import SwiftUI

struct TouchLayoutGeometrySnapshot {
    enum HingeStatus: Equatable {
        case closed
        case partiallyOpen
        case open
        case unknown
    }

    var screen: PadScreen
    var hingeStatus: HingeStatus?
}

struct TouchLayoutGeometryProbe: View {
    var onChange: (TouchLayoutGeometrySnapshot) -> Void

    var body: some View {
        Color.clear
    }
}
