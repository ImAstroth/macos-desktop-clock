import SwiftUI

@main struct DesktopClockApp: App {
    var body: some Scene {
        WindowGroup {
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                Text(context.date.formatted(date: .omitted, time: .standard))
            }
        }
    }
}

// infinitly update time
// while !Task.isCancelled {
//     let currentTime = Date()
//     let formattedTime = currentTime.formatted(date: .omitted, time: .standard)

//     try await Task.sleep(for: .seconds(1))
//     print("\r\(formattedTime)", terminator: "")
//     fflush(stdout)
// }
