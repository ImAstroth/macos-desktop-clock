import SwiftUI

@main struct DesktopClockApp: App {
    @AppStorage("showMenuBarExtra") private var showMenuBarExtra = true
    @StateObject private var store = ConfigStore()

    init() { }

    var body: some Scene {

        WindowGroup {
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                Text(context.date.formatted(
                    date: .omitted,
                    time: store.config.showSeconds ? .standard : .shortened))

                    .font(.system(size: store.config.fontSize,
                            weight: store.config.fontWeight,
                            design: store.config.fontDesign))

                    .monospacedDigit()
            }

            .background(WindowAccessor(config: store.config))
        }

        .windowStyle(.hiddenTitleBar)

        MenuBarExtra ("Desktop Clock Controls", systemImage: "clock", isInserted: $showMenuBarExtra) {
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
            Divider()

            Button("Reload Config") {
                store.reload()
            }
        }
    }
}

struct WindowAccessor: NSViewRepresentable {
    let config: Config

    func fit(_ window: NSWindow) {
         print("fit called")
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
