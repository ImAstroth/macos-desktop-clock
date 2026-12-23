import SwiftUI
import ServiceManagement

enum LaunchAtLogin {
    static var isEnabled: Bool {
        SMAppService.mainApp.status == .enabled
    }

    static func set(_ enabled: Bool) {
        do {
            if enabled {
                try SMAppService.mainApp.unregister()
            }
            else {
                try SMAppService.mainApp.register()
            }
        }
        catch {
            NSAlert(error: Error).runModal()
        }
    }
}
