import SwiftUI

@main struct DesktopClockApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        MenuBarExtra("Desktop Clock Controls", systemImage: "clock") {
            Button("Reload Config") { ConfigStore.shared.reload() }
            Divider()
            Button("Open Config") {
                openConfig()
            }
            Divider()
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
    }

    private func openConfig() {
        let url = Config.fileURL

        if FileManager.default.fileExists(atPath: url.path) {
            NSWorkspace.shared.open(url)
            return
        }

        NSApp.activate(ignoringOtherApps: true)

        let alert = NSAlert()
        alert.messageText = "Config File Missing"
        alert.informativeText = "No config file was found at:\n\(url.path)\n\nWould you like to create a default one?"
        alert.alertStyle = .informational
        alert.addButton(withTitle: "Create")
        alert.addButton(withTitle: "Cancel")

        if alert.runModal() == .alertFirstButtonReturn {
            createAndOpenConfig(at: url)
        }
    }

    private func createAndOpenConfig(at url: URL) {
        do {
            try FileManager.default.createDirectory(
                at: url.deletingLastPathComponent(),
                withIntermediateDirectories: true
            )

            let defaultConfig = "font_size 175\n"
            try defaultConfig.write(to: url, atomically: true, encoding: .utf8)

            ConfigStore.shared.reload()
            NSWorkspace.shared.open(url)
        } catch {
            let errorAlert = NSAlert(error: error)
            errorAlert.runModal()
        }
    }
}

struct WindowAccessor: NSViewRepresentable {
    let config: Config

    func fit(_ window: NSWindow) {
        guard let screen = window.screen ?? NSScreen.main,
              let size = window.contentView?.fittingSize else { return }

        guard size.width > 0, size.height > 0 else { return }

        if window.contentView?.frame.size != size {
            window.setContentSize(size)
        }

        let windowX = screen.frame.midX - size.width / 2
        let windowY = screen.frame.midY - size.height / 2
        window.setFrameOrigin(NSPoint(x: windowX, y: windowY))
    }

    func makeNSView(context: Context) -> NSView {
        let view = NSView()

        DispatchQueue.main.async {
            guard let window = view.window else { return }

            // window.styleMask = [.borderless]
            window.styleMask.remove(.borderless)

            fit(window)

            window.ignoresMouseEvents = true
            window.isMovable = false
            window.isMovableByWindowBackground = false
            window.collectionBehavior = [.stationary, .canJoinAllSpaces]

            window.titlebarSeparatorStyle = .none
            window.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopWindow)))

            window.hasShadow = false
            window.isOpaque = false
            window.backgroundColor = .clear

            window.standardWindowButton(.closeButton)?.isHidden = true
            window.standardWindowButton(.miniaturizeButton)?.isHidden = true
            window.standardWindowButton(.zoomButton)?.isHidden = true
        }

        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        DispatchQueue.main.async {
                guard let window = nsView.window else { return }
                fit(window)
        }
    }
}
