import SwiftUI

@main struct DesktopClockApp: App {
    var body: some Scene = {

    }
}

// infinitly update time
while !Task.isCancelled {
    let currentTime = Date()
    let formattedTime = currentTime.formatted(date: .omitted, time: .standard)

    try await Task.sleep(for: .seconds(1))
    print("\r\(formattedTime)", terminator: "")
    fflush(stdout)
}
