import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!

    func centerWindow() {
        guard let screen = window.screen ?? NSScreen.main else { return }
        let size = window.frame.size

        let windowX = screen.frame.midX - size.width / 2
        let windowY = screen.frame.midY - size.height / 2

        window.setFrameOrigin(windowX, windowY)
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        let hosting = NSHostingView(rootView: ClockView(store: .shared))

        window = NSWindow(
            contentRect: NSRect(origin: .zero, size: hosting.fittingSize),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )

        window.contentView = hosting
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = false
        window.level = .floating
        window.ignoresMouseEvents = true
        window.collectionBehavior = [.stationary, .canJoinAllSpaces]

        window.center()
        window.orderFrontRegardless()
    }
}
