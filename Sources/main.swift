import SwiftUI

@main struct DesktopClockApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        MenuBarExtra("Desktop Clock Controls", systemImage: "clock") {
            Button("Reload Config") { ConfigStore.shared.reload() }
            Divider()
            Button("Quit") { NSApplication.shared.terminate(nil) }
            Divider()
            Button("Open Config") { openConfig() }
        }
    }

    private func openConfig() {
        NSWorkspace.shared.open(Config.fileURL)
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
