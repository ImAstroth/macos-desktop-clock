import SwiftUI

@main struct DesktopClockApp: App {
    @AppStorage("showMenuBarExtra") var showMenuBarExtra = true;
    let config: Config

    init() {
        let text = (try? String(contentsOf: Config.fileURL, encoding: .utf8)) ?? ""
        config = Config(text: text)
    }

    var body: some Scene {

        WindowGroup {
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                Text(context.date.formatted(
                    date: .omitted,
                    time: config.showSeconds ? .standard : .shortened))

                    .font(.system(size: config.fontSize,
                            weight: config.fontWeight,
                            design: config.fontDesign))

                    .monospacedDigit()
            }

            .background(WindowAccessor())
        }

        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)

        MenuBarExtra ("Desktop Clock Controls", systemImage: "clock", isInserted: $showMenuBarExtra) {
            Button("Quit") {
                NSApplication.shared.terminate(nil);
            }
        }
    }
}

struct WindowAccessor: NSViewRepresentable {
    func makeNSView(context: Context) -> NSView {
        let view = NSView()

        DispatchQueue.main.async {
            guard let window = view.window else { return }

            window.center()
            window.ignoresMouseEvents = true;
            window.isMovable = false;
            window.isMovableByWindowBackground = false;
            window.collectionBehavior = [.stationary, .canJoinAllSpaces]

            window.titlebarAppearsTransparent = true;
            window.titleVisibility = .hidden;
            window.titlebarSeparatorStyle = .none;

            window.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopWindow)));

            window.hasShadow = false
            window.isOpaque = false
            window.backgroundColor = .clear
            window.standardWindowButton(.closeButton)?.isHidden = true
            window.standardWindowButton(.miniaturizeButton)?.isHidden = true
            window.standardWindowButton(.zoomButton)?.isHidden = true
        }

        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) { }
}
