import UIKit
import SwiftUI

// Compatibility shim for APIs missing from the Xcode 26.3 SDK.
// Reports no reserved regions and no hinge, so the layout uses its non-foldable path.

enum ReservedRegionKind {
    case division
}

struct ReservedRegionOptions: OptionSet {
    let rawValue: Int
    static let includeInactive = ReservedRegionOptions(rawValue: 1 << 0)
}

struct ReservedRegion {
    var kind: ReservedRegionKind = .division
    var frame: CGRect = .zero
}

extension GeometryProxy {
    func reservedRegions(kind: ReservedRegionKind,
                         options: ReservedRegionOptions = []) -> [ReservedRegion] {
        []
    }
}

extension UIWindow {
    func reservedRegions(kind: ReservedRegionKind,
                         options: ReservedRegionOptions = []) -> [ReservedRegion] {
        []
    }
}

final class UIHingeInteraction: NSObject {
    enum HingeStatus: Equatable {
        case closed
        case partiallyOpen
        case open
        case unknown
    }

    struct Hinge {
        var status: HingeStatus
    }

    struct Update {
        var hinge: Hinge?
    }

    init(handler: @escaping (AnyObject?, Update) -> Void) {
        super.init()
    }
}

extension UIView {
    func addInteraction(_ interaction: UIHingeInteraction) {}
    func removeInteraction(_ interaction: UIHingeInteraction) {}
}
