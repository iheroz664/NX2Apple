import Foundation

// Compatibility shim for a GameController API missing from the Xcode 26.3 SDK.
// Reports the home button action as unavailable, so the app keeps its default behavior.

final class GCControllerHomeButtonSettingsManager {
    enum ActionKind {
        case `defer`
        case unavailable
        case customizeInAppAction
    }

    struct Status {
        var action: ActionKind = .unavailable
    }

    enum SettingsPurpose {
        case customizeInAppAction
    }

    init() {}

    var controllerHomeButtonInAppAction: Status {
        Status()
    }

    func openControllerHomeButtonSettings(for purpose: SettingsPurpose) throws {}
}
