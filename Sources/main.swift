import SwiftUI

@main struct DesktopClockApp: App {
    var body: some Scene {
        WindowGroup {
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                Text(context.date.formatted(date: .omitted, time: .standard))
                    .font(.system(size: 80, weight: .bold, design: .rounded))
                    .monospacedDigit()
            }

            .background(WindowAccessor())
        }

        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
    }
}

struct WindowAccessor: NSViewRepresentable {
    func makeNSView(context: Context) -> NSView {
        let view = NSView()

        DispatchQueue.main.async {
            guard let window = view.window else { return }

            window.center()
            window.hasShadow = false
            window.isOpaque = false
            window.backgroundColor = .clear
            window.level = .floating
            window.standardWindowButton(.closeButton)?.isHidden = true
            window.standardWindowButton(.miniaturizeButton)?.isHidden = true
            window.standardWindowButton(.zoomButton)?.isHidden = true
        }

        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) { }
}
