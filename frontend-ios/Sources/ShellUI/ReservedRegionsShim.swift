import UIKit
import SwiftUI

// Compatibility shim for APIs missing from the Xcode 26.3 SDK.
// Reports no reserved regions and no hinge, and ignores newer layout modifiers.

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

@MainActor
final class UIHingeInteraction: NSObject, UIInteraction {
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

    weak var view: UIView?
    private let handler: (AnyObject?, Update) -> Void

    init(handler: @escaping (AnyObject?, Update) -> Void) {
        self.handler = handler
        super.init()
    }

    func willMove(to view: UIView?) {}
    func didMove(to view: UIView?) {}
}

enum ToolbarMinimizationShim {
    case automatic
    case never
}

enum BarPlacementShim {
    case navigationBar
    case bottomBar
}

extension View {
    func toolbarMinimizationBehavior(_ behavior: ToolbarMinimizationShim,
                                     for bar: BarPlacementShim) -> some View {
        self
    }
}

enum ToolbarVerticalBehaviorShim {
    case automatic
    case disabled
}

extension View {
    func toolbarVerticalBehavior(_ behavior: ToolbarVerticalBehaviorShim) -> some View {
        self
    }
}

enum PresentationPlacementShim {
    case leading
    case trailing
}

extension View {
    func presentationPlacement(_ placement: PresentationPlacementShim) -> some View {
        self
    }
}

// Shows only the primary pane. The secondary pane is dropped in this build.
struct ArrangementView<Primary: View, Secondary: View>: View {
    private let primary: Primary

    init(@ViewBuilder _ primary: () -> Primary,
         @ViewBuilder secondary: () -> Secondary) {
        self.primary = primary()
    }

    var body: some View {
        primary
    }
}

extension ArrangementView where Secondary == EmptyView {
    init(@ViewBuilder _ primary: () -> Primary) {
        self.primary = primary()
    }
}

struct ArrangementStyleShim {
    static var split: ArrangementStyleShim { ArrangementStyleShim() }

    func axes(_ axes: Axis.Set) -> ArrangementStyleShim {
        self
    }
}

extension View {
    func arrangementViewStyle(_ style: ArrangementStyleShim) -> some View {
        self
    }
}
